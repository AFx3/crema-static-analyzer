use rustc_driver::Callbacks;
use rustc_interface::Queries;
use rustc_middle::mir::{BinOp, Body, Place, PlaceElem, Rvalue, Statement, StatementKind, Terminator, TerminatorKind, Operand, NonDivergingIntrinsic};
use std::collections::{BTreeMap, BTreeSet, HashMap, HashSet};
use std::fs::File;
use std::io::{Write, Read};
use serde_json;
use std::error::Error;
use rustc_middle::mir::{Local, LocalDecl, Mutability};
use rustc_index::IndexVec;
use std::fs::read_dir;
use rustc_hir::def::DefKind;
use rustc_hir::{ForeignItemKind, ItemKind};
use rustc_hir::def_id::DefId;
use rustc_middle::ty::{self, TyCtxt, TyKind};
use rustc_data_structures::stable_hasher::{Hash128, HashStable, StableHasher};
use rustc_span::symbol::sym;
use std::path::{Path, PathBuf};

use crate::structs::{MirStatement, MirTerminator, MirBasicBlock, MirRepresentation, SourceInfoData,
    LlvmRepresentation, LlvmFunction, LlvmJson, LlvmJsonNode, SvfStatement, LlvmEdge, IcfgEdge, DummyArgumentBinding, DummyNode, GlobalICFGNode, GlobalICFGOrdered, MirCallArgument,
    HigherOrderCallSemantics, RustActivationUnwindMetadata, RustActivationUnwindMetadataV1,
    RustFunctionMetadata, RustCallMetadata, TerminalNode, RustDropAllocatorEvidence, RustDropAllocatorEvidenceKind,
    RustCallDeallocatorEvidence, RustCallDeallocatorEvidenceKind, RustAllocationDispositionEvidence,
    RustAllocationDispositionEvidenceKind, RustAtomicPtrCallEvidence, RustAtomicPtrCallEvidenceKind,
    RustHigherOrderCallEvidence, RustHigherOrderCallEvidenceKind, RustPlaceRelationEvidence,
    RustRcUncertainty,
    RustPlaceRelationEvidenceKind, PlaceProjection, PlaceId, ProgramVarId,
    RustDropNodeIdentity, RustDropOwnerPlace, RustDropOwnerPlaceUnresolved,
    RustDropOwnerPlaceRecord, RustDropOwnerPlaceMetadataV1 };
use crate::utils::{unwind_action_to_string,compute_hash, load_ffi_functions};
use crate::mir_semantics::mir_semantics_v2_enabled;
use crate::panic_unwind::panic_unwind_lifecycle_v1_enabled;


/// A3.2 import boundary for external MIR.
///
/// `panic_unwind_lifecycle_v1` needs MIR from application dependencies such as
/// `aligned_box`, because their panic-sensitive ownership protocol is exactly
/// what the analysis must observe.  Recursively expanding sysroot crates, on
/// the other hand, defeats CREMA's existing library summaries and eventually
/// reaches generic compiler-internal shims such as `ptr::drop_in_place`, where
/// concrete Instance resolution is intentionally incomplete.  Those calls must
/// remain external/summary boundaries rather than becoming partially imported
/// local MIR.
fn a3_is_sysroot_crate_name(crate_name: &str) -> bool {
    matches!(
        crate_name,
        "std"
            | "core"
            | "alloc"
            | "proc_macro"
            | "test"
            | "panic_unwind"
            | "panic_abort"
            | "unwind"
            | "compiler_builtins"
    )
}

fn a3_external_mir_import_allowed<'tcx>(tcx: TyCtxt<'tcx>, def_id: DefId) -> bool {
    let crate_name = tcx.crate_name(def_id.krate).to_string();
    !a3_is_sysroot_crate_name(&crate_name)
}

/// Opt-in A3 coverage gate for function-item enum constructors used as
/// higher-order callbacks. rustc represents a tuple/unit variant constructor
/// as a `FnDef`, but such a constructor has no user MIR body to materialize.
/// The gate is intentionally separate from the generic higher-order profile so
/// experiments can enable it only for source-audited targets.
fn a3_bodyless_enum_constructor_callback_v1_enabled() -> bool {
    std::env::var("CREMA_INTERNAL_A3_BODYLESS_ENUM_CTOR_CALLBACK_V1")
        .ok().as_deref() == Some("1")
}

/// Admit a callback summary only when both sides of the proof are present:
/// the experiment explicitly enabled the capability and rustc classified the
/// callback definition as an enum/struct constructor.  This never substitutes
/// a summary for an ordinary function or closure with a missing MIR body.
fn a3_bodyless_constructor_summary_allowed(enabled: bool, is_ctor: bool) -> bool {
    enabled && is_ctor
}

/// Opt-in A3 coverage gate for dependency closures carried by the already
/// modeled Iterator lazy-adaptor/consumer protocol. This does not invent a new
/// control-flow semantics: `higher_order_call_semantics` remains authoritative.
/// It only makes the exact callback MIR body available when rustc metadata has
/// it and the callback occurs in an imported application dependency.
fn a3_iterator_callback_ingestion_v1_enabled() -> bool {
    std::env::var("CREMA_INTERNAL_A3_ITERATOR_CALLBACK_INGESTION_V1")
        .ok().as_deref() == Some("1")
}

#[derive(Clone, Copy)]
struct ClosedMirScalar<'tcx> {
    bits: u128,
    ty: ty::Ty<'tcx>,
}

/// Select the exported successors of a MIR `SwitchInt`.  A producer-certified
/// constant target replaces the ordinary fan-out; otherwise the complete MIR
/// successor set is retained.  This helper is intentionally independent of
/// pretty-printed discriminants and is used only after typed-MIR evaluation.
fn exported_switch_successors(
    targets: &[String],
    otherwise: Option<&String>,
    resolved_constant_target: Option<&String>,
) -> Vec<(String, &'static str)> {
    if let Some(target) = resolved_constant_target {
        return vec![(target.clone(), "SwitchInt constant target")];
    }
    let mut successors = Vec::new();
    for target in targets {
        let trimmed = target.trim_matches(|c| c == '(' || c == ')');
        let parts: Vec<&str> = trimmed.split(',').collect();
        if parts.len() >= 2 {
            successors.push((parts[1].trim().to_string(), "SwitchInt target"));
        }
    }
    if let Some(target) = otherwise {
        successors.push((target.clone(), "SwitchInt otherwise"));
    }
    successors
}

fn eval_closed_scalar_operand<'tcx>(
    operand: &Operand<'tcx>,
    values: &HashMap<Local, ClosedMirScalar<'tcx>>,
    tcx: TyCtxt<'tcx>,
    typing_env: ty::TypingEnv<'tcx>,
) -> Option<ClosedMirScalar<'tcx>> {
    match operand {
        Operand::Copy(place) | Operand::Move(place) if place.projection.is_empty() => {
            values.get(&place.local).copied()
        }
        Operand::Constant(constant) => {
            let ty = constant.const_.ty();
            let scalar = constant.const_.try_eval_scalar_int(tcx, typing_env)?;
            let size = tcx.layout_of(typing_env.as_query_input(ty)).ok()?.size;
            Some(ClosedMirScalar { bits: scalar.to_bits(size), ty })
        }
        _ => None,
    }
}

fn signed_scalar(bits: u128, size_bits: u64) -> i128 {
    if size_bits == 0 || size_bits >= 128 { return bits as i128; }
    let shift = 128 - size_bits;
    ((bits << shift) as i128) >> shift
}

fn eval_closed_scalar_rvalue<'tcx>(
    rvalue: &Rvalue<'tcx>,
    values: &HashMap<Local, ClosedMirScalar<'tcx>>,
    tcx: TyCtxt<'tcx>,
    typing_env: ty::TypingEnv<'tcx>,
) -> Option<ClosedMirScalar<'tcx>> {
    match rvalue {
        Rvalue::Use(operand) => eval_closed_scalar_operand(operand, values, tcx, typing_env),
        Rvalue::BinaryOp(op, operands) => {
            let left = eval_closed_scalar_operand(&operands.0, values, tcx, typing_env)?;
            let right = eval_closed_scalar_operand(&operands.1, values, tcx, typing_env)?;
            if left.ty != right.ty { return None; }
            let size_bits = tcx.layout_of(typing_env.as_query_input(left.ty)).ok()?.size.bits();
            let result = match (op, left.ty.kind()) {
                (BinOp::Eq, _) => left.bits == right.bits,
                (BinOp::Ne, _) => left.bits != right.bits,
                (BinOp::Lt, TyKind::Int(_)) => signed_scalar(left.bits, size_bits) < signed_scalar(right.bits, size_bits),
                (BinOp::Le, TyKind::Int(_)) => signed_scalar(left.bits, size_bits) <= signed_scalar(right.bits, size_bits),
                (BinOp::Gt, TyKind::Int(_)) => signed_scalar(left.bits, size_bits) > signed_scalar(right.bits, size_bits),
                (BinOp::Ge, TyKind::Int(_)) => signed_scalar(left.bits, size_bits) >= signed_scalar(right.bits, size_bits),
                (BinOp::Lt, TyKind::Uint(_) | TyKind::Bool) => left.bits < right.bits,
                (BinOp::Le, TyKind::Uint(_) | TyKind::Bool) => left.bits <= right.bits,
                (BinOp::Gt, TyKind::Uint(_) | TyKind::Bool) => left.bits > right.bits,
                (BinOp::Ge, TyKind::Uint(_) | TyKind::Bool) => left.bits >= right.bits,
                _ => return None,
            };
            Some(ClosedMirScalar { bits: u128::from(result), ty: tcx.types.bool })
        }
        _ => None,
    }
}


/// v6N-r1/B1.1-r1: prove the allocator family of a generic MIR `Drop`
/// from rustc semantic identity, never from `Debug`/pretty-printed type text.
///
/// Soundness basis (official Rust documentation/source):
/// - `Box<T, A = Global>` uses `Global` for non-ZST backing allocations:
///   https://doc.rust-lang.org/std/boxed/index.html#memory-layout
/// - `Vec<T, A = Global>` uses `Global` for non-ZST/nonzero-capacity storage:
///   https://doc.rust-lang.org/std/vec/index.html#memory-layout
/// - `CString` is rustc diagnostic item `cstring_type` and stores its owned
///   bytes in `Box<[u8]>`; dropping the owner therefore releases the backing
///   allocation through Rust's Global allocator contract:
///   https://doc.rust-lang.org/src/alloc/ffi/c_str.rs.html
/// - `Global` is the standard-library global allocator abstraction:
///   https://doc.rust-lang.org/std/alloc/struct.Global.html
///
/// Identity mechanism (official rustc documentation):
/// - diagnostic items are the supported rustc mechanism for identifying
///   standard-library types without hard-coded paths:
///   https://rustc-dev-guide.rust-lang.org/diagnostics/diagnostic-items.html
/// - `LanguageItems::{owned_box,global_alloc_ty}` identify Box and Global;
///   `sym::cstring_type` identifies CString via `TyCtxt::is_diagnostic_item`.
///
/// The evidence remains intentionally narrow. `String` is recognized from its
/// canonical rustc DefId (`alloc::string::String`), not from rendered MIR text.
/// HT2-R2.4 treats this owner boundary as the semantic deallocation event for a
/// resource whose allocator-origin contract is `string_allocation`; the nested
/// `Vec<u8>` drop is coalesced in the exporter for that same resource so one
/// concrete destructor activation is never counted twice.
/// Rc/Arc, custom Drop, custom allocators, aliases that do not normalize to an
/// ADT, and unresolved generic allocator parameters remain `None`.
fn is_std_string_owner<'tcx>(tcx: TyCtxt<'tcx>, def_id: DefId) -> bool {
    if def_id.is_local() || tcx.crate_name(def_id.krate).as_str() != "alloc" {
        return false;
    }
    if tcx.item_name(def_id).as_str() != "String" {
        return false;
    }
    let parent = tcx.parent(def_id);
    matches!(tcx.def_kind(parent), DefKind::Mod)
        && tcx.item_name(parent).as_str() == "string"
}

fn rust_drop_allocator_evidence<'tcx>(
    place: &Place<'tcx>,
    local_decls: &IndexVec<Local, LocalDecl<'tcx>>,
    tcx: TyCtxt<'tcx>,
) -> Option<RustDropAllocatorEvidence> {
    let dropped_ty = place.ty(local_decls, tcx).ty;
    let TyKind::Adt(owner_def, args) = dropped_ty.kind() else {
        return None;
    };

    // CString does not expose an allocator type parameter.  Its official
    // implementation stores the owned byte buffer as Box<[u8]>, so the
    // allocator evidence is the canonical Global lang item.  We prove the
    // owner identity with rustc's `cstring_type` diagnostic item rather than
    // the rendered path `alloc::ffi::c_str::CString`.
    if tcx.is_diagnostic_item(sym::cstring_type, owner_def.did()) {
        let allocator_def_id = tcx.lang_items().global_alloc_ty()?;
        return Some(RustDropAllocatorEvidence {
            kind: RustDropAllocatorEvidenceKind::CStringGlobal,
            owner_def_path: tcx.def_path_str(owner_def.did()),
            allocator_def_path: tcx.def_path_str(allocator_def_id),
        });
    }

    // String is an owning semantic boundary for the buffer represented by the
    // String allocation identity.  The exporter coalesces its nested Vec drop
    // for resources whose allocator origin is `string_allocation`.
    if is_std_string_owner(tcx, owner_def.did()) {
        let allocator_def_id = tcx.lang_items().global_alloc_ty()?;
        return Some(RustDropAllocatorEvidence {
            kind: RustDropAllocatorEvidenceKind::StringGlobal,
            owner_def_path: tcx.def_path_str(owner_def.did()),
            allocator_def_path: tcx.def_path_str(allocator_def_id),
        });
    }

    let kind = if tcx.lang_items().owned_box() == Some(owner_def.did()) {
        RustDropAllocatorEvidenceKind::BoxGlobal
    } else if tcx.is_diagnostic_item(sym::Vec, owner_def.did()) {
        RustDropAllocatorEvidenceKind::VecGlobal
    } else {
        return None;
    };

    // Box<T, A> and Vec<T, A> both place the allocator type after T.  We do
    // not rely on its printed name: the allocator ADT must be rustc's
    // `global_alloc_ty` lang item.  Any custom/parametric allocator fails
    // closed to `None`.
    let allocator_ty = args.types().nth(1)?;
    let TyKind::Adt(allocator_def, _) = allocator_ty.kind() else {
        return None;
    };
    if tcx.lang_items().global_alloc_ty() != Some(allocator_def.did()) {
        return None;
    }

    Some(RustDropAllocatorEvidence {
        kind,
        owner_def_path: tcx.def_path_str(owner_def.did()),
        allocator_def_path: tcx.def_path_str(allocator_def.did()),
    })
}


/// Producer-certify supported explicit Rust deallocation calls while rustc's
/// `DefId` and argument types are still available.  This intentionally avoids
/// exporter-side matching of `function_called` or rendered MIR strings.
///
/// Supported proofs:
/// - v6N-r1a: public `alloc::alloc::dealloc`;
/// - Bcontract-DROP1: exact `core::mem::drop(Box<T, Global>)`.
///
/// Rust specifies `mem::drop<T>` as moving the value into the function so that
/// it is automatically dropped before return.  The Box memory-layout contract
/// states that the default Box allocator is `Global` for non-ZST backing
/// allocations.  DROP1 still proves both identities structurally with rustc;
/// these documentation facts define the semantic meaning of the emitted proof.
///
/// Official references:
/// - https://doc.rust-lang.org/std/mem/fn.drop.html
/// - https://doc.rust-lang.org/std/boxed/#memory-layout
fn rust_call_deallocator_evidence<'tcx>(
    def_id: DefId,
    first_arg_ty: Option<ty::Ty<'tcx>>,
    tcx: TyCtxt<'tcx>,
) -> Option<RustCallDeallocatorEvidence> {
    if def_id.is_local() {
        return None;
    }

    let crate_name = tcx.crate_name(def_id.krate);
    let item_name = tcx.item_name(def_id);
    let parent = tcx.parent(def_id);

    // v6N-r1a: public alloc::alloc::dealloc.
    if crate_name.as_str() == "alloc"
        && item_name.as_str() == "dealloc"
        && matches!(tcx.def_kind(parent), DefKind::Mod)
        && tcx.item_name(parent).as_str() == "alloc"
    {
        return Some(RustCallDeallocatorEvidence {
            kind: RustCallDeallocatorEvidenceKind::GlobalDeallocApi,
            callee_def_path: tcx.def_path_str(def_id),
            owner_def_path: None,
            allocator_def_path: None,
        });
    }

    // Bcontract-DROP1: exact core::mem::drop(Box<T, Global>).
    //
    // The function identity is established from rustc DefId metadata; the
    // argument is accepted only when its ADT is the owned_box lang item and
    // its allocator parameter is the global_alloc_ty lang item.  This is
    // intentionally narrower than rendered `drop(Box<...>)` text and fails
    // closed for custom allocators, aliases that do not normalize to an ADT,
    // non-Box values, and unresolved/generic allocator parameters.
    if crate_name.as_str() == "core"
        && item_name.as_str() == "drop"
        && matches!(tcx.def_kind(parent), DefKind::Mod)
        && tcx.item_name(parent).as_str() == "mem"
    {
        let arg_ty = first_arg_ty?;
        let TyKind::Adt(owner_def, args) = arg_ty.kind() else {
            return None;
        };
        if tcx.lang_items().owned_box() != Some(owner_def.did()) {
            return None;
        }

        let allocator_ty = args.types().nth(1)?;
        let TyKind::Adt(allocator_def, _) = allocator_ty.kind() else {
            return None;
        };
        if tcx.lang_items().global_alloc_ty() != Some(allocator_def.did()) {
            return None;
        }

        return Some(RustCallDeallocatorEvidence {
            kind: RustCallDeallocatorEvidenceKind::MemDropOwnedBoxGlobal,
            callee_def_path: tcx.def_path_str(def_id),
            owner_def_path: Some(tcx.def_path_str(owner_def.did())),
            allocator_def_path: Some(tcx.def_path_str(allocator_def.did())),
        });
    }

    None
}

/// v6S-r1: producer-certify ownership/disposition operations while rustc
/// semantic identity and argument types are available.
///
/// This evidence is deliberately narrower than the historical textual transfer
/// summaries.  Its purpose is observational provenance for future leak
/// precision work; it MUST NOT change the truth value of the frozen v6R query
/// set.
///
/// Box/CString methods are accepted only when the associated item belongs to
/// an inherent impl whose exact self ADT is a producer-certified rustc identity:
/// `owned_box` for Box and diagnostic item `cstring_type` for CString.  The
/// rendered DefPath is stored only for auditability.
///
/// `mem::drop` is special-cased only for an exact core::mem::drop DefId whose
/// first MIR argument type is a raw pointer.  Rust's Reference states that
/// dropping a raw pointer has no effect on the lifecycle of the pointee, so
/// this evidence certifies a *no-op on the pointee*, not a deallocation.
///
/// Official documentation:
/// - Box::into_raw / from_raw / leak:
///   https://doc.rust-lang.org/std/boxed/struct.Box.html
/// - CString::into_raw / from_raw (including the explicit prohibition on C
///   `free` for pointers returned by into_raw):
///   https://doc.rust-lang.org/std/ffi/struct.CString.html#method.into_raw
///   https://doc.rust-lang.org/std/ffi/struct.CString.html#method.from_raw
/// - CString rustc identity and storage representation (`cstring_type`, Box<[u8]>):
///   https://doc.rust-lang.org/src/alloc/ffi/c_str.rs.html
/// - raw pointers: https://doc.rust-lang.org/reference/types/pointer.html#raw-pointers-const-and-mut
/// - mem::drop: https://doc.rust-lang.org/std/mem/fn.drop.html
/// - mem::forget: https://doc.rust-lang.org/std/mem/fn.forget.html
fn rust_allocation_disposition_evidence<'tcx>(
    def_id: DefId,
    first_arg_ty: Option<ty::Ty<'tcx>>,
    tcx: TyCtxt<'tcx>,
) -> Option<RustAllocationDispositionEvidence> {
    let item_symbol = tcx.item_name(def_id);
    let item = item_symbol.as_str();

    if matches!(item, "into_raw" | "from_raw" | "leak") {
        let assoc_item = tcx.opt_associated_item(def_id)?;
        let impl_id = assoc_item.impl_container(tcx)?;
        if tcx.impl_trait_ref(impl_id).is_some() {
            return None;
        }
        let self_ty = tcx.type_of(impl_id).instantiate_identity();
        let TyKind::Adt(owner_def, _) = self_ty.kind() else {
            return None;
        };

        let kind = if tcx.lang_items().owned_box() == Some(owner_def.did()) {
            match item {
                "into_raw" => RustAllocationDispositionEvidenceKind::BoxIntoRaw,
                "from_raw" => RustAllocationDispositionEvidenceKind::BoxFromRaw,
                "leak" => RustAllocationDispositionEvidenceKind::BoxLeak,
                _ => unreachable!(),
            }
        } else if tcx.is_diagnostic_item(sym::cstring_type, owner_def.did()) {
            match item {
                "into_raw" => RustAllocationDispositionEvidenceKind::CStringIntoRaw,
                "from_raw" => RustAllocationDispositionEvidenceKind::CStringFromRaw,
                // CString has no `leak` API; fail closed if a future inherent
                // method with this spelling appears.
                "leak" => return None,
                _ => unreachable!(),
            }
        } else {
            return None;
        };

        return Some(RustAllocationDispositionEvidence {
            kind,
            callee_def_path: tcx.def_path_str(def_id),
            owner_def_path: Some(tcx.def_path_str(owner_def.did())),
        });
    }

    // Public std::mem::{drop,forget} resolve to core::mem items on the pinned
    // toolchain.  We classify from DefId metadata, not from rendered call text.
    let parent = tcx.parent(def_id);
    if !def_id.is_local()
        && tcx.crate_name(def_id.krate).as_str() == "core"
        && matches!(tcx.def_kind(parent), DefKind::Mod)
        && tcx.item_name(parent).as_str() == "mem"
    {
        match item {
            "drop" => {
                let arg_ty = first_arg_ty?;
                if matches!(arg_ty.kind(), TyKind::RawPtr(..)) {
                    return Some(RustAllocationDispositionEvidence {
                        kind: RustAllocationDispositionEvidenceKind::MemDropRawPointer,
                        callee_def_path: tcx.def_path_str(def_id),
                        owner_def_path: None,
                    });
                }
            }
            "forget" => {
                let arg_ty = first_arg_ty?;
                if let TyKind::Adt(owner_def, _) = arg_ty.kind() {
                    if tcx.lang_items().owned_box() == Some(owner_def.did()) {
                        return Some(RustAllocationDispositionEvidence {
                            kind: RustAllocationDispositionEvidenceKind::MemForgetOwnedBox,
                            callee_def_path: tcx.def_path_str(def_id),
                            owner_def_path: Some(tcx.def_path_str(owner_def.did())),
                        });
                    }
                }
            }
            _ => {}
        }
    }

    None
}

/// AP1: producer-certify a closed subset of `core::sync::atomic::AtomicPtr`
/// operations while rustc semantic identity is available.
///
/// This classifier deliberately uses the associated-item impl container and
/// the exact canonical owner DefPath.  It never matches user-defined
/// `AtomicPtr` lookalikes or pretty-printed MIR call text.  `std::sync::atomic`
/// re-exports the type defined in `core`, so the canonical owner is
/// `core::sync::atomic::AtomicPtr`.
///
/// Official API semantics (Rust standard library):
/// https://doc.rust-lang.org/std/sync/atomic/struct.AtomicPtr.html
fn rust_atomic_ptr_call_evidence<'tcx>(
    def_id: DefId,
    tcx: TyCtxt<'tcx>,
) -> Option<RustAtomicPtrCallEvidence> {
    let assoc_item = tcx.opt_associated_item(def_id)?;
    let impl_id = assoc_item.impl_container(tcx)?;
    if tcx.impl_trait_ref(impl_id).is_some() {
        return None;
    }

    let self_ty = tcx.type_of(impl_id).instantiate_identity();
    let TyKind::Adt(owner_def, _) = self_ty.kind() else {
        return None;
    };
    let owner_def_path = tcx.def_path_str(owner_def.did());
    if owner_def_path != "core::sync::atomic::AtomicPtr" {
        return None;
    }

    let item_symbol = tcx.item_name(def_id);
    let kind = match item_symbol.as_str() {
        "new" => RustAtomicPtrCallEvidenceKind::New,
        "load" => RustAtomicPtrCallEvidenceKind::Load,
        "store" => RustAtomicPtrCallEvidenceKind::Store,
        "swap" => RustAtomicPtrCallEvidenceKind::Swap,
        "compare_exchange" => RustAtomicPtrCallEvidenceKind::CompareExchange,
        "compare_exchange_weak" => RustAtomicPtrCallEvidenceKind::CompareExchangeWeak,
        "compare_and_swap" => RustAtomicPtrCallEvidenceKind::CompareAndSwap,
        "into_inner" => RustAtomicPtrCallEvidenceKind::IntoInner,
        _ => return None,
    };

    Some(RustAtomicPtrCallEvidence {
        kind,
        callee_def_path: tcx.def_path_str(def_id),
        owner_def_path,
    })
}

fn rust_rc_uncertainty<'tcx>(
    def_id: DefId,
    first_arg_ty: Option<ty::Ty<'tcx>>,
    tcx: TyCtxt<'tcx>,
) -> Option<RustRcUncertainty> {
    let rc = tcx.get_diagnostic_item(sym::Rc)?;
    let item = tcx.opt_associated_item(def_id)?;
    if let Some(impl_id) = item.impl_container(tcx) {
        if tcx.impl_trait_ref(impl_id).is_none() {
            let TyKind::Adt(owner, _) = tcx.type_of(impl_id).instantiate_identity().kind() else {
                return None;
            };
            if owner.did() != rc {
                return None;
            }
            return match tcx.item_name(def_id).as_str() {
                "new" => Some(RustRcUncertainty::New),
                "make_mut" => Some(RustRcUncertainty::MakeMut),
                _ => None,
            };
        }
    }

    // Generated drop glue can carry either the Drop trait method or the
    // implementation item. Resolve the destructor through the typed receiver.
    let TyKind::Ref(_, receiver, Mutability::Mut) = first_arg_ty?.kind() else {
        return None;
    };
    let TyKind::Adt(owner, _) = receiver.kind() else {
        return None;
    };
    if owner.did() != rc {
        return None;
    }
    let destructor = owner.destructor(tcx)?.did;
    (def_id == destructor || tcx.associated_item(destructor).trait_item_def_id == Some(def_id))
        .then_some(RustRcUncertainty::Drop)
}

/// Certify using rustc lang-item identities, never rendered callee text.
/// A standard trait on the standard ManuallyDrop ADT cannot be replaced by
/// a downstream custom Deref impl. Only a direct shared receiver is supported.
fn manually_drop_borrow_evidence<'tcx>(
    def_id: DefId, receiver_ty: Option<ty::Ty<'tcx>>,
    receiver: Option<&Operand<'tcx>>, destination: &Place<'tcx>, tcx: TyCtxt<'tcx>,
) -> Option<crate::structs::ManuallyDropBorrowEvidence> {
    let trait_id = tcx.lang_items().deref_trait()?;
    if tcx.trait_of_item(def_id) != Some(trait_id)
        || tcx.item_name(def_id).as_str() != "deref" { return None; }
    let TyKind::Ref(_, owner_ty, Mutability::Not) = receiver_ty?.kind() else { return None; };
    let TyKind::Adt(owner, args) = owner_ty.kind() else { return None; };
    if tcx.lang_items().manually_drop() != Some(owner.did()) { return None; }
    let source = match receiver? { Operand::Copy(p) | Operand::Move(p) => p, _ => return None };
    if !source.projection.is_empty() || !destination.projection.is_empty() { return None; }
    Some(crate::structs::ManuallyDropBorrowEvidence {
        receiver_local: source.local.as_u32(), destination_local: destination.local.as_u32(),
        owner_def_path: tcx.def_path_str(owner.did()), trait_def_path: tcx.def_path_str(trait_id),
        payload_type: format!("{:?}", args.type_at(0)),
    })
}

/// Diagnostic boundary only. Certifies that the named argument is neither
/// reclaimed nor handed to an unknown owner by this primitive. Pointer writes
/// certify the destination argument only, never a resource stored through it.
fn non_reclaiming_arguments<'tcx>(def_id: DefId, first_ty: Option<ty::Ty<'tcx>>, tcx: TyCtxt<'tcx>) -> Vec<usize> {
    if tcx.is_diagnostic_item(sym::mem_forget, def_id) { return vec![0]; }
    if tcx.crate_name(def_id.krate).as_str() != "core" { return vec![]; }
    let path = tcx.def_path_str(def_id);
    if matches!(path.as_str(), "std::hint::black_box" | "core::hint::black_box")
        && first_ty.is_some_and(|t| matches!(t.kind(), TyKind::RawPtr(..))) { return vec![0]; }
    let Some(item) = tcx.opt_associated_item(def_id) else { return vec![]; };
    let Some(impl_id) = item.impl_container(tcx) else { return vec![]; };
    if tcx.impl_trait_ref(impl_id).is_some() { return vec![]; }
    let self_ty = tcx.type_of(impl_id).instantiate_identity();
    let method = tcx.item_name(def_id);
    match self_ty.kind() {
        TyKind::RawPtr(..) if matches!(method.as_str(), "cast" | "is_null" | "write" | "as_ref" | "as_mut") => vec![0],
        TyKind::Adt(owner, _) if tcx.is_diagnostic_item(sym::NonNull, owner.did())
            && matches!(method.as_str(), "as_ptr" | "as_ref" | "as_mut" | "new_unchecked") => vec![0],
        TyKind::Adt(owner, _) if tcx.lang_items().manually_drop() == Some(owner.did())
            && method.as_str() == "new" => vec![0],
        _ => vec![],
    }
}

/// v6Q/A3.3: producer-certify bounded higher-order `Option` and `Result`
/// combinators while rustc's semantic identity is still available.
///
/// The classification is deliberately structural: associated-item + inherent
/// impl + exact owner ADT identity.  It never infers higher-order semantics
/// from pretty-printed paths.
///
/// Official rustc identity APIs:
/// - `TyCtxt::opt_associated_item` / `AssocItem::impl_container` identify the
///   associated function and its impl container;
/// - `TyCtxt::is_diagnostic_item` compares the self ADT with rustc's canonical
///   `Result` diagnostic item;
/// - `LanguageItems::option_type` identifies the canonical `Option` ADT.
///
/// Official documentation:
/// https://doc.rust-lang.org/nightly/nightly-rustc/rustc_middle/ty/context/struct.TyCtxt.html
/// https://doc.rust-lang.org/nightly/nightly-rustc/rustc_span/symbol/sym/index.html
/// https://doc.rust-lang.org/core/option/enum.Option.html
/// https://doc.rust-lang.org/core/result/enum.Result.html
/// https://doc.rust-lang.org/core/ops/trait.FnOnce.html
///
/// The callback cardinalities below follow the public API contracts.  These
/// methods take `FnOnce` callbacks, so each callback is invoked at most once;
/// branch-selecting methods invoke the callback only for the documented enum
/// variant.  In particular `Result::map_err` applies its callback only to
/// `Err`, leaving `Ok` untouched.
///
/// `callback_argument_indices` are MIR call argument positions (receiver is
/// argument 0).  Recording them producer-side prevents unrelated closure-typed
/// arguments from being mistaken for callbacks by the ICFG consumer.
fn rust_higher_order_call_evidence<'tcx>(
    def_id: DefId,
    tcx: TyCtxt<'tcx>,
) -> Option<RustHigherOrderCallEvidence> {
    let assoc_item = tcx.opt_associated_item(def_id)?;
    let impl_id = assoc_item.impl_container(tcx)?;
    if tcx.impl_trait_ref(impl_id).is_some() {
        return None;
    }
    let self_ty = tcx.type_of(impl_id).instantiate_identity();
    let TyKind::Adt(owner_def, _) = self_ty.kind() else {
        return None;
    };

    enum CertifiedOwner {
        Option,
        Result,
    }
    let owner = if tcx.lang_items().option_type() == Some(owner_def.did()) {
        CertifiedOwner::Option
    } else if tcx.is_diagnostic_item(sym::Result, owner_def.did()) {
        CertifiedOwner::Result
    } else {
        return None;
    };

    // Keep the rustc `Symbol` binding alive while borrowing its underlying str.
    let method_symbol = tcx.item_name(def_id);
    let method = method_symbol.as_str();
    let (kind, callback_argument_indices) = match owner {
        CertifiedOwner::Option => match method {
            "map" => (RustHigherOrderCallEvidenceKind::OptionMap, vec![1]),
            "map_or" => (RustHigherOrderCallEvidenceKind::OptionMapOr, vec![2]),
            "map_or_else" => (RustHigherOrderCallEvidenceKind::OptionMapOrElse, vec![1, 2]),
            "and_then" => (RustHigherOrderCallEvidenceKind::OptionAndThen, vec![1]),
            "filter" => (RustHigherOrderCallEvidenceKind::OptionFilter, vec![1]),
            "inspect" => (RustHigherOrderCallEvidenceKind::OptionInspect, vec![1]),
            "or_else" => (RustHigherOrderCallEvidenceKind::OptionOrElse, vec![1]),
            "unwrap_or_else" => (RustHigherOrderCallEvidenceKind::OptionUnwrapOrElse, vec![1]),
            "ok_or_else" => (RustHigherOrderCallEvidenceKind::OptionOkOrElse, vec![1]),
            "is_some_and" => (RustHigherOrderCallEvidenceKind::OptionIsSomeAnd, vec![1]),
            "is_none_or" => (RustHigherOrderCallEvidenceKind::OptionIsNoneOr, vec![1]),
            _ => return None,
        },
        CertifiedOwner::Result => match method {
            "map" => (RustHigherOrderCallEvidenceKind::ResultMap, vec![1]),
            "map_err" => (RustHigherOrderCallEvidenceKind::ResultMapErr, vec![1]),
            "map_or" => (RustHigherOrderCallEvidenceKind::ResultMapOr, vec![2]),
            "map_or_else" => (RustHigherOrderCallEvidenceKind::ResultMapOrElse, vec![1, 2]),
            "and_then" => (RustHigherOrderCallEvidenceKind::ResultAndThen, vec![1]),
            "or_else" => (RustHigherOrderCallEvidenceKind::ResultOrElse, vec![1]),
            "unwrap_or_else" => (RustHigherOrderCallEvidenceKind::ResultUnwrapOrElse, vec![1]),
            "inspect" => (RustHigherOrderCallEvidenceKind::ResultInspect, vec![1]),
            "inspect_err" => (RustHigherOrderCallEvidenceKind::ResultInspectErr, vec![1]),
            "is_ok_and" => (RustHigherOrderCallEvidenceKind::ResultIsOkAnd, vec![1]),
            "is_err_and" => (RustHigherOrderCallEvidenceKind::ResultIsErrAnd, vec![1]),
            _ => return None,
        },
    };

    Some(RustHigherOrderCallEvidence {
        kind,
        callee_def_path: tcx.def_path_str(def_id),
        owner_def_path: tcx.def_path_str(owner_def.did()),
        callback_argument_indices,
    })
}


/// A3 coverage extension for the legacy Iterator semantics already consumed by
/// `higher_order_call_semantics`.
///
/// In a dependency body, calls such as `Iterator::map(..., closure)` carry the
/// exact closure DefId in the callback argument type. The legacy ICFG consumer
/// already knows that `map` is lazy and that a later `collect` may invoke the
/// carried closure zero-or-more times; the missing piece is body acquisition.
/// This helper therefore imports only callback MIR bodies and changes no
/// callback cardinality or path semantics.
fn a3_opt_in_iterator_callback_bodies<'tcx>(
    tcx: TyCtxt<'tcx>,
    terminator: &Option<Terminator<'tcx>>,
    local_decls: &IndexVec<Local, LocalDecl<'tcx>>,
) -> BTreeMap<String, DefId> {
    let mut out = BTreeMap::new();
    if !a3_iterator_callback_ingestion_v1_enabled() {
        return out;
    }
    let Some(term) = terminator.as_ref() else { return out; };
    let TerminatorKind::Call { func, args, .. } = &term.kind else { return out; };
    let TyKind::FnDef(callee_def, _) = func.ty(local_decls, tcx).kind() else { return out; };
    let callee = tcx.def_path_str(*callee_def);
    // Restrict acquisition to the lazy adaptors for which the existing
    // consumer semantics already preserves the callback identity in the
    // adaptor and defers invocation to a consuming operation.
    if !matches!(
        callee.as_str(),
        "std::iter::Iterator::map"
            | "std::iter::Iterator::filter"
            | "core::iter::traits::iterator::Iterator::map"
            | "core::iter::traits::iterator::Iterator::filter"
    ) {
        return out;
    }

    for spanned_arg in args {
        let arg_ty = spanned_arg.node.ty(local_decls, tcx);
        for generic_arg in arg_ty.walk() {
            let Some(nested_ty) = generic_arg.as_type() else { continue; };
            let callback_def = match nested_ty.kind() {
                TyKind::Closure(def_id, _) | TyKind::FnDef(def_id, _) => *def_id,
                _ => continue,
            };
            if callback_def.is_local()
                || !tcx.is_mir_available(callback_def)
                || !a3_external_mir_import_allowed(tcx, callback_def)
            {
                continue;
            }
            out.entry(tcx.def_path_str(callback_def)).or_insert(callback_def);
        }
    }
    out
}

/// A3.6: resolve the user-written `Drop::drop` body associated with a MIR
/// `Drop(place)` from rustc type identity.
///
/// Rust defines a destructor as first invoking `<T as Drop>::drop` when the
/// dropped ADT implements `Drop`, followed by recursive field destruction.  We
/// therefore resolve only the explicit user destructor here; ordinary drop
/// glue for fields remains represented by CREMA's existing Drop completion
/// summary.  No path/name matching is involved.
fn a3_user_destructor_for_drop<'tcx>(
    tcx: TyCtxt<'tcx>,
    terminator: &Option<Terminator<'tcx>>,
    local_decls: &IndexVec<Local, LocalDecl<'tcx>>,
) -> Option<(String, DefId)> {
    let term = terminator.as_ref()?;
    let TerminatorKind::Drop { place, .. } = &term.kind else {
        return None;
    };
    let dropped_ty = place.ty(local_decls, tcx).ty;
    let TyKind::Adt(adt, _) = dropped_ty.kind() else {
        return None;
    };
    let destructor = adt.destructor(tcx)?;
    Some((tcx.def_path_str(destructor.did), destructor.did))
}


/// A3.4: discover concrete callback bodies referenced by a producer-certified
/// higher-order call in an imported application-dependency MIR body.
///
/// This is deliberately a *body-availability* operation, not an invocation
/// heuristic.  A discovered closure/FnDef is merely made available in the
/// represented function domain; control-flow edges to it are still created
/// only by `higher_order_call_semantics` after producer certification.
///
/// Scientific basis (official Rust documentation):
/// - every closure has a distinct anonymous closure type and all closures
///   implement `FnOnce`; some also implement `FnMut`/`Fn` depending on capture
///   use: https://doc.rust-lang.org/reference/types/closure.html#call-traits-and-coercions
/// - `Result::map_err` accepts `O: FnOnce(E) -> F` and invokes it only for
///   `Err`: https://doc.rust-lang.org/std/result/enum.Result.html#method.map_err
/// - foreign `optimized_mir(DefId)` is read from dependency metadata when MIR
///   is encoded: https://rustc-dev-guide.rust-lang.org/mir/passes.html
///
/// Only callback argument positions certified by
/// `rust_higher_order_call_evidence` are inspected.  This prevents an
/// unrelated closure-typed argument from causing callback-body materialization.
fn a3_certified_external_callback_bodies<'tcx>(
    tcx: TyCtxt<'tcx>,
    terminator: &Option<Terminator<'tcx>>,
    local_decls: &IndexVec<Local, LocalDecl<'tcx>>,
) -> BTreeMap<String, DefId> {
    let mut out = BTreeMap::new();
    let Some(term) = terminator.as_ref() else {
        return out;
    };
    let TerminatorKind::Call { func, args, .. } = &term.kind else {
        return out;
    };

    let func_ty = func.ty(local_decls, tcx);
    let TyKind::FnDef(callee_def, _) = func_ty.kind() else {
        return out;
    };
    let Some(evidence) = rust_higher_order_call_evidence(*callee_def, tcx) else {
        return out;
    };

    for callback_index in evidence.callback_argument_indices {
        let Some(spanned_arg) = args.get(callback_index) else {
            continue;
        };
        let callback_ty = spanned_arg.node.ty(local_decls, tcx);
        for generic_arg in callback_ty.walk() {
            let Some(nested_ty) = generic_arg.as_type() else {
                continue;
            };
            let callback_def = match nested_ty.kind() {
                TyKind::Closure(def_id, _) | TyKind::FnDef(def_id, _) => *def_id,
                _ => continue,
            };

            // Local closures are already collected by `tcx.hir().body_owners()`.
            // For external callbacks, retain exactly the same A3 application-
            // dependency/sysroot boundary as ordinary imported MIR.
            if callback_def.is_local()
                || !tcx.is_mir_available(callback_def)
                || !a3_external_mir_import_allowed(tcx, callback_def)
            {
                continue;
            }

            out.entry(tcx.def_path_str(callback_def))
                .or_insert(callback_def);
        }
    }

    out
}

/// Legacy callback discovery identifies only a `DefId`.  That is sufficient
/// for the pre-DEP1 body worklist, but it must never be used to select a body
/// when the instance-sensitive DEP1 reuse index is active: distinct generic
/// instantiations may share the same definition.  Rejecting this optional body
/// acquisition is the conservative outcome; the higher-order call remains
/// represented with an unresolved callback body instead of aborting the whole
/// crate export.
fn a3_legacy_callback_body_acquisition_allowed(
    dep1_instance_reuse_active: bool,
) -> Result<(), &'static str> {
    if dep1_instance_reuse_active {
        Err("legacy callback discovery lacks concrete Instance certificate")
    } else {
        Ok(())
    }
}


// NOTE: rustc unwind Terminate is materialized as an explicit terminal ICFG node; from 1.86, unwind actions are:
/* 
Continue
No action is to be taken. Continue unwinding.

This is similar to Cleanup(bb) where bb does nothing but Resume, but they are not equivalent, as presence of Cleanup(_) will make a frame non-POF.

Unreachable
Triggers undefined behavior if unwind happens.

Terminate(UnwindTerminateReason)
Terminates the execution if unwind happens.

Depending on the platform and situation this may cause a non-unwindable panic or abort.

Cleanup(BasicBlock)
Cleanups to be done.
*/
/// Bmulti positional bridge. Return the producer-certified formal SVF VarIDs
/// in declaration order only when the certificate is complete for this call
/// arity. Partial positional information is rejected fail-closed: mixing
/// certified and guessed positions would be unsound.
fn svf_certified_formal_param_var_ids(
    function: &LlvmFunction,
    actual_count: usize,
) -> Option<&[usize]> {
    if function.formal_param_mapping_schema.as_deref() != Some("svf_formal_arg_index_v1")
        || function.formal_param_var_ids.len() != actual_count
    {
        return None;
    }
    // A positional producer certificate must be a one-to-one mapping from
    // formal index to SVF value node. Duplicate VarIDs would collapse two
    // distinct formal positions and are therefore rejected fail-closed.
    let unique = function
        .formal_param_var_ids
        .iter()
        .copied()
        .collect::<BTreeSet<_>>();
    if unique.len() != actual_count {
        return None;
    }
    Some(function.formal_param_var_ids.as_slice())
}

/// Bpta-R1 producer-certified MAY points-to set for a positional C formal.
/// Absence is unresolved evidence, never an empty-set proof.
fn svf_formal_may_points_to(
    repr: &LlvmRepresentation,
    function_name: &str,
    formal_index: usize,
    expected_var_id: usize,
) -> Option<Vec<usize>> {
    let artifact = repr.svf_solved_points_to.as_ref()?;
    if artifact.schema != "svf_solved_points_to_v1"
        || artifact.analysis != "AndersenWaveDiff"
        || artifact.semantics != "may"
        || artifact.formal_mapping_schema != "svf_formal_arg_index_v1"
    {
        return None;
    }
    let f = artifact.functions.iter().find(|f| f.function == function_name)?;
    let formal = f.formals.iter().find(|p| p.formal_index == formal_index)?;
    if formal.svf_var_id != expected_var_id {
        return None;
    }
    let mut pts = formal.points_to.clone();
    pts.sort_unstable();
    pts.dedup();
    Some(pts)
}

/// Legacy fallback for historical SVF artifacts that predate Bmulti. It
/// recovers only the first relevant formal from structured spill evidence and
/// never guesses positions 1..N.
fn svf_first_formal_param_var_id(function: &LlvmFunction) -> Option<usize> {
    // Real SVF output from the pinned producer does not guarantee that the
    // parameter-spill StoreStmt is attached to FunEntryBlock.  Clang/SVF can
    // place the alloca and store in the first IntraBlock instead.  Recover the
    // first supported formal from structured SVF statements across the whole
    // function: a StoreStmt whose lhs is a stack object created by AddrStmt.
    //
    // This path is compatibility-only and deliberately supports only the
    // first relevant formal. Bmulti positions require the producer certificate.
    let stack_slots: HashSet<usize> = function
        .nodes
        .iter()
        .flat_map(|node| node.svf_statements.iter())
        .filter(|stmt| stmt.stmt_type == "AddrStmt")
        .filter_map(|stmt| stmt.lhs_var_id)
        .collect();

    function
        .nodes
        .iter()
        .flat_map(|node| node.svf_statements.iter())
        .find(|stmt| {
            stmt.stmt_type == "StoreStmt"
                && stmt
                    .lhs_var_id
                    .is_some_and(|lhs| stack_slots.contains(&lhs))
        })
        .and_then(|stmt| stmt.rhs_var_id)
}

/// Empirical C -> Rust pointer-return bridge.
///
/// Under the pinned SVF pipeline, the externally visible pointer returned from
/// the C wrapper reaches FunExit through a PhiStmt.  Its lhs VarID is the value
/// bridged to MIR `return_place`.
///
/// If this evidence is absent we return None: guessing another lhs would be
/// unsound and could manufacture allocator provenance.
fn svf_function_return_var_id(exit_node: &LlvmJsonNode) -> Option<usize> {
    exit_node
        .svf_statements
        .iter()
        .filter(|stmt| stmt.stmt_type == "PhiStmt")
        .find_map(SvfStatement::result_var_id)
}

/// Representation mapping only: supported variants have the same structural
/// denotation in PlaceId. Deref is retained explicitly, not resolved as an
/// allocation owner. Type-dependent projections not expressible in PlaceId
/// fail closed, including Downcast and ConstantIndex.
fn rust_drop_owner_place_from_ref(
    function: &str,
    place: rustc_middle::mir::PlaceRef<'_>,
    local_count: usize,
) -> RustDropOwnerPlace {
    if place.local.index() >= local_count {
        return RustDropOwnerPlace::Unresolved {
            reason: RustDropOwnerPlaceUnresolved::MissingLocalDeclaration,
        };
    }
    let mut projection = Vec::with_capacity(place.projection.len());
    for (position, elem) in place.projection.iter().enumerate() {
        let mapped = match elem {
            PlaceElem::Deref => PlaceProjection::Deref,
            PlaceElem::Field(index, _) => PlaceProjection::Field { index: index.index() as u32 },
            PlaceElem::Index(local) if local.index() < local_count => PlaceProjection::Index {
                local: ProgramVarId::Rust { function: function.to_string(), local: local.index() as u32 },
            },
            _ => {
                let kind = match elem {
                    PlaceElem::Index(_) => "index_local_missing",
                    PlaceElem::ConstantIndex { .. } => "constant_index",
                    PlaceElem::Subslice { .. } => "subslice",
                    PlaceElem::Downcast(..) => "downcast",
                    PlaceElem::OpaqueCast(..) => "opaque_cast",
                    PlaceElem::Subtype(..) => "subtype",
                    _ => "unsupported",
                };
                return RustDropOwnerPlace::Unresolved {
                    reason: RustDropOwnerPlaceUnresolved::UnsupportedProjection {
                        position, projection_kind: kind.to_string(),
                    },
                };
            }
        };
        projection.push(mapped);
    }
    RustDropOwnerPlace::Supported { place: PlaceId {
        base: ProgramVarId::Rust { function: function.to_string(), local: place.local.index() as u32 },
        projection,
    } }
}

#[cfg(test)]
mod rust_drop_owner_place_metadata_tests {
    use super::*;
    use rustc_middle::mir::PlaceRef;

    fn record(function: &str, block: usize, local: u32, projection: Vec<PlaceProjection>) -> RustDropOwnerPlaceRecord {
        RustDropOwnerPlaceRecord {
            drop_identity: RustDropNodeIdentity { definition_id: format!("test-definition-{function}"), instance_id: None, basic_block: block },
            function_key: function.into(), node_id: format!("rust::{function}::bb{block}"), original_local: local,
            owner: RustDropOwnerPlace::Supported { place: PlaceId { base: ProgramVarId::Rust { function: function.into(), local }, projection } },
        }
    }
    fn graph() -> GlobalICFGOrdered {
        serde_json::from_value(serde_json::json!({
            "ordered_nodes": [["rust::probe::bb0", {"node_type":"Mir", "node_data":{
                "block_id":0,"statements":[],"terminator":{"kind":"Drop","details":"legacy detail", "source_info":"legacy span", "return_target":"bb1", "unwind_target":"continue", "dropped_value":"Local(_1)", "is_mutable":false}
            }}]], "icfg_edges":[], "rust_functions":{}, "rust_calls":[]
        })).unwrap()
    }
    fn mapped<'a>(elems: &'a [PlaceElem<'a>], local: usize, count: usize) -> RustDropOwnerPlace {
        rust_drop_owner_place_from_ref("probe", PlaceRef { local: Local::from_usize(local), projection: elems }, count)
    }
    fn operational_pair() -> (GlobalICFGOrdered, GlobalICFGOrdered) {
        let before = graph();
        let mut json = serde_json::to_value(&before).unwrap();
        let metadata = RustDropOwnerPlaceMetadataV1::new(vec![record("probe",0,1,vec![])]).unwrap().for_graph(&before).unwrap();
        json["rust_drop_owner_place_metadata_v1"] = serde_json::to_value(metadata).unwrap();
        (before, serde_json::from_value(json).unwrap())
    }
    #[test] fn rust_drop_owner_place_metadata_local() {
        assert_eq!(mapped(&[],3,5), record("probe",0,3,vec![]).owner);
    }
    #[test] fn rust_drop_owner_place_metadata_field() {
        let p=record("probe",0,3,vec![PlaceProjection::Field { index: 2 }]);
        let j=serde_json::to_value(p).unwrap();
        assert_eq!(j["owner"]["place"]["projection"],serde_json::json!([{"kind":"field","index":2}]));
    }
    #[test] fn rust_drop_owner_place_metadata_nested_projection() {
        for indexes in [[0,1],[2,0],[1,2]] {
            let elems=vec![PlaceProjection::Deref,PlaceProjection::Field { index:indexes[0] },PlaceProjection::Field { index:indexes[1] }];
            let p=record("probe",0,3,elems.clone());
            let round:RustDropOwnerPlaceRecord=serde_json::from_value(serde_json::to_value(&p).unwrap()).unwrap();
            assert_eq!(p,round);
            assert!(matches!(round.owner,RustDropOwnerPlace::Supported { place } if place.projection==elems));
        }
        assert_eq!(mapped(&[PlaceElem::Deref,PlaceElem::Index(Local::from_usize(2))],3,5),
            record("probe",0,3,vec![PlaceProjection::Deref,PlaceProjection::Index { local:ProgramVarId::Rust { function:"probe".into(),local:2 } }]).owner);
    }
    #[test] fn rust_drop_owner_place_metadata_unsupported_projection() {
        let result=mapped(&[PlaceElem::Deref,PlaceElem::ConstantIndex { offset:1,min_length:3,from_end:false }],2,4);
        assert!(matches!(result,RustDropOwnerPlace::Unresolved { reason:RustDropOwnerPlaceUnresolved::UnsupportedProjection { position:1,.. } }));
        let result=mapped(&[PlaceElem::Subslice { from:1,to:2,from_end:false }],2,4);
        assert!(matches!(result,RustDropOwnerPlace::Unresolved { .. }));
        let result=mapped(&[PlaceElem::Index(Local::from_usize(4))],2,4);
        assert!(matches!(result,RustDropOwnerPlace::Unresolved { .. }));
    }
    #[test] fn rust_drop_owner_place_metadata_deref() {
        assert_eq!(mapped(&[PlaceElem::Deref,PlaceElem::Deref],2,4),record("probe",0,2,vec![PlaceProjection::Deref,PlaceProjection::Deref]).owner);
    }
    #[test] fn rust_drop_owner_place_metadata_distinct_functions() {
        let a=record("caller",0,2,vec![]);let b=record("callee",0,2,vec![]);
        assert_ne!(a.drop_identity,b.drop_identity);assert_ne!(a.owner,b.owner);
        assert_eq!(RustDropOwnerPlaceMetadataV1::new(vec![a,b]).unwrap().records.len(),2);
    }
    #[test] fn rust_drop_owner_place_metadata_distinct_drop_nodes() {
        let a=record("probe",0,2,vec![]);let b=record("probe",1,2,vec![]);
        assert_ne!(a.drop_identity,b.drop_identity);
        assert_eq!(RustDropOwnerPlaceMetadataV1::new(vec![a,b]).unwrap().records.len(),2);
    }
    #[test] fn rust_drop_owner_place_metadata_missing_owner() {
        assert_eq!(mapped(&[],4,4),RustDropOwnerPlace::Unresolved { reason:RustDropOwnerPlaceUnresolved::MissingLocalDeclaration });
        assert!(RustDropOwnerPlaceMetadataV1::new(vec![]).unwrap().for_graph(&graph()).is_err());
    }
    #[test] fn rust_drop_owner_place_metadata_duplicate_metadata() {
        let a=record("probe",0,2,vec![]);let mut b=a.clone();b.owner=record("probe",0,3,vec![]).owner;
        assert!(RustDropOwnerPlaceMetadataV1::new(vec![a.clone(),b]).is_err());
        assert!(RustDropOwnerPlaceMetadataV1::new(vec![a.clone(),a]).is_err());
    }
    #[test] fn rust_drop_owner_place_metadata_deterministic() {
        let a=record("probe",0,2,vec![]);let b=record("other",1,3,vec![]);
        assert_eq!(serde_json::to_vec(&RustDropOwnerPlaceMetadataV1::new(vec![a.clone(),b.clone()]).unwrap()).unwrap(),
                   serde_json::to_vec(&RustDropOwnerPlaceMetadataV1::new(vec![b,a]).unwrap()).unwrap());
    }
    #[test] fn rust_drop_owner_place_metadata_legacy_drop_string() {
        let (a,b)=operational_pair();assert_eq!(serde_json::to_value(a).unwrap(),serde_json::to_value(b).unwrap());
    }
    #[test] fn rust_drop_owner_place_metadata_no_identity_effect() {
        let (a,b)=operational_pair();
        let pre=crate::identity::fixed_point_identity_analysis(&a,"rust::probe::bb0");
        let post=crate::identity::fixed_point_identity_analysis(&b,"rust::probe::bb0");
        assert_eq!(serde_json::to_value(pre.to_dump()).unwrap(),serde_json::to_value(post.to_dump()).unwrap());
    }
    #[test] fn rust_drop_owner_place_metadata_no_cqpl_wire_effect() {
        let (a,b)=operational_pair();
        let temp=std::env::temp_dir().join(format!("rust-drop-owner-wire-{}",std::process::id()));
        std::fs::create_dir_all(&temp).unwrap();
        for (g,name) in [(&a,"pre"),(&b,"post")] {
            let state=crate::identity::fixed_point_identity_analysis(g,"rust::probe::bb0");
            crate::cqpl_export::export_cqpl_annotated_icfg_with_identity(g,&crate::abstract_domain::AbstractState::default(),&state,"rust::probe::bb0",2,&temp.join(name)).unwrap();
        }
        assert_eq!(std::fs::read(temp.join("pre")).unwrap(),std::fs::read(temp.join("post")).unwrap());
    }
    #[test] fn rust_drop_owner_place_metadata_all_drops_classified() {
        let g=graph();let m=RustDropOwnerPlaceMetadataV1::new(vec![record("probe",0,1,vec![])]).unwrap();
        assert_eq!(m.for_graph(&g).unwrap().records.len(),1);
        let mut wrong=m.clone();wrong.records[0].drop_identity.basic_block=1;assert!(wrong.for_graph(&g).is_err());
    }
    /// Independent comparison against live typed rustc MIR, including the
    /// actual extraction wrapper. Never uses pretty MIR as a mapping oracle.
    #[test] fn rust_drop_owner_place_metadata_rustc_extraction() {
        struct Check { observations: Vec<serde_json::Value>, expected: Option<RustDropOwnerPlaceMetadataV1> }
        impl Callbacks for Check {
            fn after_analysis<'tcx>(&mut self, _: &rustc_interface::interface::Compiler, queries: &'tcx Queries<'tcx>) -> rustc_driver::Compilation {
                queries.global_ctxt().unwrap().enter(|tcx| {
                    let mut extractor=MirExtractor::new(String::new(),"main".into());
                    let mut nodes=Vec::new();
                    for definition in tcx.hir().body_owners() {
                        if !matches!(tcx.def_kind(definition),DefKind::Fn|DefKind::AssocFn|DefKind::Closure) { continue; }
                        let function=tcx.def_path_str(definition);
                        let body=tcx.optimized_mir(definition.to_def_id());
                        for (block,data) in body.basic_blocks.iter_enumerated() {
                            let Some(Terminator { kind:TerminatorKind::Drop { place,.. },.. })=&data.terminator else { continue; };
                            let legacy=extractor.convert_terminator(&data.terminator,&body.local_decls,tcx);
                            let converted=extractor.convert_terminator_with_owner(&data.terminator,&data.statements,&body.local_decls,tcx,definition.to_def_id(),None,&function,block.index());
                            assert_eq!(serde_json::to_value(&legacy).unwrap(),serde_json::to_value(&converted).unwrap());
                            let record=extractor.rust_drop_owner_places.last().unwrap();
                            assert_eq!(record.drop_identity.definition_id,dep1_stable_def_id(tcx,definition.to_def_id()));
                            assert_eq!(record.drop_identity.basic_block,block.index());
                            assert_eq!(record.original_local,place.local.index() as u32);
                            // Independently traverse each rustc projection, checking
                            // exact variant/index/order against the captured PlaceId.
                            let mut original=Vec::new();
                            let mut supported=true;
                            for elem in place.projection.iter() {
                                match elem {
                                    PlaceElem::Deref => original.push(PlaceProjection::Deref),
                                    PlaceElem::Field(index,_) => original.push(PlaceProjection::Field { index:index.index() as u32 }),
                                    PlaceElem::Index(local) => original.push(PlaceProjection::Index { local:ProgramVarId::Rust { function:function.clone(),local:local.index() as u32 } }),
                                    _ => { supported=false; }
                                }
                            }
                            match &record.owner {
                                RustDropOwnerPlace::Supported { place:owner } => {
                                    assert!(supported);assert_eq!(owner.projection,original);
                                    assert_eq!(owner.base,ProgramVarId::Rust { function:function.clone(),local:place.local.index() as u32 });
                                }
                                RustDropOwnerPlace::Unresolved { .. } => assert!(!supported),
                            }
                            self.observations.push(serde_json::json!({"record":record,"original_local":place.local.index(),"original_projection":original,"comparison":"PASS"}));
                            nodes.push((record.node_id.clone(),GlobalICFGNode::Mir(MirBasicBlock { block_id:block.index(),statements:vec![],terminator:converted })));
                        }
                    }
                    let graph=GlobalICFGOrdered { ordered_nodes:nodes,icfg_edges:vec![],llvm_memory_effects:None,svf_solved_points_to:None,rust_functions:BTreeMap::new(),rust_calls:vec![],dependency_body_ingestion_v1:None };
                    let metadata=RustDropOwnerPlaceMetadataV1::new(extractor.rust_drop_owner_places).unwrap().for_graph(&graph).unwrap();
                    assert_eq!(metadata.records.len(),self.observations.len());
                    if let Some(expected)=&self.expected { assert_eq!(&metadata,expected); }
                });
                rustc_driver::Compilation::Stop
            }
        }
        let temp=std::env::temp_dir().join(format!("rust-drop-owner-extraction-{}-{}",std::process::id(),std::time::SystemTime::now().duration_since(std::time::UNIX_EPOCH).unwrap().as_nanos()));
        std::fs::create_dir_all(&temp).unwrap();
        let source=temp.join("probe.rs");
        std::fs::write(&source,r#"
struct Pair { a: Box<u64>, b: Box<u64> }
struct Nested { pair: Pair }
#[inline(never)] fn change(value: &mut Nested) { value.pair.a = Box::new(7); std::hint::black_box(&value.pair.b); }
#[inline(never)] fn other(mut pair: Pair) { pair.b = Box::new(9); std::hint::black_box(&pair); }
fn main() { let mut first=Box::new(1); first=Box::new(2); let mut value=Nested { pair:Pair { a:Box::new(3), b:Box::new(4) } }; value.pair.b=Box::new(5); change(&mut value); other(Pair { a:Box::new(6),b:Box::new(8) }); std::hint::black_box((&first,&value)); }
"#).unwrap();
        let sysroot=std::process::Command::new("rustc").args(["+nightly-2024-11-21","--print","sysroot"]).output().unwrap();
        assert!(sysroot.status.success());
        let sysroot=String::from_utf8(sysroot.stdout).unwrap().trim().to_string();
        let mut args=vec!["rustc".into(),source.to_string_lossy().into_owned(),"--crate-name".into(),"owner_place_mapping_test".into(),"--edition=2021".into(),"--sysroot".into(),sysroot.clone(),"--emit=metadata".into(),"-o".into(),temp.join("probe.rmeta").to_string_lossy().into_owned()];
        let expected=if let Ok(path)=std::env::var("F6C1A_TYPED_MIR_ARGV") {
            args=serde_json::from_slice(&std::fs::read(path).unwrap()).unwrap();
            if !args.iter().any(|a|a=="--sysroot") { args.extend(["--sysroot".into(),sysroot]); }
            let json:serde_json::Value=serde_json::from_slice(&std::fs::read(std::env::var("F6C1A_EXPECTED_OPERATIONAL").unwrap()).unwrap()).unwrap();
            Some(serde_json::from_value(json["rust_drop_owner_place_metadata_v1"].clone()).unwrap())
        } else { None };
        let external=expected.is_some();
        let mut check=Check { observations:vec![],expected };
        rustc_driver::RunCompiler::new(&args,&mut check).run().unwrap();
        let projections:Vec<_>=check.observations.iter().map(|v|v["original_projection"].as_array().unwrap()).collect();
        let field=projections.iter().filter(|p|p.iter().any(|e|e["kind"]=="field")).count();
        let nested=projections.iter().filter(|p|p.iter().filter(|e|e["kind"]=="field").count()>=2).count();
        let deref=projections.iter().filter(|p|p.iter().any(|e|e["kind"]=="deref")).count();
        if !external { assert!(check.observations.len()>=9);assert!(field>=3);assert!(nested>=1);assert!(deref>=1); }
        assert!(!check.observations.is_empty());
        std::fs::write(temp.join("mapping-evidence.json"),serde_json::to_vec_pretty(&check.observations).unwrap()).unwrap();
        println!("typed MIR Drop mapping PASS drops={} field={} nested={} deref={} evidence={}",check.observations.len(),field,nested,deref,temp.join("mapping-evidence.json").display());
    }
}

pub struct MirExtractor {
    /// Separate from MIR semantic state and CQPL wire data.
    rust_drop_owner_places: Vec<RustDropOwnerPlaceRecord>,
    pub mir_representation: MirRepresentation,
    pub llvm_representation: Option<LlvmRepresentation>, // store parsed LLVM IR
    /// Per-CREMA-run SVF output directory.  This is explicit so pure-Rust
    /// targets cannot accidentally ingest JSON artifacts from earlier runs.
    pub llvm_output_dir: String,
    /// Explicit MIR argument count per local Rust function/closure.
    pub rust_function_arg_counts: HashMap<String, usize>,
    /// Structural closure-object binding recovered from the MIR destination
    /// place whose type is the corresponding local closure DefId.  Higher-order
    /// library summaries use this only to bind the closure environment (`_1`)
    /// when entering a callback body; iterator item arguments remain unknown.
    pub closure_bindings: BTreeMap<String, MirCallArgument>,
    /// Exact callback DefPaths that are producer-certified as bodyless enum
    /// variant constructors under the opt-in A3 constructor-summary gate.
    /// They count as semantically covered callbacks but never as represented
    /// MIR bodies.
    pub bodyless_callback_summaries: BTreeSet<String>,
    /// A3.6 exact user `Drop::drop` target for each MIR Drop terminator.
    /// Keyed by canonical rustc function DefPath and MIR basic-block index.
    pub drop_destructors: BTreeMap<(String, usize), String>,
    /// Drop sites whose application/local destructor body is required by the
    /// A3 profile.  If materialization fails, schema-v2 must fail closed rather
    /// than silently reverting to a summary edge.
    pub drop_destructor_requires_body: BTreeSet<(String, usize)>,
    /// User-selected concrete entry used only to seed v6L rustc Instance
    /// propagation. It is not a heuristic target selector.
    pub instance_entry_hint: String,
    /// Reserved semantic boundary discovered while preparing concrete Instance
    /// dispatch. Generic entries are not a global boundary: they are analyzed
    /// parametrically, with genuinely unresolved local trait dispatch rejected
    /// at the callsite instead of rejecting the whole entry.
    pub instance_dispatch_boundary: Option<String>,
    /// v6O operational paths.  These are explicit so a Cargo rustc wrapper may
    /// run from the analyzed package directory without reading/writing stale
    /// files from an unrelated current working directory.
    pub ffi_functions_path: String,
    pub icfg_output_path: String,
    /// Legacy direct RunCompiler invocations stop after MIR extraction.  Cargo
    /// wrapper invocations must continue through codegen so Cargo receives the
    /// artifact it requested.
    pub continue_after_analysis: bool,
    /// DEP1 opt-in: a read-only Phase A artifact catalog consumed by the real
    /// Phase B rustc callback. `None` leaves every legacy path unchanged.
    pub dep1_artifact_catalog_path: Option<String>,
    pub dep1_target_triple: Option<String>,
    pub dep1_crate_correlations: Vec<serde_json::Value>,
    pub dep1_package_scope: Vec<serde_json::Value>,
    pub dep1_body_statuses: Vec<serde_json::Value>,
    pub dep1_exact_call_bindings: Vec<serde_json::Value>,
    pub dep1_icfg_callsite_links: Vec<serde_json::Value>,
    pub dep1_icfg_stitching_v1: Option<serde_json::Value>,
}

impl MirExtractor {
    
    pub fn new(llvm_output_dir: String, instance_entry_hint: String) -> Self {
        MirExtractor {
            rust_drop_owner_places: Vec::new(),
            mir_representation: MirRepresentation { functions: BTreeMap::new() },
            llvm_representation: None,
            llvm_output_dir,
            rust_function_arg_counts: HashMap::new(),
            closure_bindings: BTreeMap::new(),
            bodyless_callback_summaries: BTreeSet::new(),
            drop_destructors: BTreeMap::new(),
            drop_destructor_requires_body: BTreeSet::new(),
            instance_entry_hint,
            instance_dispatch_boundary: None,
            ffi_functions_path: "./ffi_functions.json".to_string(),
            icfg_output_path: "global_icfg.json".to_string(),
            continue_after_analysis: false,
            dep1_artifact_catalog_path: None,
            dep1_target_triple: None,
            dep1_crate_correlations: Vec::new(),
            dep1_package_scope: Vec::new(),
            dep1_body_statuses: Vec::new(),
            dep1_exact_call_bindings: Vec::new(),
            dep1_icfg_callsite_links: Vec::new(),
            dep1_icfg_stitching_v1: None,
        }
    }

    pub fn new_with_operational_paths(
        llvm_output_dir: String,
        instance_entry_hint: String,
        ffi_functions_path: String,
        icfg_output_path: String,
        continue_after_analysis: bool,
    ) -> Self {
        let mut extractor = Self::new(llvm_output_dir, instance_entry_hint);
        extractor.ffi_functions_path = ffi_functions_path;
        extractor.icfg_output_path = icfg_output_path;
        extractor.continue_after_analysis = continue_after_analysis;
        extractor
    }

    pub fn new_with_dep1_paths(
        llvm_output_dir: String,
        instance_entry_hint: String,
        ffi_functions_path: String,
        icfg_output_path: String,
        continue_after_analysis: bool,
        artifact_catalog_path: String,
    ) -> Self {
        let mut extractor = Self::new_with_operational_paths(
            llvm_output_dir, instance_entry_hint, ffi_functions_path,
            icfg_output_path, continue_after_analysis,
        );
        extractor.dep1_artifact_catalog_path = Some(artifact_catalog_path);
        extractor
    }
    
    /// P3-R1P producer proof for the exact pointer-carrier family needed by
    /// compiler-generated `DropGlue<Box<T, A>>`.  This classifier runs while
    /// rustc semantic type identity is available.  It never recognizes rendered
    /// names such as `Box`, `Unique`, or `NonNull`.
    ///
    /// Accepted source shape:
    ///   CopyForDeref( Deref(base) . box_payload . transparent* . raw_pointer )
    /// where:
    /// - the dereferenced owner is rustc's `owned_box` lang item;
    /// - the Box payload is field 0 (the observed/compiler representation);
    /// - every later wrapper is `repr(transparent)` and uses field 0; and
    /// - the final raw pointer points to the same T as Box<T, A>.
    ///
    /// Any representation change fails closed by returning `None`.
    fn p3_r1p_place_relation_evidence<'tcx>(
        &self,
        destination: &Place<'tcx>,
        rvalue: &Rvalue<'tcx>,
        local_decls: &IndexVec<Local, LocalDecl<'tcx>>,
        tcx: TyCtxt<'tcx>,
    ) -> Option<RustPlaceRelationEvidence> {
        if mir_semantics_v2_enabled() && crate::identity::p3_place_relation_enabled()
            && destination.projection.is_empty() {
            let reborrow = match rvalue {
                Rvalue::Ref(_, _, source) | Rvalue::RawPtr(_, source) => Some(source),
                _ => None,
            };
            if let Some(source) = reborrow {
                if source.projection.len() == 1 && matches!(source.projection[0], PlaceElem::Deref)
                    && matches!(local_decls[source.local].ty.kind(), TyKind::Ref(..) | TyKind::RawPtr(..)) {
                    return Some(RustPlaceRelationEvidence {
                        kind: RustPlaceRelationEvidenceKind::PointerReborrow,
                        source_local: source.local.as_u32(), destination_local: destination.local.as_u32(),
                        source_projection: vec![PlaceProjection::Deref], owner_def_path: String::new(),
                        source_type_diagnostic: format!("{:?}", local_decls[source.local].ty),
                        result_type_diagnostic: format!("{:?}", local_decls[destination.local].ty),
                        transparent_wrapper_depth: 0,
                    });
                }
            }
        }
        if !crate::identity::p3_place_relation_enabled() {
            return None;
        }
        let Rvalue::CopyForDeref(source) = rvalue else {
            return None;
        };

        let source_type = local_decls.get(source.local)?.ty;
        let mut current_ty = source_type;
        let mut projection = Vec::new();
        let mut elems = source.projection.iter();

        // The current blocker comes from the compiler DropGlue receiver, whose
        // base is a raw pointer.  References are also safe here because both
        // pointer kinds have a compiler-defined pointee type.
        match elems.next()? {
            PlaceElem::Deref => {
                projection.push(PlaceProjection::Deref);
                current_ty = match current_ty.kind() {
                    TyKind::RawPtr(pointee, _) => *pointee,
                    TyKind::Ref(_, pointee, _) => *pointee,
                    _ => return None,
                };
            }
            _ => return None,
        }

        let TyKind::Adt(owner_def, owner_args) = current_ty.kind() else {
            return None;
        };
        if tcx.lang_items().owned_box() != Some(owner_def.did()) {
            return None;
        }
        let box_element_ty = owner_args.types().next()?;
        let owner_def_path = tcx.def_path_str(owner_def.did());

        let mut saw_box_payload = false;
        let mut transparent_wrapper_depth = 0usize;
        for elem in elems {
            let PlaceElem::Field(index, field_ty) = elem else {
                return None;
            };
            if index.index() != 0 {
                return None;
            }

            if !saw_box_payload {
                // The first field is the Box data-pointer carrier.  The owner
                // identity above is a lang-item proof, not a source-name match.
                saw_box_payload = true;
            } else {
                // Subsequent compiler wrappers must be representation-
                // transparent.  This proves the selected field preserves the
                // pointer payload without naming Unique/NonNull.
                let TyKind::Adt(wrapper_def, _) = current_ty.kind() else {
                    return None;
                };
                if !wrapper_def.repr().transparent() {
                    return None;
                }
                transparent_wrapper_depth += 1;
            }

            projection.push(PlaceProjection::Field { index: index.index() as u32 });
            current_ty = field_ty;
        }

        if !saw_box_payload {
            return None;
        }
        let TyKind::RawPtr(result_pointee, _) = current_ty.kind() else {
            return None;
        };
        if *result_pointee != box_element_ty {
            return None;
        }

        // The gate currently materializes identity only for a fresh/direct MIR
        // local.  Projected writes require a separate overwrite/alias proof and
        // therefore fail closed here.
        if !destination.projection.is_empty() {
            return None;
        }
        let destination_ty = local_decls.get(destination.local)?.ty;
        if destination_ty != current_ty {
            return None;
        }

        Some(RustPlaceRelationEvidence {
            kind: RustPlaceRelationEvidenceKind::OwnedBoxDataPointerCopyForDeref,
            source_local: source.local.index() as u32,
            destination_local: destination.local.index() as u32,
            source_projection: projection,
            owner_def_path,
            source_type_diagnostic: format!("{:?}", source_type),
            result_type_diagnostic: format!("{:?}", current_ty),
            transparent_wrapper_depth,
        })
    }

    // NOTE: now pass the local declarations so that we can check a place’s mutability, store this info also in mir terminator's call arguments
    pub fn convert_statement<'tcx>(&self, statement: &Statement<'tcx>, local_decls: &IndexVec<Local, LocalDecl<'tcx>>, tcx: TyCtxt<'tcx>) -> MirStatement {
        let source_info = statement.source_info.clone();

        let source_info_data = SourceInfoData {
            span: format!("{:?}", source_info.span),
            scope: format!("{:?}", source_info.scope),
        };

        let statement_kind = match &statement.kind {
            StatementKind::Assign(..) => "Assign",
            StatementKind::FakeRead(..) => "FakeRead",
            StatementKind::SetDiscriminant { .. } => "SetDiscriminant",
            StatementKind::Deinit(..) => "Deinit",
            StatementKind::StorageLive(..) => "StorageLive",
            StatementKind::StorageDead(..) => "StorageDead",
            StatementKind::Retag(..) => "Retag",
            StatementKind::PlaceMention(..) => "PlaceMention",
            StatementKind::AscribeUserType(..) => "AscribeUserType",
            StatementKind::Coverage(..) => "Coverage",
            StatementKind::Intrinsic(..) => "Intrinsic",
            StatementKind::ConstEvalCounter => "ConstEvalCounter",
            StatementKind::Nop => "Nop",
            StatementKind::BackwardIncompatibleDropHint { .. } => "BackwardIncompatibleDropHint",
        };

        // Typed producer-side statement evidence.  v6P-r1d records the primary
        // affected place for every pinned MIR statement that has one; consumers
        // never need to recover it from rustc Debug text.  `details` remains
        // diagnostic provenance, except for Intrinsic where a stable producer
        // prefix records which of the two pinned semantic variants was observed.
        let mut place_info: Option<String> = None;
        let mut rvalue: Option<String> = None;
        let mut is_mutable: Option<bool> = None;
        let mut resource_place_relation_v1: Option<RustPlaceRelationEvidence> = None;
        let mut details = format!("{:?}", statement.kind);

        match &statement.kind {
            StatementKind::Assign(box (lhs, rhs)) => {
                let (place_desc, mutable_flag) = self.describe_place(lhs, local_decls);
                place_info = Some(place_desc);
                resource_place_relation_v1 = self.p3_r1p_place_relation_evidence(lhs, rhs, local_decls, tcx);
                rvalue = Some(format!("{:?}", rhs));
                is_mutable = Some(mutable_flag);
            }
            StatementKind::FakeRead(data) => {
                let (_, place) = &**data;
                let (place_desc, mutable_flag) = self.describe_place(place, local_decls);
                place_info = Some(place_desc);
                is_mutable = Some(mutable_flag);
            }
            StatementKind::SetDiscriminant { place, .. }
            | StatementKind::Deinit(place)
            | StatementKind::PlaceMention(place) => {
                let (place_desc, mutable_flag) = self.describe_place(place, local_decls);
                place_info = Some(place_desc);
                is_mutable = Some(mutable_flag);
            }
            StatementKind::Retag(_, place) => {
                let (place_desc, mutable_flag) = self.describe_place(place, local_decls);
                place_info = Some(place_desc);
                is_mutable = Some(mutable_flag);
            }
            StatementKind::AscribeUserType(data, _) => {
                let (place, _) = &**data;
                let (place_desc, mutable_flag) = self.describe_place(place, local_decls);
                place_info = Some(place_desc);
                is_mutable = Some(mutable_flag);
            }
            StatementKind::StorageLive(local) | StatementKind::StorageDead(local) => {
                place_info = Some(format!("Local({:?})", local));
                is_mutable = Some(
                    local_decls
                        .get(*local)
                        .map(|decl| decl.mutability == Mutability::Mut)
                        .unwrap_or(false),
                );
            }
            StatementKind::BackwardIncompatibleDropHint { place, .. } => {
                let (place_desc, mutable_flag) = self.describe_place(place, local_decls);
                place_info = Some(place_desc);
                is_mutable = Some(mutable_flag);
            }
            StatementKind::Intrinsic(intrinsic) => match &**intrinsic {
                NonDivergingIntrinsic::Assume(_) => {
                    details = format!("Intrinsic::Assume {:?}", intrinsic);
                }
                NonDivergingIntrinsic::CopyNonOverlapping(copy) => {
                    details = format!("Intrinsic::CopyNonOverlapping {:?}", intrinsic);
                    if let Operand::Copy(place) | Operand::Move(place) = &copy.dst {
                        let (place_desc, mutable_flag) = self.describe_place(place, local_decls);
                        place_info = Some(place_desc);
                        is_mutable = Some(mutable_flag);
                    }
                }
            },
            StatementKind::Coverage(..)
            | StatementKind::ConstEvalCounter
            | StatementKind::Nop => {}
        }

        MirStatement {
            source_info: source_info_data,
            kind: statement_kind.to_string(),
            details,
            place: place_info,
            rvalue,
            is_mutable,
            resource_place_relation_v1,
        }
    }

    // modify the helper to also check the local’s mutability.
    // returns a tuple: (description string, is_mutable flag).
    fn describe_place(&self, place: &Place<'_>, local_decls: &IndexVec<Local, LocalDecl>) -> (String, bool) {
        // start by describing the local (e.g. Local(3))
        let mut description = format!("Local({:?})", place.local);
        // look up the local declaration and determine its mutability
        let is_mut = local_decls.get(place.local)
            .map(|local_decl| local_decl.mutability == Mutability::Mut)
            .unwrap_or(false);
        if is_mut {
            description.push_str(" [mutable]");
        }
        // continue describing the projections
        for elem in place.projection {
            description.push_str(" -> ");
            match elem {
                PlaceElem::Deref => description.push_str("*"),
                PlaceElem::Field(field_idx, ty) => {
                    description.push_str(&format!("Field({:?}, Type: {:?})", field_idx, ty))
                }
                PlaceElem::Index(local) => {
                    description.push_str(&format!("Index({:?})", local))
                }
                PlaceElem::ConstantIndex { offset, from_end, .. } => {
                    description.push_str(&format!("ConstantIndex(offset: {}, from_end: {})", offset, from_end))
                }
                PlaceElem::Subslice { from, to, from_end } => {
                    description.push_str(&format!(
                        "Subslice(from: {}, to: {}, from_end: {})",
                        from, to, from_end
                    ));
                }
                PlaceElem::Downcast(name, variant_idx) => {
                    description.push_str(&format!("Downcast(name: {:?}, variant: {:?})", name, variant_idx))
                }
                PlaceElem::OpaqueCast(ty) => {
                    description.push_str(&format!("OpaqueCast(Type: {:?})", ty));
                }
                PlaceElem::Subtype(ty) => {
                    description.push_str(&format!("Subtype(Type: {:?})", ty));
                }
        
            }
        }
        (description, is_mut)
    }

    /// Capture the owner before the legacy terminator conversion renders MIR.
    /// Function identity comes from the actual rustc DefId, and block/local
    /// indexes from the typed MIR. No diagnostic text participates in mapping.
    fn convert_terminator_with_owner<'tcx>(
        &mut self,
        terminator: &Option<Terminator<'tcx>>,
        statements: &[Statement<'tcx>],
        local_decls: &IndexVec<Local, LocalDecl<'tcx>>,
        tcx: TyCtxt<'tcx>,
        definition: DefId,
        instance_id: Option<String>,
        function_key: &str,
        basic_block: usize,
    ) -> Option<MirTerminator> {
        if let Some(Terminator { kind: TerminatorKind::Drop { place, .. }, .. }) = terminator {
            self.rust_drop_owner_places.push(RustDropOwnerPlaceRecord {
                drop_identity: RustDropNodeIdentity {
                    definition_id: dep1_stable_def_id(tcx, definition),
                    instance_id, basic_block,
                },
                function_key: function_key.to_string(),
                node_id: format!("rust::{function_key}::bb{basic_block}"),
                original_local: place.local.index() as u32,
                owner: rust_drop_owner_place_from_ref(function_key, place.as_ref(), local_decls.len()),
            });
        }
        let mut converted = self.convert_terminator(terminator, local_decls, tcx);
        self.annotate_closed_constant_switch(&mut converted, terminator, statements, tcx, definition);
        converted
    }

    /// Resolve only closed, straight-line scalar expressions in the same MIR
    /// block. Unknown writes, projections and unsupported operations preserve
    /// the full successor relation.
    fn annotate_closed_constant_switch<'tcx>(
        &self,
        converted: &mut Option<MirTerminator>,
        original: &Option<Terminator<'tcx>>,
        statements: &[Statement<'tcx>],
        tcx: TyCtxt<'tcx>,
        definition: DefId,
    ) {
        let Some(Terminator { kind: TerminatorKind::SwitchInt { discr, targets, .. }, .. }) = original else { return; };
        let Some(MirTerminator::SwitchInt { resolved_constant_target, constant_resolution_basis, .. }) = converted.as_mut() else { return; };
        let typing_env = ty::TypingEnv::post_analysis(tcx, definition);
        let mut values = HashMap::new();
        for statement in statements {
            match &statement.kind {
                StatementKind::Assign(assign) => {
                    let (place, rvalue) = &**assign;
                    if !place.projection.is_empty() {
                        // The carrier is not the write destination. A
                        // projected store may invalidate any cached scalar
                        // used to certify a singleton successor.
                        values.clear();
                        continue;
                    }
                    match eval_closed_scalar_rvalue(rvalue, &values, tcx, typing_env) {
                        Some(value) => { values.insert(place.local, value); }
                        None => { values.remove(&place.local); }
                    }
                }
                StatementKind::StorageDead(local) => { values.remove(local); }
                StatementKind::Deinit(place) | StatementKind::SetDiscriminant { place, .. }
                    if place.projection.is_empty() => { values.remove(&place.local); }
                _ => {}
            }
        }
        let Some(value) = eval_closed_scalar_operand(discr, &values, tcx, typing_env) else { return; };
        let target = targets.target_for_value(value.bits);
        *resolved_constant_target = Some(format!("{:?}", target));
        *constant_resolution_basis = Some(format!(
            "closed_same_block_scalar_expression(value={}, type={:?})", value.bits, value.ty,
        ));
    }

    // pass the local declarations here as well so that any place conversions can include mutability
    // Keep the catch-all `Unhandled` arm as fail-closed telemetry for future
    // rustc MIR variants, even though it is unreachable on the pinned nightly.
    #[allow(unreachable_patterns)]
    pub fn convert_terminator<'tcx>(
        &mut self,
        terminator: &Option<Terminator<'tcx>>,
        local_decls: &IndexVec<Local, LocalDecl<'tcx>>,
        tcx: TyCtxt<'tcx>,
    ) -> Option<MirTerminator> {
        terminator.as_ref().map(|t| match &t.kind {
            TerminatorKind::Goto { target } => MirTerminator::Goto {
                details: format!("{:?}", t),
                source_info: format!("{:?}", t.source_info.span),
                target: format!("{:?}", target),
            },
            TerminatorKind::SwitchInt { discr, targets, .. } => {
                let discr_str = format!("{:?}", discr);
                let target_blocks = targets
                    .iter()
                    .map(|(val, bb)| format!("({}, {:?})", val, bb))
                    .collect::<Vec<String>>();
                let otherwise_block = Some(format!("{:?}", targets.otherwise()));

                MirTerminator::SwitchInt {
                    details: format!("{:?}", t),
                    source_info: format!("{:?}", t.source_info.span),
                    discr: discr_str,
                    targets: target_blocks,
                    otherwise: otherwise_block,
                    resolved_constant_target: None,
                    constant_resolution_basis: None,
                }
            },
            TerminatorKind::Return => MirTerminator::Return {
                details: format!("{:?}", t),
                source_info: format!("{:?}", t.source_info.span),
            },
            TerminatorKind::UnwindResume => MirTerminator::UnwindResume {
                details: format!("{:?}", t),
                source_info: format!("{:?}", t.source_info.span),
            },
            TerminatorKind::UnwindTerminate(reason) => MirTerminator::UnwindTerminate {
                details: format!("{:?}", t),
                source_info: format!("{:?}", t.source_info.span),
                reason: format!("{:?}", reason),
            },
            TerminatorKind::Unreachable => MirTerminator::Unreachable {
                details: format!("{:?}", t),
                source_info: format!("{:?}", t.source_info.span),
            },
            TerminatorKind::Drop { place, target, unwind, .. } => {
                let (dropped_desc, is_mut) = self.describe_place(place, local_decls);
                let deallocator_evidence = rust_drop_allocator_evidence(place, local_decls, tcx);
                MirTerminator::Drop {
                    details: format!("{:?}", t),
                    source_info: format!("{:?}", t.source_info.span),
                    return_target: format!("{:?}", target),
                    unwind_target: unwind_action_to_string(unwind),
                    dropped_value: dropped_desc,
                    is_mutable: is_mut,
                    deallocator_evidence,
                }
            },
            // --- Modified Call terminator for args local mut ---
            TerminatorKind::Call { func, args, destination, target, unwind, .. } => {
                // for each arg, extract the inner operand from the spanned wrapper
                let call_arguments: Vec<MirCallArgument> = args.iter().map(|spanned_arg| {
                    let operand = &spanned_arg.node;
                    match operand {
                        // if the operand is a Copy or Move, then extract the place and check its mutability
                        Operand::Copy(place) | Operand::Move(place) => {
                            let (desc, is_mut) = self.describe_place(place, local_decls);
                            MirCallArgument { arg: desc, is_mutable: Some(is_mut) }
                        },
                        // for other kinds of operands (e.g. constants) not record mutability
                        _ => MirCallArgument { arg: format!("{:?}", operand), is_mutable: None },
                    }
                }).collect();
                
                // The textual MIR spelling is useful for diagnostics and for
                // library summaries, but it is not a stable semantic identity.
                // Constant function items carry an exact rustc DefId; record its
                // canonical DefPath separately and resolve local calls from it.
                let func_ty = func.ty(local_decls, tcx);
                let first_arg_ty = args.first().map(|arg| arg.node.ty(local_decls, tcx));
                let (callee_def_path, callee_is_local, deallocator_evidence, allocation_disposition_evidence, atomic_ptr_evidence, higher_order_evidence) =
                    match func_ty.kind() {
                        TyKind::FnDef(def_id, _) => {
                            (
                                Some(tcx.def_path_str(*def_id)),
                                def_id.is_local(),
                                rust_call_deallocator_evidence(*def_id, first_arg_ty, tcx),
                                if mir_semantics_v2_enabled() {
                                    rust_allocation_disposition_evidence(*def_id, first_arg_ty, tcx)
                                } else {
                                    None
                                },
                                if mir_semantics_v2_enabled() {
                                    rust_atomic_ptr_call_evidence(*def_id, tcx)
                                } else {
                                    None
                                },
                                if mir_semantics_v2_enabled() {
                                    rust_higher_order_call_evidence(*def_id, tcx)
                                } else {
                                    None
                                },
                            )
                        }
                        _ => (None, false, None, None, None, None),
                    };

                let rc_uncertainty = match func_ty.kind() {
                    TyKind::FnDef(def_id, _) if mir_semantics_v2_enabled() && args.len() == 1 => {
                        rust_rc_uncertainty(*def_id, first_arg_ty, tcx)
                    }
                    _ => None,
                };

                if let Some(evidence) = &higher_order_evidence {
                    eprintln!(
                        "V6Q_HIGHER_ORDER_PRODUCER_EVIDENCE: kind={:?} callee={} owner={} callback_args={:?}",
                        evidence.kind,
                        evidence.callee_def_path,
                        evidence.owner_def_path,
                        evidence.callback_argument_indices,
                    );
                }

                if let Some(evidence) = &allocation_disposition_evidence {
                    eprintln!(
                        "V6S_ALLOCATION_DISPOSITION_PRODUCER_EVIDENCE: kind={:?} callee={} owner={}",
                        evidence.kind,
                        evidence.callee_def_path,
                        evidence.owner_def_path.as_deref().unwrap_or("<none>"),
                    );
                }

                if let Some(evidence) = &atomic_ptr_evidence {
                    eprintln!(
                        "AP1_ATOMIC_PTR_PRODUCER_EVIDENCE: kind={:?} callee={} owner={}",
                        evidence.kind,
                        evidence.callee_def_path,
                        evidence.owner_def_path,
                    );
                }

                // Recover callback identities from rustc types, never from MIR
                // Debug strings.  For producer-certified APIs, inspect ONLY the
                // callback-bearing MIR argument positions recorded by the producer.
                // This prevents unrelated closure-typed arguments from acquiring
                // callback control-flow edges.  Legacy non-certified summaries keep
                // their historical all-argument scan for compatibility.
                //
                // `FnDef` is included in addition to `Closure`: a real crate may
                // pass a named local function as an `FnOnce` callback.  A coerced
                // `fn` pointer no longer carries a unique DefId; if certification
                // exists but no callback identity can be recovered, schema-v2 will
                // fail closed below rather than silently treating the call as plain
                // external control flow.
                let certified_callback_indices = higher_order_evidence
                    .as_ref()
                    .map(|e| e.callback_argument_indices.as_slice());
                let mut callback_paths = BTreeSet::new();
                for (arg_index, spanned_arg) in args.iter().enumerate() {
                    if let Some(indices) = certified_callback_indices {
                        if !indices.contains(&arg_index) {
                            continue;
                        }
                    }
                    let operand = &spanned_arg.node;
                    let arg_ty = operand.ty(local_decls, tcx);
                    for generic_arg in arg_ty.walk() {
                        let Some(nested_ty) = generic_arg.as_type() else { continue; };
                        match nested_ty.kind() {
                            TyKind::Closure(def_id, _) | TyKind::FnDef(def_id, _) => {
                                let callback_path = tcx.def_path_str(*def_id);
                                if a3_bodyless_constructor_summary_allowed(
                                    a3_bodyless_enum_constructor_callback_v1_enabled(),
                                    matches!(tcx.def_kind(*def_id), DefKind::Ctor(..)),
                                ) {
                                    if self.bodyless_callback_summaries.insert(callback_path.clone()) {
                                        eprintln!(
                                            "A3_BODYLESS_ENUM_CONSTRUCTOR_CALLBACK_V1: callback={}",
                                            callback_path
                                        );
                                    }
                                }
                                callback_paths.insert(callback_path);
                            }
                            _ => {}
                        }
                    }
                }

                let manually_drop_borrow = if mir_semantics_v2_enabled() {
                    match func_ty.kind() {
                        TyKind::FnDef(def_id, _) => manually_drop_borrow_evidence(
                            *def_id, first_arg_ty, args.first().map(|arg| &arg.node), destination, tcx),
                        _ => None,
                    }
                } else { None };
                let non_reclaiming_arguments = if manually_drop_borrow.is_some() { vec![0] }
                    else { match func_ty.kind() { TyKind::FnDef(def_id, _) => non_reclaiming_arguments(*def_id, first_arg_ty, tcx), _ => vec![] } };
                MirTerminator::Call {
                    non_reclaiming_arguments,
                    manually_drop_borrow,
                    details: format!("{:?}", t),
                    source_info: format!("{:?}", t.source_info.span),
                    function_called: format!("{:?}", func),
                    callee_def_path,
                    deallocator_evidence,
                    allocation_disposition_evidence,
                    atomic_ptr_evidence,
                    rc_uncertainty,
                    higher_order_evidence,
                    callee_is_local,
                    callback_def_paths: callback_paths.into_iter().collect(),
                    resolved_instance_callees: Vec::new(),
                    instance_dispatch_observed: false,
                    instance_dispatch_external: false,
                    instance_dispatch_unresolved: false,
                    arguments: call_arguments,
                    return_place: format!("{:?}", destination),
                    return_target: target.map(|t| format!("{:?}", t)),
                    unwind_target: unwind_action_to_string(unwind),
                }
            },
            TerminatorKind::TailCall { func, args, .. } => {
                let call_arguments: Vec<MirCallArgument> = args.iter().map(|spanned_arg| {
                    let operand = &spanned_arg.node;
                    match operand {
                        Operand::Copy(place) | Operand::Move(place) => {
                            let (desc, is_mut) = self.describe_place(place, local_decls);
                            MirCallArgument { arg: desc, is_mutable: Some(is_mut) }
                        },
                        _ => MirCallArgument { arg: format!("{:?}", operand), is_mutable: None },
                    }
                }).collect();
                let func_ty = func.ty(local_decls, tcx);
                let (callee_def_path, callee_is_local) = match func_ty.kind() {
                    TyKind::FnDef(def_id, _) => (Some(tcx.def_path_str(*def_id)), def_id.is_local()),
                    _ => (None, false),
                };
                MirTerminator::TailCall {
                    details: format!("{:?}", t),
                    source_info: format!("{:?}", t.source_info.span),
                    function_called: format!("{:?}", func),
                    callee_def_path,
                    callee_is_local,
                    arguments: call_arguments,
                }
            },
            TerminatorKind::Assert { cond, expected, msg, target, unwind } => {
                let cond_str = format!("{:?}", cond);
                let msg_str = format!("{:?}", msg);

                MirTerminator::Assert {
                    details: format!("{:?}", t),
                    source_info: format!("{:?}", t.source_info.span),
                    return_target: format!("{:?}", target),
                    unwind_target: unwind_action_to_string(unwind),
                    cond: cond_str,
                    expected: *expected,
                    msg: msg_str,
                }
            },
            TerminatorKind::Yield { value, resume, resume_arg, drop } => {
                let (resume_desc, _) = self.describe_place(resume_arg, local_decls);
                MirTerminator::Yield {
                    details: format!("{:?}", t),
                    source_info: format!("{:?}", t.source_info.span),
                    resume_target: format!("{:?}", resume),
                    drop_target: drop.map(|bb| format!("{:?}", bb)),
                    resume_arg: resume_desc,
                    value: format!("{:?}", value),
                }
            },
            TerminatorKind::CoroutineDrop => MirTerminator::CoroutineDrop {
                details: format!("{:?}", t),
                source_info: format!("{:?}", t.source_info.span),
            },
            TerminatorKind::FalseEdge { real_target, imaginary_target } => MirTerminator::FalseEdge {
                details: format!("{:?}", t),
                source_info: format!("{:?}", t.source_info.span),
                real_target: format!("{:?}", real_target),
                imaginary_target: format!("{:?}", imaginary_target),
            },
            TerminatorKind::FalseUnwind { real_target, unwind } => MirTerminator::FalseUnwind {
                details: format!("{:?}", t),
                source_info: format!("{:?}", t.source_info.span),
                real_target: format!("{:?}", real_target),
                unwind_target: unwind_action_to_string(unwind),
            },
            TerminatorKind::InlineAsm { template, operands, options, line_spans, targets, unwind, .. } => {
                MirTerminator::InlineAsm {
                    details: format!("{:?}", t),
                    source_info: format!("{:?}", t.source_info.span),
                    template: template.iter().map(|s| s.to_string()).collect(),
                    operands: operands.iter().map(|op| format!("{:?}", op)).collect(),
                    options: format!("{:?}", options),
                    line_spans: line_spans.iter().map(|span| format!("{:?}", span)).collect(),
                    targets: targets.iter().map(|bb| format!("{:?}", bb)).collect(),
                    unwind_target: Some(unwind_action_to_string(unwind)),
                }
            },
            // Any future pinned variant lands here and remains visible in telemetry.
            // catch-all for unhandled variants
            _ => MirTerminator::Unhandled {
                details: format!("{:?}", t),
                source_info: format!("{:?}", t.source_info.span),
            },
        })
    }
}

/// Build the Phase-B producer-certified Cargo/rustc crate relation. Artifact
/// paths are used only as a run-local join key; callable identity is handled
/// separately using rustc stable hashes.
fn dep1_correlate_loaded_crates<'tcx>(
    tcx: TyCtxt<'tcx>,
    catalog_path: &Path,
) -> Result<(String, Vec<serde_json::Value>, Vec<serde_json::Value>), String> {
    let bytes = std::fs::read(catalog_path)
        .map_err(|e| format!("cannot read DEP1 artifact catalog {}: {e}", catalog_path.display()))?;
    let root: serde_json::Value = serde_json::from_slice(&bytes)
        .map_err(|e| format!("invalid DEP1 artifact catalog JSON: {e}"))?;
    let catalog = root.get("catalog").ok_or("DEP1 catalog wrapper lacks catalog")?;
    let path_index = catalog.get("exact_path_index").and_then(serde_json::Value::as_object)
        .ok_or("DEP1 catalog lacks exact_path_index")?;
    let metadata = root.get("cargo_metadata").ok_or("DEP1 catalog wrapper lacks cargo_metadata")?;
    let selected_package_id = root.get("selected_package_id").and_then(serde_json::Value::as_str)
        .ok_or("DEP1 catalog wrapper lacks selected_package_id")?;
    let target = root.get("target_triple").and_then(serde_json::Value::as_str)
        .ok_or("DEP1 catalog wrapper lacks target_triple")?;

    let mut packages: BTreeMap<String, serde_json::Value> = BTreeMap::new();
    for package in metadata.get("packages").and_then(serde_json::Value::as_array).into_iter().flatten() {
        if let Some(id) = package.get("id").and_then(serde_json::Value::as_str) {
            packages.insert(id.to_string(), package.clone());
        }
    }
    let mut runtime_packages = BTreeSet::from([selected_package_id.to_string()]);
    let nodes = metadata.get("resolve").and_then(|r| r.get("nodes")).and_then(serde_json::Value::as_array)
        .ok_or("Cargo metadata resolve.nodes missing")?;
    let mut frontier = vec![selected_package_id.to_string()];
    while let Some(package_id) = frontier.pop() {
        let Some(node) = nodes.iter().find(|n| n.get("id").and_then(serde_json::Value::as_str) == Some(package_id.as_str())) else { continue; };
        for dep in node.get("deps").and_then(serde_json::Value::as_array).into_iter().flatten() {
            let Some(dep_id) = dep.get("pkg").and_then(serde_json::Value::as_str) else { continue; };
            let normal = dep.get("dep_kinds").and_then(serde_json::Value::as_array).into_iter().flatten()
                .any(|kind| kind.get("kind").map_or(true, serde_json::Value::is_null));
            if normal && runtime_packages.insert(dep_id.to_string()) { frontier.push(dep_id.to_string()); }
        }
    }
    let mut build_packages = BTreeSet::new();
    let mut build_frontier = vec![selected_package_id.to_string()];
    let mut build_seen = BTreeSet::new();
    while let Some(package_id) = build_frontier.pop() {
        if !build_seen.insert(package_id.clone()) { continue; }
        let Some(node) = nodes.iter().find(|n| n.get("id").and_then(serde_json::Value::as_str) == Some(package_id.as_str())) else { continue; };
        for dep in node.get("deps").and_then(serde_json::Value::as_array).into_iter().flatten() {
            let Some(dep_id) = dep.get("pkg").and_then(serde_json::Value::as_str) else { continue; };
            let kinds = dep.get("dep_kinds").and_then(serde_json::Value::as_array).into_iter().flatten();
            if kinds.clone().any(|kind| kind.get("kind").and_then(serde_json::Value::as_str) == Some("build")) {
                build_packages.insert(dep_id.to_string());
            }
            if kinds.clone().any(|kind| kind.get("kind").map_or(true, serde_json::Value::is_null)) {
                build_frontier.push(dep_id.to_string());
            }
        }
    }
    let package_scope: Vec<_> = packages.iter().map(|(id, package)| {
        let reason = if runtime_packages.contains(id) { "normal_runtime_closure" }
            else if build_packages.contains(id) { "build_dependency_only" }
            else { "not_in_selected_runtime_scope" };
        serde_json::json!({
            "package_id":id,
            "manifest_path":package.get("manifest_path"),
            "runtime_eligible":runtime_packages.contains(id),
            "scope_reason":reason
        })
    }).collect();

    let sysroot = std::fs::canonicalize(&tcx.sess.sysroot).unwrap_or_else(|_| tcx.sess.sysroot.clone());
    let mut rows = Vec::new();
    for &cnum in tcx.used_crates(()) {
        let stable_id = tcx.stable_crate_id(cnum);
        let source = tcx.used_crate_source(cnum);
        let source_paths: Vec<PathBuf> = source.paths().cloned().collect();
        let mut path_matches = Vec::new();
        let mut sysroot_only = !source_paths.is_empty();
        for path in &source_paths {
            let canonical = std::fs::canonicalize(path).unwrap_or_else(|_| path.clone());
            if !canonical.starts_with(&sysroot) { sysroot_only = false; }
            let original_s = path.to_string_lossy().into_owned();
            let canonical_s = canonical.to_string_lossy().into_owned();
            for key in [original_s.as_str(), canonical_s.as_str()] {
                if let Some(matches) = path_index.get(key).and_then(serde_json::Value::as_array) {
                    path_matches.extend(matches.iter().cloned());
                }
            }
        }
        // The same Cargo row is indexed by both original and canonical path,
        // and may also be reached via rlib and rmeta. Collapse only identical
        // artifact units, never by display/crate name.
        let mut units = BTreeMap::<String, serde_json::Value>::new();
        for entry in path_matches {
            let artifact = entry.get("artifact").ok_or("artifact index unit lacks artifact record")?;
            let key = serde_json::to_string(&serde_json::json!({
                "package_id":artifact.get("package_id"),
                "manifest_path":artifact.get("manifest_path"),
                "target":artifact.get("target"),
                "profile":artifact.get("profile"),
                "features":artifact.get("features")
            })).unwrap();
            units.entry(key).or_insert(entry);
        }

        let (package_id, manifest_path, target_name, target_kinds, crate_types, matched_path, eligible, reason) = if sysroot_only {
            (None, None, None, Vec::<String>::new(), Vec::<String>::new(), None, false, "sysroot_out_of_scope")
        } else if units.len() != 1 {
            (None, None, None, Vec::new(), Vec::new(), None, false, "unresolved_scope_identity")
        } else {
            let entry = units.values().next().unwrap();
            let artifact = entry.get("artifact").unwrap();
            let package_id = artifact.get("package_id").and_then(serde_json::Value::as_str).ok_or("artifact package_id missing")?;
            let package = packages.get(package_id).ok_or_else(|| format!("correlated Cargo PackageId absent from metadata: {package_id}"))?;
            let t = artifact.get("target").ok_or("Cargo artifact target missing")?;
            let target_name = t.get("name").and_then(serde_json::Value::as_str).unwrap_or("");
            let target_kinds: Vec<String> = t.get("kind").and_then(serde_json::Value::as_array).into_iter().flatten().filter_map(serde_json::Value::as_str).map(str::to_string).collect();
            let crate_types: Vec<String> = t.get("crate_types").and_then(serde_json::Value::as_array).into_iter().flatten().filter_map(serde_json::Value::as_str).map(str::to_string).collect();
            let manifest = artifact.get("manifest_path").and_then(serde_json::Value::as_str).unwrap_or("");
            let proc_macro = target_kinds.iter().any(|k| k == "proc-macro") || crate_types.iter().any(|k| k == "proc-macro");
            let custom_build = target_kinds.iter().any(|k| k == "custom-build");
            let files = artifact.get("filenames").and_then(serde_json::Value::as_array).cloned().unwrap_or_default();
            let target_component = format!("{}{}{}", std::path::MAIN_SEPARATOR, target, std::path::MAIN_SEPARATOR);
            let target_side = files.iter().filter_map(serde_json::Value::as_str).any(|p| p.contains(&target_component));
            let in_runtime = runtime_packages.contains(package_id);
            let reason = if proc_macro { "proc_macro_body_excluded" }
                else if custom_build { "build_script_body_excluded" }
                else if !target_side { "host_only_unit" }
                else if !in_runtime { "not_in_normal_runtime_closure" }
                else { "runtime_dependency_eligible" };
            let eligible = reason == "runtime_dependency_eligible" && package.get("id").is_some();
            let selected_path = entry.get("path_original").and_then(serde_json::Value::as_str).unwrap_or("").to_string();
            (Some(package_id.to_string()), Some(manifest.to_string()), Some(target_name.to_string()), target_kinds, crate_types, Some(selected_path), eligible, reason)
        };

        let mut row = serde_json::json!({
            "crate_num_diagnostic":format!("{:?}", cnum),
            "stable_crate_id":format!("{:016x}", stable_id.as_u64()),
            "crate_source_paths":source_paths.iter().map(|p| p.to_string_lossy().into_owned()).collect::<Vec<_>>(),
            "package_id":package_id,
            "manifest_path":manifest_path,
            "cargo_target_name":target_name,
            "cargo_target_kind":target_kinds,
            "cargo_crate_types":crate_types,
            "matched_artifact_path":matched_path,
            "runtime_eligible":eligible,
            "scope_reason":reason
        });
        if reason == "unresolved_scope_identity" {
            if let Some(obj) = row.as_object_mut() { obj.insert("body_status".to_string(), serde_json::Value::String("unresolved_scope_identity".to_string())); }
            rows.push(row);
            continue;
        }
        rows.push(row);
    }
    Ok((target.to_string(), rows, package_scope))
}

fn dep1_stable_def_id<'tcx>(tcx: TyCtxt<'tcx>, def_id: DefId) -> String {
    format!("defpathhash-v1:{}", tcx.def_path_hash(def_id).0.to_hex())
}

/// The pinned compiler derives HashStable for Instance and InstanceKind.
/// Hashing the real value through rustc's stable hashing context includes the
/// stable DefId, instance kind, and GenericArgs while excluding session-local
/// numbering and spans.
fn dep1_stable_instance_id<'tcx>(tcx: TyCtxt<'tcx>, instance: ty::Instance<'tcx>) -> String {
    let hash = tcx.with_stable_hashing_context(|mut hcx| {
        let mut hasher = StableHasher::new();
        hcx.while_hashing_spans(false, |hcx| instance.hash_stable(hcx, &mut hasher));
        hasher.finish::<Hash128>()
    });
    format!("instance-hash-v1:{:032x}", hash.as_u128())
}

fn dep1_call_key(caller_instance_id: &str, basic_block: u64, callee_identity: &str) -> String {
    format!("dep1-call-v1:{caller_instance_id}:bb{basic_block}:{callee_identity}")
}

/// Concrete higher-order callback activation identity.  It is deliberately
/// distinct from the enclosing MIR Call identity: e.g. `std::thread::spawn`
/// remains an out-of-scope sysroot leaf while its local closure body is a
/// separately represented Rust activation.
fn dep1_callback_key(
    caller_instance_id: &str,
    basic_block: u64,
    callback_ordinal: u64,
    callback_instance_id: &str,
) -> String {
    format!(
        "dep1-callback-v1:{caller_instance_id}:bb{basic_block}:callback{callback_ordinal}:{callback_instance_id}"
    )
}

fn dep1_instance_function_key(instance_id: &str) -> String {
    format!("dep1-instance::{instance_id}")
}

fn dep1_instance_node_id(instance_id: &str, basic_block: usize) -> String {
    format!("rust::{}::bb{basic_block}", dep1_instance_function_key(instance_id))
}

/// Staged P2 generated-body gate. Scope is inherited from a represented Drop,
/// never from the compiler definition crate of a generated shim.
pub(crate) fn dep1_drop_glue_enabled() -> bool {
    std::env::var("CREMA_INTERNAL_DEP1_DG2").as_deref() == Ok("1")
}

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
enum Dep1BodyProvider { ItemMir, CompilerGeneratedInstanceMir }

impl Dep1BodyProvider {
    fn for_instance(instance: ty::Instance<'_>) -> Self {
        if matches!(instance.def, ty::InstanceKind::DropGlue(..)) {
            Self::CompilerGeneratedInstanceMir
        } else { Self::ItemMir }
    }
    fn name(self) -> &'static str {
        match self { Self::ItemMir => "item_mir", Self::CompilerGeneratedInstanceMir => "compiler_generated_instance_mir" }
    }
    fn query(self) -> &'static str {
        match self { Self::ItemMir => "optimized_mir", Self::CompilerGeneratedInstanceMir => "instance_mir" }
    }
}

fn dep1_drop_key(caller: &str, bb: u64, glue: &str) -> String {
    format!("dep1-drop-v1:{caller}:bb{bb}:mir_drop:{glue}")
}

struct Dep1DiscoveredBody<'tcx> {
    instance: ty::Instance<'tcx>,
    body: &'tcx Body<'tcx>,
}

/// Certify a lifecycle request against authoritative native DEP1 identity.
/// Definition/path equality never substitutes for concrete Instance equality.
fn a3_dep1_certify_request(
    request: &mut serde_json::Value,
    bodies: &[serde_json::Value],
    calls: &[serde_json::Value],
) -> Result<(), String> {
    let identity = request["instance_id"].as_str().ok_or(
        "P2_R10_SEMANTIC_OWNERSHIP_BLOCKER: lifecycle request lacks concrete Instance")?;
    let Some(body) = bodies.iter().find(|b| b["instance_id"] == identity
        && b["body_status"] == "represented_body"
        && b["definition_id"] == request["definition_id"]) else {
        // Lifecycle may see a sysroot user destructor behind represented glue.
        // Its exact accepted leaf classification does not acquire its body.
        if let Some(leaf) = calls.iter().find(|c| c["resolved_instance_id"] == identity
            && c["resolved_definition_id"] == request["definition_id"]
            && c["body_status"] == "out_of_scope") {
            request["classification"] = serde_json::json!("A3_ONLY_OUT_OF_SCOPE_INFORMATION");
            request["scope_reason"] = leaf["scope_reason"].clone();
            request["program_body_imported"] = serde_json::json!(false);
            return Ok(());
        }
        return Err(format!("P2_R10_RESIDUAL_DEP1_ACQUISITION_GAP: required lifecycle body {identity} absent from DEP1"));
    };
    if request["request_kind"] == "mir_call" {
        let Some(call) = calls.iter().find(|c| c["caller_instance_id"] == request["caller_instance_id"]
            && c["basic_block"] == request["basic_block"]
            && c["resolved_instance_id"] == request["instance_id"]
            && c["body_status"] == "represented_body") else {
            return Err("P2_R10_SEMANTIC_OWNERSHIP_BLOCKER: lifecycle Call request has no exact DEP1 activation".into());
        };
        request["call_key"] = call["call_key"].clone();
        request["activation_kind"] = serde_json::json!("mir_call");
    }
    request["classification"] = serde_json::json!("EXACT_DEP1_BODY_OVERLAP");
    request["activation_classification"] = serde_json::json!("EXACT_DEP1_ACTIVATION_OVERLAP");
    request["lifecycle_body_source"] = serde_json::json!("dep1_authoritative_body");
    request["body_provider_kind"] = body["body_provider_kind"].clone();
    request["package_id"] = body["package_id"].clone();
    Ok(())
}

/// A3 body requests are analysis provenance when DEP1 owns the exact Instance.
/// The legacy DefPath is only a worklist/display key: overlap decisions use
/// native Instance hashes produced in the same rustc callback. Drop requests
/// use the user-destructor Call *inside the exact compiler-certified glue*,
/// never replace the original Drop activation with that user body.
fn a3_dep1_body_reuse_requests<'tcx>(
    tcx: TyCtxt<'tcx>,
    represented: &[Dep1DiscoveredBody<'tcx>],
    bodies: &[serde_json::Value],
    calls: &[serde_json::Value],
    native_calls: &[serde_json::Value],
) -> Result<BTreeMap<String, Vec<serde_json::Value>>, String> {
    let mut requests = native_calls.to_vec();
    for caller in represented {
        let caller_id = dep1_stable_instance_id(tcx, caller.instance);
        for (bb, data) in caller.body.basic_blocks.iter_enumerated() {
            let Some(term) = data.terminator.as_ref() else { continue; };
            let TerminatorKind::Drop { place, .. } = &term.kind else { continue; };
            let concrete_ty = caller.instance.try_instantiate_mir_and_normalize_erasing_regions(
                tcx, ty::TypingEnv::fully_monomorphized(),
                ty::EarlyBinder::bind(place.ty(&caller.body.local_decls, tcx).ty),
            ).map_err(|_| "P2_R10_SEMANTIC_OWNERSHIP_BLOCKER: unresolved concrete lifecycle Drop type")?;
            let TyKind::Adt(adt, _) = concrete_ty.kind() else { continue; };
            let Some(destructor) = adt.destructor(tcx) else { continue; };
            let Some(drop) = calls.iter().find(|c| c["caller_instance_id"] == caller_id
                && c["basic_block"] == bb.index() && c["activation_kind"] == "mir_drop") else {
                return Err(format!("P2_R10_RESIDUAL_DEP1_ACQUISITION_GAP: lifecycle Drop lacks exact DEP1 activation {caller_id}:bb{}",bb.index()));
            };
            let glue = drop["resolved_instance_id"].as_str().ok_or("P2_R10_SEMANTIC_OWNERSHIP_BLOCKER: unresolved lifecycle glue")?;
            let definition = dep1_stable_def_id(tcx, destructor.did);
            let targets: Vec<_> = calls.iter().filter(|c| c["caller_instance_id"] == glue
                && (c["resolved_definition_id"] == definition || c["operand_definition_id"] == definition)).collect();
            let native_targets: BTreeSet<_> = targets.iter().filter_map(|c| c["resolved_instance_id"].as_str()).collect();
            if native_targets.len() != 1 {
                return Err(format!("P2_R10_SEMANTIC_OWNERSHIP_BLOCKER: lifecycle destructor request not certified by unique glue Call {glue}"));
            }
            let target = targets[0];
            requests.push(serde_json::json!({
                "request_kind":"mir_drop_user_destructor_information",
                "caller_instance_id":caller_id,"basic_block":bb.index(),
                "activation_kind":"mir_drop","call_key":drop["call_key"],
                "glue_instance_id":glue,"destructor_call_key":target["call_key"],
                "destructor_call_keys":targets.iter().map(|c| c["call_key"].clone()).collect::<Vec<_>>(),
                "requested_operand_definition_id":definition,
                "instance_id":target["resolved_instance_id"],"definition_id":target["resolved_definition_id"],
                "stable_crate_id":target["resolved_definition_id"].as_str().and_then(|d| d.strip_prefix("defpathhash-v1:")).map(|d| &d[..16]),
            }));
        }
    }
    let mut by_definition = BTreeMap::<String, Vec<serde_json::Value>>::new();
    for mut request in requests {
        a3_dep1_certify_request(&mut request, bodies, calls)?;
        let definition = request["definition_id"].as_str().ok_or("missing compiler definition")?.to_owned();
        let entries = by_definition.entry(definition).or_default();
        if !entries.contains(&request) { entries.push(request); }
    }
    for requests in by_definition.values_mut() {
        requests.sort_by_key(|r| r.to_string());
        for request in requests.iter() { eprintln!("A3_DEP1_REQUEST_V1: {}", request); }
    }
    // Out-of-scope leaves remain explicit information; MIR availability is not
    // permission to promote them into represented program-control bodies.
    for call in calls.iter().filter(|c| c["body_status"] == "out_of_scope") {
        eprintln!("A3_DEP1_LEAF_V1: {}", serde_json::json!({
            "classification":"A3_ONLY_OUT_OF_SCOPE_INFORMATION",
            "caller_instance_id":call["caller_instance_id"],"basic_block":call["basic_block"],
            "call_key":call["call_key"],"instance_id":call["resolved_instance_id"],
            "definition_id":call["resolved_definition_id"],"scope_reason":call["scope_reason"],
            "program_body_imported":false,
        }));
    }
    Ok(by_definition)
}

fn dep1_materialize_dependency_bodies<'tcx>(
    extractor: &mut MirExtractor,
    tcx: TyCtxt<'tcx>,
    represented: Vec<Dep1DiscoveredBody<'tcx>>,
    body_records: &[serde_json::Value],
    call_records: &mut [serde_json::Value],
) {
    let represented_ids: BTreeSet<String> = body_records.iter()
        .filter(|r| r.get("body_status").and_then(serde_json::Value::as_str) == Some("represented_body"))
        .filter_map(|r| r.get("instance_id").and_then(serde_json::Value::as_str).map(str::to_string))
        .collect();
    let non_local_ids: BTreeSet<String> = body_records.iter()
        .filter(|r| r.get("body_status").and_then(serde_json::Value::as_str) == Some("represented_body")
            && r.get("local").and_then(serde_json::Value::as_bool) == Some(false))
        .filter_map(|r| r.get("instance_id").and_then(serde_json::Value::as_str).map(str::to_string))
        .collect();
    let local_function_keys: BTreeMap<String,String> = represented.iter()
        .filter(|body| body.instance.def_id().is_local())
        .map(|body| (dep1_stable_instance_id(tcx,body.instance),tcx.def_path_str(body.instance.def_id())))
        .collect();
    let mut call_index = BTreeMap::<(String, u64), usize>::new();
    for (index, call) in call_records.iter().enumerate() {
        // A higher-order callback is a second activation rooted at the same MIR
        // Call block; it must never replace the primary callee record used to
        // annotate that Call terminator.
        if call.get("activation_kind").and_then(serde_json::Value::as_str)
            == Some("higher_order_callback")
        {
            continue;
        }
        if let (Some(caller), Some(bb)) = (
            call.get("caller_instance_id").and_then(serde_json::Value::as_str),
            call.get("basic_block").and_then(serde_json::Value::as_u64),
        ) {
            call_index.insert((caller.to_string(), bb), index);
        }
    }

    for discovered in represented {
        let def_id = discovered.instance.def_id();
        if def_id.is_local() { continue; }
        let instance_id = dep1_stable_instance_id(tcx, discovered.instance);
        if !non_local_ids.contains(&instance_id) { continue; }
        let function_key = dep1_instance_function_key(&instance_id);
        let body = discovered.body;
        let mut blocks = Vec::with_capacity(body.basic_blocks.len());
        for (bb, data) in body.basic_blocks.iter_enumerated() {
            let mut terminator = extractor.convert_terminator_with_owner(
                &data.terminator, &data.statements, &body.local_decls, tcx, def_id,
                Some(instance_id.clone()), &function_key, bb.index());
            if let Some(MirTerminator::Call {
                resolved_instance_callees,
                instance_dispatch_observed,
                instance_dispatch_external,
                instance_dispatch_unresolved,
                ..
            }) = terminator.as_mut() {
                *instance_dispatch_observed = true;
                *instance_dispatch_external = true;
                if let Some(call_idx) = call_index.get(&(instance_id.clone(), bb.index() as u64)).copied() {
                    let call = &call_records[call_idx];
                    let status = call.get("body_status").and_then(serde_json::Value::as_str).unwrap_or("unknown");
                    let target = call.get("resolved_instance_id").and_then(serde_json::Value::as_str).unwrap_or("");
                    if status == "represented_body" && represented_ids.contains(target)
                        && (non_local_ids.contains(target) || (dep1_drop_glue_enabled() && local_function_keys.contains_key(target))) {
                        resolved_instance_callees.push(local_function_keys.get(target).cloned()
                            .unwrap_or_else(|| dep1_instance_function_key(target)));
                        *instance_dispatch_external = false;
                    } else if matches!(status, "unresolved_instance" | "virtual_or_dynamic_unresolved" | "unresolved_scope_identity") {
                        *instance_dispatch_unresolved = true;
                    }
                    call_records[call_idx]["icfg_node"] = serde_json::Value::String(
                        dep1_instance_node_id(&instance_id, bb.index())
                    );
                }
            }
            if dep1_drop_glue_enabled() {
                if let Some(index) = call_index.get(&(instance_id.clone(),bb.index() as u64)).copied() {
                    call_records[index]["icfg_node"] = serde_json::json!(dep1_instance_node_id(&instance_id,bb.index()));
                }
            }
            blocks.push(MirBasicBlock {
                block_id: bb.index(),
                statements: data.statements.iter()
                    .map(|stmt| extractor.convert_statement(stmt, &body.local_decls, tcx))
                    .collect(),
                terminator,
            });
        }
        extractor.rust_function_arg_counts.insert(function_key.clone(), body.arg_count);
        extractor.mir_representation.functions.insert(function_key, blocks);
    }

    // Bind selected-crate call nodes to the exact reached dependency Instance.
    // The COV1 link was produced from DefPathHash + BasicBlock in the rustc
    // callback; this pass never searches names or pretty-rendered operands.
    let local_links = dep1_link_calls_to_local_icfg(tcx, call_records);
    for link in &local_links {
        let Some(call_key) = link.get("call_key").and_then(serde_json::Value::as_str) else { continue; };
        let Some(call) = call_records.iter().find(|c| c.get("call_key").and_then(serde_json::Value::as_str) == Some(call_key)) else { continue; };
        if call.get("body_status").and_then(serde_json::Value::as_str) != Some("represented_body") { continue; }
        let Some(target) = call.get("resolved_instance_id").and_then(serde_json::Value::as_str) else { continue; };
        if !non_local_ids.contains(target) { continue; }
        let Some(node_id) = link.get("icfg_node").and_then(serde_json::Value::as_str) else { continue; };
        let Some((function, bb)) = node_id.strip_prefix("rust::").and_then(|s| s.rsplit_once("::bb")) else { continue; };
        let Ok(bb) = bb.parse::<usize>() else { continue; };
        if let Some(MirBasicBlock { terminator: Some(MirTerminator::Call {
            resolved_instance_callees,
            instance_dispatch_observed,
            instance_dispatch_external,
            instance_dispatch_unresolved,
            ..
        }), .. }) = extractor.mir_representation.functions.get_mut(function).and_then(|blocks| blocks.iter_mut().find(|b| b.block_id == bb)) {
            resolved_instance_callees.clear();
            resolved_instance_callees.push(dep1_instance_function_key(target));
            *instance_dispatch_observed = true;
            *instance_dispatch_external = false;
            *instance_dispatch_unresolved = false;
        }
    }
    let mut all_links = local_links;
    for call in call_records.iter() {
        let (Some(call_key), Some(node_id), Some(caller_instance), Some(bb)) = (
            call.get("call_key").and_then(serde_json::Value::as_str),
            call.get("icfg_node").and_then(serde_json::Value::as_str),
            call.get("caller_instance_id").and_then(serde_json::Value::as_str),
            call.get("basic_block").and_then(serde_json::Value::as_u64),
        ) else { continue; };
        all_links.push(serde_json::json!({
            "call_key":call_key,
            "icfg_node":node_id,
            "caller_instance_id":caller_instance,
            "basic_block":bb,
            "callee_identity":call.get("resolved_instance_id").and_then(serde_json::Value::as_str)
                .or_else(|| call.get("resolved_definition_id").and_then(serde_json::Value::as_str))
                .or_else(|| call.get("operand_definition_id").and_then(serde_json::Value::as_str))
                .unwrap_or("unresolved")
        }));
    }
    if dep1_drop_glue_enabled() {
        for link in &mut all_links {
            if let Some(binding) = call_records.iter().find(|b| b["call_key"] == link["call_key"]) {
                link["caller_definition_id"] = binding["caller_definition_id"].clone();
            }
        }
    }
    all_links.sort_by(|a,b| a.get("call_key").and_then(serde_json::Value::as_str).cmp(&b.get("call_key").and_then(serde_json::Value::as_str)));
    all_links.dedup_by(|a,b| a.get("call_key") == b.get("call_key") && a.get("icfg_node") == b.get("icfg_node"));
    if dep1_drop_glue_enabled() {
        for call in call_records.iter().filter(|c|
            c["activation_kind"] == "mir_drop"
                && c.get("body_status").and_then(serde_json::Value::as_str) == Some("represented_body")
        ) {
            let node = call.get("icfg_node").and_then(serde_json::Value::as_str)
                .or_else(|| all_links.iter().find(|l| l["call_key"] == call["call_key"]).and_then(|l| l["icfg_node"].as_str()));
            let Some((function,bb)) = node.and_then(|n| n.strip_prefix("rust::")).and_then(|n| n.rsplit_once("::bb")) else { continue; };
            let bb: usize = bb.parse().expect("compiler linked block");
            let target = call["resolved_instance_id"].as_str().expect("Drop Instance");
            extractor.drop_destructors.insert((function.to_owned(),bb),dep1_instance_function_key(target));
        }
    }
    extractor.dep1_icfg_callsite_links = all_links;
}

fn dep1_is_stitched_call_node(extractor: &MirExtractor, node_id: &str) -> bool {
    let linked_keys: BTreeSet<&str> = extractor.dep1_icfg_callsite_links.iter()
        .filter(|link| link.get("icfg_node").and_then(serde_json::Value::as_str) == Some(node_id))
        .filter_map(|link| link.get("call_key").and_then(serde_json::Value::as_str))
        .collect();
    extractor.dep1_exact_call_bindings.iter().any(|call|
        call.get("call_key").and_then(serde_json::Value::as_str).is_some_and(|key| linked_keys.contains(key))
            && call.get("body_status").and_then(serde_json::Value::as_str) == Some("represented_body")
            && call.get("resolved_instance_id").and_then(serde_json::Value::as_str).is_some_and(|target|
                extractor.dep1_body_statuses.iter().any(|body|
                    body.get("instance_id").and_then(serde_json::Value::as_str) == Some(target)
                        && body.get("body_status").and_then(serde_json::Value::as_str) == Some("represented_body")
                        && body.get("local").and_then(serde_json::Value::as_bool) == Some(false)
                )
            )
    )
}


fn dep1_is_dynamic_trait_drop_summary_node(extractor: &MirExtractor, node_id: &str) -> bool {
    let linked_keys: BTreeSet<&str> = extractor.dep1_icfg_callsite_links.iter()
        .filter(|link| link.get("icfg_node").and_then(serde_json::Value::as_str) == Some(node_id))
        .filter_map(|link| link.get("call_key").and_then(serde_json::Value::as_str))
        .collect();
    extractor.dep1_exact_call_bindings.iter().any(|call|
        call.get("call_key").and_then(serde_json::Value::as_str).is_some_and(|key| linked_keys.contains(key))
            && call.get("activation_kind").and_then(serde_json::Value::as_str) == Some("mir_drop")
            && call.get("body_status").and_then(serde_json::Value::as_str) == Some("dynamic_drop_summary")
            && call.get("dynamic_drop_summary_v1").and_then(serde_json::Value::as_object)
                .is_some_and(|summary| summary.get("semantics").and_then(serde_json::Value::as_str)
                    == Some("opaque_dynamic_destructor_may_effect_v1"))
    )
}

/// Join DEP1 call records to selected-crate MIR nodes using compiler identity
/// and block index while still in the rustc session. DefPath display strings
/// are used only to name the already-existing ICFG node after the semantic
/// relation has been established by DefPathHash.
fn dep1_link_calls_to_local_icfg<'tcx>(
    tcx: TyCtxt<'tcx>,
    calls: &mut [serde_json::Value],
) -> Vec<serde_json::Value> {
    let local_owners: BTreeMap<String, String> = tcx.hir().body_owners()
        .filter_map(|owner| {
            let def_id = owner.to_def_id();
            matches!(tcx.def_kind(owner), DefKind::Fn | DefKind::AssocFn | DefKind::Closure)
                .then(|| (dep1_stable_def_id(tcx, def_id), tcx.def_path_str(def_id)))
        }).collect();
    let mut links = BTreeMap::<String, serde_json::Value>::new();
    for call in calls {
        let Some(caller_def) = call.get("caller_definition_id").and_then(serde_json::Value::as_str) else { continue; };
        let Some(node_owner) = local_owners.get(caller_def) else { continue; };
        let Some(bb) = call.get("basic_block").and_then(serde_json::Value::as_u64) else { continue; };
        let Some(key) = call.get("call_key").and_then(serde_json::Value::as_str) else { continue; };
        let Some(caller_instance) = call.get("caller_instance_id").and_then(serde_json::Value::as_str) else { continue; };
        let callee_identity = call.get("resolved_instance_id")
            .and_then(serde_json::Value::as_str)
            .or_else(|| call.get("resolved_definition_id").and_then(serde_json::Value::as_str))
            .or_else(|| call.get("operand_definition_id").and_then(serde_json::Value::as_str))
            .unwrap_or("unresolved");
        links.insert(key.to_string(), serde_json::json!({
            "call_key":key,
            "icfg_node":format!("rust::{node_owner}::bb{bb}"),
            "caller_definition_id":caller_def,
            "caller_instance_id":caller_instance,
            "basic_block":bb,
            "callee_identity":callee_identity
        }));
    }
    links.into_values().collect()
}

fn dep1_classify_resolved_body_status<F>(
    runtime_eligible: bool,
    scope_reason: &str,
    mir_available: F,
) -> &'static str
where
    F: FnOnce() -> bool,
{
    if scope_reason == "unresolved_scope_identity" {
        "unresolved_scope_identity"
    } else if !runtime_eligible {
        "out_of_scope"
    } else if !mir_available() {
        "body_unavailable"
    } else {
        "represented_body"
    }
}

/// Distinguish a foreign declaration (which has no Rust body by construction)
/// from an eligible Rust definition whose MIR should have been available.
/// The caller supplies rustc's structural `TyCtxt::is_foreign_item` result;
/// names and source text are not consulted.
fn dep1_body_unavailable_reason(is_foreign_item: bool) -> &'static str {
    if is_foreign_item {
        "intentionally_bodyless_foreign"
    } else {
        "rust_mir_unavailable"
    }
}

// Compiler-certified R1 value shapes. This proof is opt-in and is never
// reconstructed from debug names or the textual MIR exported for diagnostics.
fn dep1_r1_value_shape<'tcx>(tcx: TyCtxt<'tcx>, ty: ty::Ty<'tcx>) -> &'static str {
    match ty.kind() {
        TyKind::RawPtr(..) => "raw_pointer",
        TyKind::Ref(_, _, Mutability::Mut) => "mutable_reference",
        TyKind::Ref(..) => "shared_reference",
        TyKind::Adt(adt, _) if tcx.lang_items().owned_box() == Some(adt.did()) => "owned_box",
        // A concrete closure environment is a first-class compiler type.  Keep
        // it distinct from a generic aggregate so the P3 actual/formal bridge
        // can require an exact higher-order-callback certificate before moving
        // captured resource identity into the closure activation.
        TyKind::Closure(..) => "closure_environment",
        TyKind::Bool | TyKind::Char | TyKind::Int(_) | TyKind::Uint(_) | TyKind::Float(_) => "scalar",
        TyKind::Adt(..) | TyKind::Tuple(..) | TyKind::Array(..) => "aggregate",
        _ => "unsupported_value_shape",
    }
}

// R1 and R2 may preserve resource identity carried by aggregates.  The
// producer certifies only the structural aggregate shape; the identity
// consumer still requires an already-proved base/projected MAY relation before
// reporting `resource_binding_available`.
fn dep1_r2_return_value_shape<'tcx>(tcx: TyCtxt<'tcx>, ty: ty::Ty<'tcx>) -> &'static str {
    let r1 = dep1_r1_value_shape(tcx, ty);
    if r1 != "unsupported_value_shape" {
        return r1;
    }
    match ty.kind() {
        TyKind::Adt(..) | TyKind::Tuple(..) | TyKind::Array(..) => "aggregate",
        _ => "unsupported_value_shape",
    }
}

fn dep1_discover_bodies<'tcx>(
    tcx: TyCtxt<'tcx>,
    entry_hint: &str,
    correlations: &[serde_json::Value],
) -> Result<(Vec<serde_json::Value>, Vec<serde_json::Value>, Vec<Dep1DiscoveredBody<'tcx>>), String> {
    let normalized = entry_hint.strip_prefix("rust::").unwrap_or(entry_hint).trim_end_matches("::bb0");
    let roots: Vec<_> = tcx.hir().body_owners().filter(|id| {
        matches!(tcx.def_kind(*id), DefKind::Fn | DefKind::AssocFn | DefKind::Closure)
            && { let p = tcx.def_path_str(id.to_def_id()); p == normalized || p.ends_with(&format!("::{normalized}")) }
    }).collect();
    if roots.len() != 1 { return Err(format!("DEP1 entry must resolve uniquely to a local MIR owner, found {}", roots.len())); }

    let by_stable_crate: BTreeMap<String, &serde_json::Value> = correlations.iter().filter_map(|row| {
        row.get("stable_crate_id").and_then(serde_json::Value::as_str).map(|id| (id.to_string(), row))
    }).collect();
    let typing_env = ty::TypingEnv::fully_monomorphized();
    let seed = ty::Instance::mono(tcx, roots[0].to_def_id());
    let mut worklist = std::collections::VecDeque::from([seed]);
    let mut visited_ids = BTreeSet::new();
    let mut body_records = Vec::new();
    let mut call_records = Vec::new();
    let mut represented = Vec::new();
    let generated_enabled = dep1_drop_glue_enabled();
    let mut origins = BTreeMap::<String, Vec<serde_json::Value>>::new();

    while let Some(caller) = worklist.pop_front() {
        let caller_instance_id = dep1_stable_instance_id(tcx, caller);
        if !visited_ids.insert(caller_instance_id.clone()) { continue; }
        let caller_def = caller.def_id();
        let provider = if generated_enabled { Dep1BodyProvider::for_instance(caller) } else { Dep1BodyProvider::ItemMir };
        if provider == Dep1BodyProvider::ItemMir && !tcx.is_mir_available(caller_def) {
            body_records.push(serde_json::json!({
                "instance_id":caller_instance_id,
                "definition_id":dep1_stable_def_id(tcx,caller_def),
                "body_status":"body_unavailable",
                "body_unavailable_reason":dep1_body_unavailable_reason(tcx.is_foreign_item(caller_def)),
                "local":caller_def.is_local()
            }));
            continue;
        }
        let body = match provider {
            Dep1BodyProvider::ItemMir => tcx.optimized_mir(caller_def),
            Dep1BodyProvider::CompilerGeneratedInstanceMir => tcx.instance_mir(caller.def),
        };
        represented.push(Dep1DiscoveredBody { instance: caller, body });
        let caller_package = if caller_def.is_local() { None } else {
            by_stable_crate.get(&format!("{:016x}", tcx.stable_crate_id(caller_def.krate)))
                .and_then(|r| r.get("package_id")).and_then(serde_json::Value::as_str).map(str::to_string)
        };
        body_records.push(serde_json::json!({
            "instance_id":caller_instance_id,
            "definition_id":dep1_stable_def_id(tcx,caller_def),
            "diagnostic_name":tcx.def_path_str(caller_def),
            "package_id":caller_package,
            "body_status":"represented_body",
            "local":caller_def.is_local(),
            "mir_query":"optimized_mir",
            "instance_context_preserved":true
        }));
        if generated_enabled {
            let record = body_records.last_mut().expect("represented body");
            record["body_provider_kind"] = serde_json::json!(provider.name());
            record["mir_query"] = serde_json::json!(provider.query());
            record["compiler_definition_origin"] = serde_json::json!({
                "stable_crate_id":format!("{:016x}", tcx.stable_crate_id(caller_def.krate).as_u64()),
                "definition_id":dep1_stable_def_id(tcx,caller_def),
            });
            record["required_program_body"] = serde_json::json!(true);
            record["body_classification"] = serde_json::json!(if provider == Dep1BodyProvider::CompilerGeneratedInstanceMir { "required_compiler_generated_body" } else { "in_scope_item_body" });
        }
        if crate::identity::p3_actual_formal_enabled() {
            let abi = if matches!(tcx.def_kind(caller_def), DefKind::Fn | DefKind::AssocFn) {
                format!("{:?}", tcx.fn_sig(caller_def).instantiate_identity().skip_binder().abi)
            } else if matches!(tcx.def_kind(caller_def), DefKind::Closure) {
                // This is deliberately not presented as a source-language ABI.
                // The represented edge enters the compiler-generated closure
                // MIR body directly; P3 accepts this boundary only together
                // with a concrete `higher_order_callback` activation and the
                // exact closure-environment operand proof below.
                "rustc_closure_body_v1".to_string()
            } else { "unsupported_callable_abi".to_string() };
            let formals: Vec<_> = (1..=body.arg_count).map(|local| {
                let formal_local = Local::from_usize(local);
                let declared_ty = body.local_decls[formal_local].ty;
                let concrete_ty = caller.try_instantiate_mir_and_normalize_erasing_regions(
                    tcx,
                    typing_env,
                    ty::EarlyBinder::bind(declared_ty),
                ).map_err(|_| format!(
                    "P3_R1_UNRESOLVED_FORMAL_TYPE: instance normalization failed for {caller_instance_id} local {local}"
                ))?;
                Ok::<serde_json::Value, String>(serde_json::json!({
                    "argument_index":local-1,"formal_local":local,
                    "value_shape":dep1_r1_value_shape(tcx, concrete_ty),
                    "value_shape_basis":"rustc_instance_mir_and_normalize_erasing_regions_v1"
                }))
            }).collect::<Result<Vec<_>, String>>()?;
            let record = body_records.last_mut().expect("represented body record");
            record["formal_arguments_v1"] = serde_json::json!({"abi":abi,"arg_count":body.arg_count,"arguments":formals,"source":if provider == Dep1BodyProvider::CompilerGeneratedInstanceMir { "rustc_instance_mir_local_decls" } else { "rustc_optimized_mir_local_decls" }});
        }

        // P3-R1D: compiler-side proof of the exact DropGlue receiver ABI.
        // This metadata is emitted only for compiler-generated instance MIR;
        // consumers must not reconstruct it from rendered type names.
        if crate::identity::p3_drop_receiver_enabled()
            && provider == Dep1BodyProvider::CompilerGeneratedInstanceMir
        {
            let arguments: Vec<_> = body
                .args_iter()
                .map(|local| {
                    let ty = body.local_decls[local].ty;
                    serde_json::json!({
                        "local": local.index(),
                        "type_diagnostic": format!("{ty:?}"),
                        "raw_mutable_pointer": matches!(ty.kind(), TyKind::RawPtr(_, Mutability::Mut)),
                    })
                })
                .collect();
            body_records.last_mut().expect("represented body")["drop_receiver_v1"] = serde_json::json!({
                "arg_count": body.arg_count,
                "arguments": arguments,
                "source": "rustc_instance_mir_args_iter_local_decls",
            });
        }

        if crate::identity::p3_return_continuity_enabled() {
            let declared_ty = body.local_decls[rustc_middle::mir::RETURN_PLACE].ty;
            let concrete_ty = caller.try_instantiate_mir_and_normalize_erasing_regions(
                tcx,
                typing_env,
                ty::EarlyBinder::bind(declared_ty),
            ).map_err(|_| format!(
                "P3_R2_UNRESOLVED_RETURN_TYPE: instance normalization failed for {caller_instance_id}"
            ))?;
            let shape = if matches!(concrete_ty.kind(), TyKind::Tuple(fields) if fields.is_empty()) { "unit" }
                else { dep1_r2_return_value_shape(tcx, concrete_ty) };
            body_records.last_mut().expect("represented body")["return_place_v1"] = serde_json::json!({
                "local":rustc_middle::mir::RETURN_PLACE.index(),"value_shape":shape,
                "value_shape_basis":"rustc_instance_mir_and_normalize_erasing_regions_v1",
                "source":"rustc_mir_RETURN_PLACE"});
        }
        for (bb, data) in body.basic_blocks.iter_enumerated() {
            let Some(term) = data.terminator.as_ref() else { continue; };
            if generated_enabled {
                if let TerminatorKind::Drop { place, target, unwind, .. } = &term.kind {
                    let concrete_ty = caller.try_instantiate_mir_and_normalize_erasing_regions(
                        tcx, typing_env, ty::EarlyBinder::bind(place.ty(&body.local_decls,tcx).ty))
                        .map_err(|_| format!("unsupported_drop_semantics: type normalization failed for {caller_instance_id} bb{}",bb.index()))?;
                    let glue = ty::Instance::resolve_drop_in_place(tcx,concrete_ty);
                    if !matches!(glue.def, ty::InstanceKind::DropGlue(..)) {
                        return Err(format!("unsupported_drop_semantics: non-DropGlue executable Instance at {caller_instance_id} bb{}",bb.index()));
                    }
                    let glue_id = dep1_stable_instance_id(tcx,glue);
                    let origin = serde_json::json!({"acquisition_origin":"mir_drop","caller_instance_id":caller_instance_id,
                        "basic_block":bb.index(),"dropped_place_local":place.local.index(),
                        "projection_diagnostic":format!("{:?}",place.projection),"concrete_type_diagnostic":format!("{concrete_ty:?}"),
                        "resolution_basis":"Instance::resolve_drop_in_place"});
                    let is_dynamic_trait_drop = matches!(concrete_ty.kind(), TyKind::Dynamic(..));
                    let mut drop_place_proof = origin.clone();
                    if crate::identity::p3_drop_receiver_enabled() {
                        let projections: Vec<_> = place.projection.iter().map(|projection| match projection {
                            PlaceElem::Deref => serde_json::json!({"kind":"deref"}),
                            PlaceElem::Field(index, _) => serde_json::json!({"kind":"field","index":index.index()}),
                            _ => serde_json::json!({"kind":"unsupported","diagnostic":format!("{projection:?}")}),
                        }).collect();
                        drop_place_proof["typed_place_v1"] = serde_json::json!({
                            "local": place.local.index(),
                            "projection": projections,
                            "source": "rustc_mir_Drop_Place",
                        });
                    }
                    if is_dynamic_trait_drop {
                        // `DropGlue<dyn Trait>` is a runtime vtable dispatch boundary.
                        // `Instance::resolve_drop_in_place` names the generic glue entry,
                        // not a proof that the same glue recursively invokes itself.
                        // Keep the exact MIR Drop/control provenance but do not acquire
                        // that glue as an exact body.  Memory effects are conservatively
                        // widened at the dedicated summary edge below.
                        call_records.push(serde_json::json!({
                            "caller_instance_id":caller_instance_id,"caller_definition_id":dep1_stable_def_id(tcx,caller_def),
                            "basic_block":bb.index(),"activation_kind":"mir_drop",
                            "resolved_instance_id":glue_id.clone(),"resolved_definition_id":dep1_stable_def_id(tcx,glue.def_id()),
                            "resolved_diagnostic_name":format!("{:?}",glue),"package_id":null,
                            "body_status":"dynamic_drop_summary","runtime_eligible":true,
                            "scope_reason":"dynamic_trait_drop_summary","required_program_body":false,
                            "body_classification":"conservative_dynamic_dispatch_summary",
                            "normal_target":target.index(),"unwind_action":unwind_action_to_string(unwind),
                            "drop_place_v1":drop_place_proof,"normal_return_value_destination":null,
                            "dynamic_drop_summary_v1":{
                                "semantics":"opaque_dynamic_destructor_may_effect_v1",
                                "dispatch_basis":"rustc_TyKind::Dynamic_plus_Instance::resolve_drop_in_place",
                                "resolved_glue_instance_id":glue_id.clone(),
                                "normal_memory_effect":"widen_all_tracked_to_top",
                                "unwind_memory_effect":"widen_all_tracked_to_top",
                                "control_completion":"mir_drop_target_and_unwind_action"
                            }
                        }));
                        continue;
                    }
                    origins.entry(glue_id.clone()).or_default().push(origin);
                    call_records.push(serde_json::json!({
                        "caller_instance_id":caller_instance_id,"caller_definition_id":dep1_stable_def_id(tcx,caller_def),
                        "basic_block":bb.index(),"activation_kind":"mir_drop",
                        "resolved_instance_id":glue_id,"resolved_definition_id":dep1_stable_def_id(tcx,glue.def_id()),
                        "resolved_diagnostic_name":format!("{:?}",glue),"package_id":null,
                        "body_status":"represented_body","runtime_eligible":true,
                        "scope_reason":"represented_drop_reachability","required_program_body":true,
                        "body_classification":"required_compiler_generated_body",
                        "normal_target":target.index(),"unwind_action":unwind_action_to_string(unwind),
                        "drop_place_v1":drop_place_proof,"normal_return_value_destination":null,
                    }));
                    worklist.push_back(glue);
                    continue;
                }
            }
            let TerminatorKind::Call { func, args: actuals, destination, target, .. } = &term.kind else { continue; };
            let func_ty = func.ty(&body.local_decls, tcx);
            let (operand_def, args) = match func_ty.kind() {
                TyKind::FnDef(def_id, args) => (*def_id, *args),
                _ => {
                    call_records.push(serde_json::json!({"caller_instance_id":caller_instance_id,"caller_definition_id":dep1_stable_def_id(tcx,caller_def),"basic_block":bb.index(),"body_status":"virtual_or_dynamic_unresolved"}));
                    continue;
                }
            };
            let concrete_args = match caller.try_instantiate_mir_and_normalize_erasing_regions(tcx, typing_env, ty::EarlyBinder::bind(args)) {
                Ok(args) => args,
                Err(_) => {
                    call_records.push(serde_json::json!({"caller_instance_id":caller_instance_id,"caller_definition_id":dep1_stable_def_id(tcx,caller_def),"basic_block":bb.index(),"operand_definition_id":dep1_stable_def_id(tcx,operand_def),"body_status":"unresolved_instance"}));
                    continue;
                }
            };
            let resolved = match ty::Instance::try_resolve(tcx, typing_env, operand_def, concrete_args) {
                Ok(Some(instance)) => instance,
                Ok(None) | Err(_) => {
                    call_records.push(serde_json::json!({"caller_instance_id":caller_instance_id,"caller_definition_id":dep1_stable_def_id(tcx,caller_def),"basic_block":bb.index(),"operand_definition_id":dep1_stable_def_id(tcx,operand_def),"body_status":"unresolved_instance"}));
                    continue;
                }
            };
            let resolved_def = resolved.def_id();
            let resolved_instance_id = dep1_stable_instance_id(tcx, resolved);
            let resolved_def_id = dep1_stable_def_id(tcx, resolved_def);
            let correlation = if resolved_def.is_local() { None } else {
                by_stable_crate.get(&format!("{:016x}", tcx.stable_crate_id(resolved_def.krate))).copied()
            };
            let (package_id, eligible, scope_reason) = match correlation {
                None if resolved_def.is_local() => (None, true, "selected_package_local"),
                None => (None, false, "sysroot_or_unmapped_out_of_scope"),
                Some(record) => (
                    record.get("package_id").and_then(serde_json::Value::as_str).map(str::to_string),
                    record.get("runtime_eligible").and_then(serde_json::Value::as_bool).unwrap_or(false),
                    record.get("scope_reason").and_then(serde_json::Value::as_str).unwrap_or("unresolved_scope_identity"),
                ),
            };
            if eligible && matches!(resolved.def, ty::InstanceKind::Virtual(..)) {
                call_records.push(serde_json::json!({
                    "caller_instance_id":caller_instance_id,
                    "caller_definition_id":dep1_stable_def_id(tcx,caller_def),
                    "basic_block":bb.index(),
                    "operand_definition_id":dep1_stable_def_id(tcx,operand_def),
                    "resolved_definition_id":resolved_def_id,
                    "resolved_instance_id":resolved_instance_id,
                    "resolved_diagnostic_name":tcx.def_path_str(resolved_def),
                    "package_id":package_id,
                    "runtime_eligible":eligible,
                    "scope_reason":scope_reason,
                    "body_status":"virtual_or_dynamic_unresolved",
                    "body_unavailable_reason":null,
                    "trait_or_dispatch_resolution_changed_definition":operand_def != resolved_def
                }));
                continue;
            }
            let body_status = dep1_classify_resolved_body_status(eligible, scope_reason, || {
                tcx.is_mir_available(resolved_def)
            });
            let body_unavailable_reason = if body_status == "body_unavailable" {
                Some(dep1_body_unavailable_reason(tcx.is_foreign_item(resolved_def)))
            } else {
                None
            };
            call_records.push(serde_json::json!({
                "caller_instance_id":caller_instance_id,
                "caller_definition_id":dep1_stable_def_id(tcx,caller_def),
                "basic_block":bb.index(),
                "operand_definition_id":dep1_stable_def_id(tcx,operand_def),
                "resolved_definition_id":resolved_def_id,
                "resolved_instance_id":resolved_instance_id,
                "resolved_diagnostic_name":tcx.def_path_str(resolved_def),
                "package_id":package_id,
                "runtime_eligible":eligible,
                "scope_reason":scope_reason,
                "body_status":body_status,
                "body_unavailable_reason":body_unavailable_reason,
                "trait_or_dispatch_resolution_changed_definition":operand_def != resolved_def
            }));
            if crate::identity::p3_actual_formal_enabled() {
                let actual_proofs: Vec<_> = actuals.iter().enumerate().map(|(index, arg)| {
                    let (operand, place) = match &arg.node {
                        Operand::Copy(place) => ("copy", Some(place)),
                        Operand::Move(place) => ("move", Some(place)),
                        Operand::Constant(_) => ("constant", None),
                    };
                    let declared_ty = arg.node.ty(&body.local_decls, tcx);
                    let concrete_ty = caller.try_instantiate_mir_and_normalize_erasing_regions(
                        tcx,
                        typing_env,
                        ty::EarlyBinder::bind(declared_ty),
                    ).map_err(|_| format!(
                        "P3_R1_UNRESOLVED_ACTUAL_TYPE: instance normalization failed for {caller_instance_id} bb{} arg {index}",
                        bb.index()
                    ))?;
                    Ok::<serde_json::Value, String>(serde_json::json!({
                        "argument_index":index,"operand":operand,
                        "actual_local":place.map(|p|p.local.index()),
                        "direct_local":place.is_some_and(|p|p.projection.is_empty()),
                        "value_shape":dep1_r1_value_shape(tcx, concrete_ty),
                        "value_shape_basis":"rustc_instance_mir_and_normalize_erasing_regions_v1",
                        "source":"rustc_mir_call_operand"
                    }))
                }).collect::<Result<Vec<_>, String>>()?;
                call_records.last_mut().expect("resolved call record")["actual_operands_v1"] = serde_json::json!(actual_proofs);
            }
            if crate::identity::p3_return_continuity_enabled() {
                let fields: Option<Vec<_>> = destination.projection.iter().map(|p| match p {
                    PlaceElem::Field(index, _) => Some(serde_json::json!({"kind":"field","index":index.index()})),
                    _ => None,
                }).collect();
                call_records.last_mut().expect("resolved call")["return_destination_v1"] = serde_json::json!({
                    "local":destination.local.index(),"projection":fields,
                    "supported_projection":fields.is_some(),"has_normal_return":target.is_some(),
                    "normal_target":target.map(|bb|bb.index()),"source":"rustc_mir_Call_destination"});
            }
            if generated_enabled {
                let record = call_records.last_mut().expect("resolved Call");
                record["activation_kind"] = serde_json::json!("mir_call");
                record["required_program_body"] = serde_json::json!(eligible && !tcx.is_foreign_item(resolved_def));
                record["body_classification"] = serde_json::json!(if eligible && !tcx.is_foreign_item(resolved_def) { "in_scope_item_body" } else { "external_leaf" });
                record["observed_call"] = serde_json::json!(true);
                record["semantic_provider_required_for_current_gate"] = serde_json::json!(false);
                record["proof_depends_on_leaf_semantics"] = serde_json::json!(false);
                if body_status == "represented_body" {
                    origins.entry(resolved_instance_id.clone()).or_default().push(serde_json::json!({
                        "acquisition_origin":"mir_call","caller_instance_id":caller_instance_id,"basic_block":bb.index()}));
                }

                // DEP1-HOC1: `std::thread::spawn` is an out-of-scope sysroot
                // callee, but its argument is an independently executing local
                // FnOnce body.  The canonical A3 graph already models that MAY
                // branch.  Preserve it in P2 only when rustc can recover a
                // concrete callback Instance from argument 0 in the current
                // concrete caller Instance.
                //
                // The DefPath is read from the resolved DefId while rustc
                // identity is live; no MIR Debug string is parsed.  This rule is
                // intentionally pinned to the standard-library spawn API and is
                // not a generic "any closure argument is a callback" fallback.
                let is_std_thread_spawn = tcx.crate_name(resolved_def.krate).to_string() == "std"
                    && tcx.def_path_str(resolved_def) == "std::thread::spawn";
                if is_std_thread_spawn {
                    let callback_arg = actuals.get(0).ok_or_else(|| {
                        format!(
                            "DEP1-HOC1 thread::spawn has no callback argument at {caller_instance_id}:bb{}",
                            bb.index()
                        )
                    })?;
                    let declared_callback_ty = callback_arg.node.ty(&body.local_decls, tcx);
                    let concrete_callback_ty = caller
                        .try_instantiate_mir_and_normalize_erasing_regions(
                            tcx,
                            typing_env,
                            ty::EarlyBinder::bind(declared_callback_ty),
                        )
                        .map_err(|_| {
                            format!(
                                "DEP1-HOC1 unresolved concrete thread::spawn callback type at {caller_instance_id}:bb{}",
                                bb.index()
                            )
                        })?;
                    let callback_instance = match concrete_callback_ty.kind() {
                        // `thread::spawn::<F>` invokes `F: FnOnce()`.  For the
                        // local closure case exercised by shared-register, the
                        // concrete closure args are already normalized in the
                        // caller Instance.  Construct exactly that Instance; do
                        // not call `Instance::mono` on a possibly generic DefId.
                        TyKind::Closure(callback_def, callback_args) => {
                            Some(ty::Instance::new(*callback_def, *callback_args))
                        }
                        // A function item passed as `F` has no closure
                        // environment and reaches its body through FnOnce
                        // machinery with a different actual/formal relation.
                        // Do not pretend the provider argument is argument 0 of
                        // that function.  Leave this distinct case fail-closed
                        // until it has its own structural certificate.
                        _ => None,
                    }
                    .ok_or_else(|| {
                        format!(
                            "DEP1-HOC1 thread::spawn callback is not a concrete local Closure Instance at {caller_instance_id}:bb{}",
                            bb.index()
                        )
                    })?;
                    let callback_def = callback_instance.def_id();
                    if !callback_def.is_local() {
                        return Err(format!(
                            "DEP1-HOC1 thread::spawn callback is not local to the selected package: {}",
                            tcx.def_path_str(callback_def)
                        ));
                    }
                    if !tcx.is_mir_available(callback_def) {
                        return Err(format!(
                            "DEP1-HOC1 local thread::spawn callback has no MIR body: {}",
                            tcx.def_path_str(callback_def)
                        ));
                    }
                    let callback_instance_id = dep1_stable_instance_id(tcx, callback_instance);
                    let callback_definition_id = dep1_stable_def_id(tcx, callback_def);
                    let callback_actual_operands = if crate::identity::p3_actual_formal_enabled() {
                        let (operand, place) = match &callback_arg.node {
                            Operand::Copy(place) => ("copy", Some(place)),
                            Operand::Move(place) => ("move", Some(place)),
                            Operand::Constant(_) => ("constant", None),
                        };
                        let proof = serde_json::json!({
                            "argument_index":0,
                            "operand":operand,
                            "actual_local":place.map(|p|p.local.index()),
                            "direct_local":place.is_some_and(|p|p.projection.is_empty()),
                            "value_shape":dep1_r1_value_shape(tcx, concrete_callback_ty),
                            "value_shape_basis":"rustc_instance_mir_and_normalize_erasing_regions_v1",
                            "source":"rustc_mir_thread_spawn_callback_operand"
                        });
                        Some(serde_json::json!([proof]))
                    } else {
                        None
                    };
                    let mut callback_record = serde_json::json!({
                        "caller_instance_id":caller_instance_id,
                        "caller_definition_id":dep1_stable_def_id(tcx,caller_def),
                        "basic_block":bb.index(),
                        "activation_kind":"higher_order_callback",
                        "callback_semantics":"spawn_may_once",
                        "callback_ordinal":0,
                        "callback_argument_index":0,
                        "callback_instance_basis":"rustc_concrete_call_operand_type_v1",
                        "callback_provider_definition_id":resolved_def_id,
                        "callback_provider_instance_id":resolved_instance_id,
                        "resolved_definition_id":callback_definition_id,
                        "resolved_instance_id":callback_instance_id,
                        "resolved_diagnostic_name":tcx.def_path_str(callback_def),
                        "package_id":null,
                        "runtime_eligible":true,
                        "scope_reason":"selected_package_local_callback",
                        "body_status":"represented_body",
                        "body_unavailable_reason":null,
                        "required_program_body":true,
                        "body_classification":"higher_order_callback_body",
                        "observed_call":true,
                        "semantic_provider_required_for_current_gate":false,
                        "proof_depends_on_leaf_semantics":false,
                        "normal_target":target.map(|bb|bb.index()),
                    });
                    if let Some(actual_operands) = callback_actual_operands {
                        callback_record["actual_operands_v1"] = actual_operands;
                        callback_record["callback_environment_v1"] = serde_json::json!({
                            "argument_index":0,
                            "value_shape":"closure_environment",
                            "binding_basis":"rustc_concrete_thread_spawn_operand_to_closure_mir_self_v1"
                        });
                    }
                    call_records.push(callback_record);
                    origins.entry(callback_instance_id.clone()).or_default().push(serde_json::json!({
                        "acquisition_origin":"higher_order_callback",
                        "callback_semantics":"spawn_may_once",
                        "caller_instance_id":caller_instance_id,
                        "basic_block":bb.index(),
                        "callback_argument_index":0
                    }));
                    worklist.push_back(callback_instance);
                }
            }
            if body_status == "represented_body" { worklist.push_back(resolved); }
        }
    }
    if generated_enabled {
        for record in &mut body_records {
            if let Some(id) = record["instance_id"].as_str() {
                let mut reasons = origins.remove(id).unwrap_or_else(|| vec![serde_json::json!({"acquisition_origin":"entry"})]);
                reasons.sort_by_key(|v| v.to_string()); reasons.dedup();
                record["acquisition_provenance"] = serde_json::json!(reasons);
            }
        }
    }
    body_records.sort_by(|a,b| a.get("instance_id").and_then(serde_json::Value::as_str).cmp(&b.get("instance_id").and_then(serde_json::Value::as_str)));
    for call in &mut call_records {
        let Some(caller) = call.get("caller_instance_id").and_then(serde_json::Value::as_str) else { continue; };
        let Some(bb) = call.get("basic_block").and_then(serde_json::Value::as_u64) else { continue; };
        let target = call.get("resolved_instance_id").and_then(serde_json::Value::as_str)
            .or_else(|| call.get("resolved_definition_id").and_then(serde_json::Value::as_str))
            .or_else(|| call.get("operand_definition_id").and_then(serde_json::Value::as_str))
            .unwrap_or("unresolved");
        let activation_kind = call.get("activation_kind").and_then(serde_json::Value::as_str);
        call["call_key"] = serde_json::Value::String(match activation_kind {
            Some("mir_drop") => dep1_drop_key(caller,bb,target),
            Some("higher_order_callback") => dep1_callback_key(
                caller,
                bb,
                call.get("callback_ordinal").and_then(serde_json::Value::as_u64).unwrap_or(0),
                target,
            ),
            _ => dep1_call_key(caller, bb, target),
        });
    }
    let primary_call_keys: BTreeMap<(String,u64),String> = call_records.iter()
        .filter(|call| call.get("activation_kind").and_then(serde_json::Value::as_str) == Some("mir_call"))
        .filter_map(|call| Some(((
            call.get("caller_instance_id")?.as_str()?.to_owned(),
            call.get("basic_block")?.as_u64()?,
        ), call.get("call_key")?.as_str()?.to_owned())))
        .collect();
    for call in &mut call_records {
        if call.get("activation_kind").and_then(serde_json::Value::as_str) != Some("higher_order_callback") { continue; }
        let Some(caller) = call.get("caller_instance_id").and_then(serde_json::Value::as_str) else { continue; };
        let Some(bb) = call.get("basic_block").and_then(serde_json::Value::as_u64) else { continue; };
        let parent = primary_call_keys.get(&(caller.to_owned(),bb)).ok_or_else(|| {
            format!("DEP1-HOC1 callback activation has no primary MIR Call at {caller}:bb{bb}")
        })?;
        call["parent_call_key"] = serde_json::json!(parent);
    }
    for call in call_records.iter().filter(|call|
        call.get("activation_kind").and_then(serde_json::Value::as_str) == Some("higher_order_callback")
    ) {
        eprintln!("A3_DEP1_CALLBACK_V1: {}", serde_json::json!({
            "call_key":call["call_key"],
            "parent_call_key":call["parent_call_key"],
            "caller_instance_id":call["caller_instance_id"],
            "basic_block":call["basic_block"],
            "callback_instance_id":call["resolved_instance_id"],
            "callback_definition_id":call["resolved_definition_id"],
            "callback_semantics":call["callback_semantics"],
            "callback_instance_basis":call["callback_instance_basis"],
            "body_status":call["body_status"],
        }));
    }
    call_records.sort_by(|a,b| {
        (a.get("caller_instance_id").and_then(serde_json::Value::as_str),a.get("basic_block").and_then(serde_json::Value::as_u64),a.get("resolved_instance_id").and_then(serde_json::Value::as_str))
            .cmp(&(b.get("caller_instance_id").and_then(serde_json::Value::as_str),b.get("basic_block").and_then(serde_json::Value::as_u64),b.get("resolved_instance_id").and_then(serde_json::Value::as_str)))
    });
    Ok((body_records, call_records, represented))
}

#[cfg(test)]
mod dep1_body_status_tests {
    use super::{dep1_body_unavailable_reason, dep1_classify_resolved_body_status};

    #[test]
    fn unresolved_scope_is_not_collapsed_to_out_of_scope() {
        assert_eq!(
            dep1_classify_resolved_body_status(false, "unresolved_scope_identity", || panic!("must not query MIR for unresolved scope")),
            "unresolved_scope_identity"
        );
    }

    #[test]
    fn body_availability_statuses_are_explicit() {
        assert_eq!(dep1_classify_resolved_body_status(false, "proc_macro", || panic!("must not query MIR out of scope")), "out_of_scope");
        assert_eq!(dep1_classify_resolved_body_status(true, "runtime_dependency_eligible", || false), "body_unavailable");
        assert_eq!(dep1_classify_resolved_body_status(true, "runtime_dependency_eligible", || true), "represented_body");
    }

    #[test]
    fn body_unavailable_reason_separates_foreign_from_missing_rust_mir() {
        assert_eq!(dep1_body_unavailable_reason(true), "intentionally_bodyless_foreign");
        assert_eq!(dep1_body_unavailable_reason(false), "rust_mir_unavailable");
        assert!(dep1_body_unavailable_reason(false) == "rust_mir_unavailable");
        assert!(dep1_body_unavailable_reason(true) != "rust_mir_unavailable");
    }
}






#[derive(Debug, Clone, Default)]
struct ConcreteCallDispatch {
    // Historical field name retained: under the A3 profile this set also
    // contains external DefPaths whose MIR is available and imported into the
    // represented function domain.
    local_callees: BTreeSet<String>,
    observed: bool,
    has_external: bool,
    unresolved: bool,
}

#[derive(Debug, Clone, Default)]
struct ReachableInstanceDispatch {
    calls: BTreeMap<(String, usize), ConcreteCallDispatch>,
    /// External dependency bodies admitted only when rustc proves MIR is
    /// available in crate metadata. Keyed by canonical DefPath for stable
    /// serialization/lookup; DefId is used only inside this rustc session.
    external_mir_bodies: BTreeMap<String, DefId>,
    /// Concrete requests retained before the legacy path-keyed import loses args.
    native_external_requests: Vec<serde_json::Value>,
}

/// Resolve reachable generic/trait calls in a monomorphic rustc context.
///
/// This deliberately mirrors codegen's Instance discipline: start from one
/// concrete entry, instantiate MIR generic arguments in each caller Instance,
/// and ask rustc to resolve the precise function Instance.  Results are keyed
/// by the *generic MIR body + bb*, so two concrete instantiations of the same
/// body contribute a deterministic union rather than overwriting each other.
fn resolve_reachable_instance_dispatch<'tcx>(
    tcx: TyCtxt<'tcx>,
    requested_entry: &str,
    include_external_mir: bool,
) -> Result<ReachableInstanceDispatch, String> {
    let normalized = requested_entry
        .strip_prefix("rust::")
        .unwrap_or(requested_entry)
        .trim_end_matches("::bb0");

    let body_owners: Vec<_> = tcx
        .hir()
        .body_owners()
        .filter(|local| matches!(tcx.def_kind(*local), DefKind::Fn | DefKind::AssocFn | DefKind::Closure))
        .collect();
    let local_body_paths: BTreeSet<String> = body_owners
        .iter()
        .map(|local| tcx.def_path_str(local.to_def_id()))
        .collect();

    let mut candidates: Vec<_> = body_owners
        .iter()
        .copied()
        .filter(|local| {
            let path = tcx.def_path_str(local.to_def_id());
            path == normalized || path.ends_with(&format!("::{normalized}"))
        })
        .collect();
    candidates.sort_by_key(|local| tcx.def_path_str(local.to_def_id()));
    candidates.dedup();

    if candidates.len() != 1 {
        eprintln!(
            "v6L Instance dispatch: entry '{}' resolved to {} local MIR bodies; concrete dispatch propagation disabled (CQPL remains fail-closed on unresolved local calls)",
            requested_entry,
            candidates.len()
        );
        return Ok(ReachableInstanceDispatch::default());
    }

    let entry_def = candidates[0].to_def_id();
    // A generic CLI entry denotes the generic MIR body itself, as it did before
    // v6L.  Do not invent a type argument and do not call Instance::mono on a
    // definition that still requires monomorphization.  Instead, analyze that
    // MIR body parametrically and retain the v6K canonical direct-call resolver.
    // Concrete Instance enrichment is simply unavailable for this root.
    //
    // Soundness boundary: a local trait-item call reached from the parametric
    // body cannot be assigned an arbitrary implementation.  Such callsites are
    // marked unresolved below, so schema-v2 export still fails closed locally
    // when concrete dispatch is genuinely required.
    if tcx.generics_of(entry_def).requires_monomorphization(tcx) {
        eprintln!(
            "v6L Instance dispatch: selected entry '{}' ({}) is generic; analyzing generic MIR parametrically without choosing concrete type/const arguments",
            requested_entry,
            tcx.def_path_str(entry_def)
        );
        return Ok(ReachableInstanceDispatch {
            calls: resolve_parametric_generic_entry_dispatch(
                tcx,
                entry_def,
                &local_body_paths,
            ),
            external_mir_bodies: BTreeMap::new(),
            native_external_requests: Vec::new(),
        });
    }
    let entry = ty::Instance::mono(tcx, entry_def);
    // Every caller carried by this worklist is a concrete rustc Instance.
    // Resolution therefore belongs to rustc's fully-monomorphized, post-typeck
    // environment rather than a bare ParamEnv.  This is the same environment
    // used by rustc's public/stable-MIR bridge when resolving a concrete
    // Instance and is required by the pinned 3fee0f12e rustc-private API.
    let typing_env = ty::TypingEnv::fully_monomorphized();
    let mut worklist = std::collections::VecDeque::from([entry]);
    // Preserve full rustc Instance identity (including instance kind and args).
    // A debug-string key is not a semantic identity and could conflate distinct
    // concrete codegen instances.  The reachable set is expected to be small,
    // so a Vec membership check is deliberately preferred over inventing a
    // hash/ordering surrogate for rustc's unstable internal type.
    let mut seen: Vec<ty::Instance<'tcx>> = Vec::new();
    let mut out: BTreeMap<(String, usize), ConcreteCallDispatch> = BTreeMap::new();
    let mut external_mir_bodies: BTreeMap<String, DefId> = BTreeMap::new();
    let mut native_external_requests = Vec::new();

    while let Some(caller) = worklist.pop_front() {
        if seen.contains(&caller) {
            continue;
        }
        seen.push(caller);
        let caller_def = caller.def_id();
        let caller_path = tcx.def_path_str(caller_def);
        if caller_def.is_local() {
            if !local_body_paths.contains(&caller_path) {
                continue;
            }
        } else if !include_external_mir
            || !tcx.is_mir_available(caller_def)
            || !a3_external_mir_import_allowed(tcx, caller_def)
        {
            continue;
        }
        let body = tcx.optimized_mir(caller_def);
        for (bb, data) in body.basic_blocks.iter_enumerated() {
            let Some(term) = data.terminator.as_ref() else { continue; };
            let TerminatorKind::Call { func, .. } = &term.kind else { continue; };
            let func_ty = func.ty(&body.local_decls, tcx);
            let (def_id, args) = match func_ty.kind() {
                TyKind::FnDef(def_id, args) => (*def_id, *args),
                _ => continue,
            };

            let dispatch = out.entry((caller_path.clone(), bb.index())).or_default();
            dispatch.observed = true;
            let concrete_args = match caller.try_instantiate_mir_and_normalize_erasing_regions(
                tcx,
                typing_env,
                ty::EarlyBinder::bind(args),
            ) {
                Ok(args) => args,
                Err(_) => {
                    // Normalization failure means that this concrete callsite is
                    // outside the proven Instance-dispatch fragment.  Do not
                    // panic or silently fall back to a generic DefId: retain an
                    // explicit unresolved marker so CQPL export fails closed.
                    dispatch.unresolved = true;
                    continue;
                }
            };
            match ty::Instance::try_resolve(tcx, typing_env, def_id, concrete_args) {
                Ok(Some(callee)) => {
                    if callee.def_id().is_local() {
                        let callee_path = tcx.def_path_str(callee.def_id());
                        if local_body_paths.contains(&callee_path) {
                            dispatch.local_callees.insert(callee_path);
                            worklist.push_back(callee);
                        } else {
                            // A local shim/item without a canonical extracted MIR
                            // body cannot be silently summarized as if complete.
                            dispatch.unresolved = true;
                        }
                    } else if include_external_mir
                        && tcx.is_mir_available(callee.def_id())
                        && a3_external_mir_import_allowed(tcx, callee.def_id())
                    {
                        let callee_path = tcx.def_path_str(callee.def_id());
                        dispatch.local_callees.insert(callee_path.clone());
                        external_mir_bodies
                            .entry(callee_path)
                            .or_insert(callee.def_id());
                        native_external_requests.push(serde_json::json!({
                            "request_kind":"mir_call",
                            "caller_instance_id":dep1_stable_instance_id(tcx,caller),
                            "basic_block":bb.index(),
                            "instance_id":dep1_stable_instance_id(tcx,callee),
                            "definition_id":dep1_stable_def_id(tcx,callee.def_id()),
                            "stable_crate_id":format!("{:016x}",tcx.stable_crate_id(callee.def_id().krate).as_u64()),
                        }));
                        worklist.push_back(callee);
                    } else {
                        // Sysroot MIR deliberately remains behind CREMA's
                        // existing semantic/library-summary boundary.
                        dispatch.has_external = true;
                    }
                }
                Ok(None) | Err(_) => dispatch.unresolved = true,
            }
        }
    }
    Ok(ReachableInstanceDispatch {
        calls: out,
        external_mir_bodies,
        native_external_requests,
    })
}

/// Traverse a generic entry without inventing monomorphization arguments.
///
/// Direct local functions/closures are left to the canonical DefPath resolver,
/// which analyzes their generic MIR bodies parametrically.  Local *trait-item*
/// calls are different: choosing one implementation would require a concrete
/// receiver/type context, so those callsites are explicitly marked unresolved.
/// External calls remain summaries and existing callback fail-closed handling
/// continues to apply.
fn resolve_parametric_generic_entry_dispatch<'tcx>(
    tcx: TyCtxt<'tcx>,
    entry_def: DefId,
    local_body_paths: &BTreeSet<String>,
) -> BTreeMap<(String, usize), ConcreteCallDispatch> {
    let mut out: BTreeMap<(String, usize), ConcreteCallDispatch> = BTreeMap::new();
    let mut worklist = std::collections::VecDeque::from([entry_def]);
    let mut seen: Vec<DefId> = Vec::new();

    while let Some(caller_def) = worklist.pop_front() {
        if !caller_def.is_local() || seen.contains(&caller_def) {
            continue;
        }
        seen.push(caller_def);
        let caller_path = tcx.def_path_str(caller_def);
        if !local_body_paths.contains(&caller_path) {
            continue;
        }
        let body = tcx.optimized_mir(caller_def);
        for (bb, data) in body.basic_blocks.iter_enumerated() {
            let Some(term) = data.terminator.as_ref() else { continue; };
            let TerminatorKind::Call { func, .. } = &term.kind else { continue; };
            let func_ty = func.ty(&body.local_decls, tcx);
            let (callee_def, _) = match func_ty.kind() {
                TyKind::FnDef(def_id, args) => (*def_id, *args),
                _ => continue,
            };

            if !callee_def.is_local() {
                continue;
            }

            // A trait declaration item is not a concrete implementation.  In a
            // generic entry its dispatch may depend on an unknown type parameter;
            // never connect it to an arbitrary generic trait body.
            if matches!(tcx.def_kind(callee_def), DefKind::AssocFn)
                && matches!(tcx.def_kind(tcx.parent(callee_def)), DefKind::Trait)
            {
                let dispatch = out.entry((caller_path.clone(), bb.index())).or_default();
                dispatch.observed = true;
                dispatch.unresolved = true;
                continue;
            }

            let callee_path = tcx.def_path_str(callee_def);
            if local_body_paths.contains(&callee_path) {
                worklist.push_back(callee_def);
            }
        }
    }

    out
}

fn resolved_local_targets(
    function_called: &str,
    callee_def_path: &Option<String>,
    callback_def_paths: &[String],
    resolved_instance_callees: &[String],
    instance_dispatch_observed: bool,
    functions: &BTreeMap<String, Vec<MirBasicBlock>>,
) -> Vec<(String, bool)> {
    if instance_dispatch_observed {
        let mut targets = resolved_instance_callees.to_vec();
        targets.sort();
        targets.dedup();
        return targets.into_iter().map(|callee| (callee, false)).collect();
    }
    let direct_local = resolve_local_callee(function_called, callee_def_path, functions);
    let direct_closure = if direct_local.is_none() {
        resolve_direct_closure_callee(function_called, callee_def_path, callback_def_paths, functions)
    } else {
        None
    };
    if let Some(callee) = direct_local {
        vec![(callee, false)]
    } else if let Some(callee) = direct_closure {
        vec![(callee, true)]
    } else {
        Vec::new()
    }
}

/// Resolve a local Rust callee from rustc's canonical DefPath.  The textual
/// MIR spelling is retained only as a backwards-compatible fallback for unit
/// fixtures created before v6K; production extraction always supplies
/// `callee_def_path` for constant FnDef operands.
fn resolve_local_callee(
    function_called: &str,
    callee_def_path: &Option<String>,
    functions: &BTreeMap<String, Vec<MirBasicBlock>>,
) -> Option<String> {
    if let Some(path) = callee_def_path {
        if functions.contains_key(path) {
            return Some(path.clone());
        }
    }
    if functions.contains_key(function_called) {
        return Some(function_called.to_string());
    }
    None
}

/// A closure body is entered directly only for the language-level Fn/FnMut/
/// FnOnce call traits.  Seeing a closure type inside another generic call
/// (Iterator::map/filter/product, callback registration, etc.) is *not* enough
/// to claim that the callback executes at that callsite.
fn is_direct_closure_invoke(callee_def_path: Option<&str>, function_called: &str) -> bool {
    let name = callee_def_path.unwrap_or(function_called);
    name.ends_with("::Fn::call")
        || name.ends_with("::FnMut::call_mut")
        || name.ends_with("::FnOnce::call_once")
        || name.contains(" as std::ops::Fn<") && name.ends_with(">::call")
        || name.contains(" as std::ops::FnMut<") && name.ends_with(">::call_mut")
        || name.contains(" as std::ops::FnOnce<") && name.ends_with(">::call_once")
}

fn resolve_direct_closure_callee(
    function_called: &str,
    callee_def_path: &Option<String>,
    callback_def_paths: &[String],
    functions: &BTreeMap<String, Vec<MirBasicBlock>>,
) -> Option<String> {
    if !is_direct_closure_invoke(callee_def_path.as_deref(), function_called) {
        return None;
    }
    let mut candidates: Vec<String> = callback_def_paths
        .iter()
        .filter(|path| functions.contains_key(*path))
        .cloned()
        .collect();
    candidates.sort();
    candidates.dedup();
    if candidates.len() == 1 { candidates.pop() } else { None }
}


/// Consume only producer-certified higher-order evidence. DefPath strings in
/// the evidence are audit provenance and are not reinterpreted here.
fn producer_certified_higher_order_semantics(
    evidence: Option<&RustHigherOrderCallEvidence>,
) -> Option<HigherOrderCallSemantics> {
    match evidence.map(|e| &e.kind) {
        Some(
            RustHigherOrderCallEvidenceKind::OptionMap
            | RustHigherOrderCallEvidenceKind::OptionMapOr
            | RustHigherOrderCallEvidenceKind::OptionMapOrElse
            | RustHigherOrderCallEvidenceKind::OptionAndThen
            | RustHigherOrderCallEvidenceKind::OptionFilter
            | RustHigherOrderCallEvidenceKind::OptionInspect
            | RustHigherOrderCallEvidenceKind::OptionOrElse
            | RustHigherOrderCallEvidenceKind::OptionUnwrapOrElse
            | RustHigherOrderCallEvidenceKind::OptionOkOrElse
            | RustHigherOrderCallEvidenceKind::OptionIsSomeAnd
            | RustHigherOrderCallEvidenceKind::OptionIsNoneOr
            | RustHigherOrderCallEvidenceKind::ResultMap
            | RustHigherOrderCallEvidenceKind::ResultMapErr
            | RustHigherOrderCallEvidenceKind::ResultMapOr
            | RustHigherOrderCallEvidenceKind::ResultMapOrElse
            | RustHigherOrderCallEvidenceKind::ResultAndThen
            | RustHigherOrderCallEvidenceKind::ResultOrElse
            | RustHigherOrderCallEvidenceKind::ResultUnwrapOrElse
            | RustHigherOrderCallEvidenceKind::ResultInspect
            | RustHigherOrderCallEvidenceKind::ResultInspectErr
            | RustHigherOrderCallEvidenceKind::ResultIsOkAnd
            | RustHigherOrderCallEvidenceKind::ResultIsErrAnd,
        ) => Some(HigherOrderCallSemantics::ConditionalCallbackOnce),
        None => None,
    }
}

fn higher_order_call_semantics(
    callee_def_path: Option<&str>,
    callback_def_paths: &[String],
    higher_order_evidence: Option<&RustHigherOrderCallEvidence>,
) -> Option<HigherOrderCallSemantics> {
    // v6Q-r1: certified API identity is considered before callback recovery.
    // If rustc proves that this is a supported higher-order Option API but the
    // callback value has lost its unique DefId (e.g. a coerced function pointer),
    // return Unknown so schema-v2 remains fail-closed.  Never silently downgrade
    // a certified higher-order call to an ordinary external summary.
    // Producer-certified evidence is itself the capability proof that this call
    // was classified on the opt-in MIR-semantics-v2 path.  The producer only
    // constructs `higher_order_evidence` while `mir_semantics_v2_enabled()` is
    // true, so re-reading the process environment here is redundant and makes
    // this pure consumer inconsistent under direct unit testing.  Consume the
    // evidence whenever it is present; the legacy path remains unchanged because
    // it serializes/constructs `None`.
    if let Some(semantics) = producer_certified_higher_order_semantics(higher_order_evidence) {
        if callback_def_paths.is_empty() {
            return Some(HigherOrderCallSemantics::Unknown);
        }
        return Some(semantics);
    }

    if callback_def_paths.is_empty() {
        return None;
    }

    let Some(path) = callee_def_path else {
        return Some(HigherOrderCallSemantics::Unknown);
    };

    let lazy = [
        "std::iter::Iterator::map",
        "std::iter::Iterator::filter",
        "core::iter::traits::iterator::Iterator::map",
        "core::iter::traits::iterator::Iterator::filter",
    ];
    if lazy.contains(&path) {
        return Some(HigherOrderCallSemantics::LazyCarrier);
    }

    let repeated = [
        "std::iter::Iterator::for_each",
        "std::iter::Iterator::collect",
        "std::iter::Iterator::product",
        "core::iter::traits::iterator::Iterator::for_each",
        "core::iter::traits::iterator::Iterator::collect",
        "core::iter::traits::iterator::Iterator::product",
    ];
    if repeated.contains(&path) {
        return Some(HigherOrderCallSemantics::RepeatedCallbacks);
    }

    if path == "std::thread::spawn" {
        return Some(HigherOrderCallSemantics::SpawnMayOnce);
    }

    Some(HigherOrderCallSemantics::Unknown)
}

fn local_higher_order_callbacks(
    callback_def_paths: &[String],
    functions: &BTreeMap<String, Vec<MirBasicBlock>>,
) -> Vec<String> {
    let mut out: Vec<String> = callback_def_paths
        .iter()
        .filter(|path| functions.contains_key(*path))
        .cloned()
        .collect();
    out.sort();
    out.dedup();
    out
}

fn higher_order_callback_return_node(
    semantics: HigherOrderCallSemantics,
    call_site: &str,
    caller_return: &str,
) -> String {
    match semantics {
        HigherOrderCallSemantics::RepeatedCallbacks => call_site.to_string(),
        HigherOrderCallSemantics::SpawnMayOnce
        | HigherOrderCallSemantics::ConditionalCallbackOnce => caller_return.to_string(),
        HigherOrderCallSemantics::LazyCarrier | HigherOrderCallSemantics::Unknown => {
            caller_return.to_string()
        }
    }
}

fn return_nodes_for(function: &str, functions: &BTreeMap<String, Vec<MirBasicBlock>>) -> Vec<String> {
    let mut out: Vec<String> = functions
        .get(function)
        .into_iter()
        .flat_map(|blocks| blocks.iter())
        .filter(|block| matches!(block.terminator, Some(MirTerminator::Return { .. })))
        .map(|block| format!("rust::{function}::bb{}", block.block_id))
        .collect();
    out.sort();
    out
}

/// MIR nodes through which an exception leaves `function` and must continue in
/// the caller.  This is deliberately distinct from normal `Return`: unwind can
/// leave through an explicit `UnwindResume`, or directly from a potentially
/// panicking terminator whose rustc unwind action is `Continue`.
fn unwind_exit_nodes_for(
    function: &str,
    functions: &BTreeMap<String, Vec<MirBasicBlock>>,
) -> Vec<String> {
    let mut out: Vec<String> = functions
        .get(function)
        .into_iter()
        .flat_map(|blocks| blocks.iter())
        .filter(|block| {
            match block.terminator.as_ref() {
                Some(MirTerminator::UnwindResume { .. }) => true,
                Some(MirTerminator::Call { unwind_target, .. })
                | Some(MirTerminator::Drop { unwind_target, .. })
                | Some(MirTerminator::Assert { unwind_target, .. }) => {
                    extract_target(unwind_target) == "continue"
                }
                Some(MirTerminator::InlineAsm { unwind_target: Some(unwind_target), .. }) => {
                    extract_target(unwind_target) == "continue"
                }
                _ => false,
            }
        })
        .map(|block| format!("rust::{function}::bb{}", block.block_id))
        .collect();
    out.sort();
    out.dedup();
    out
}

fn dep1_build_icfg_stitching_v1(
    extractor: &MirExtractor,
    rust_functions: &BTreeMap<String, RustFunctionMetadata>,
    rust_calls: &[RustCallMetadata],
    nodes: &[(String, GlobalICFGNode)],
    edges: &[IcfgEdge],
) -> Result<serde_json::Value, String> {
    let represented: BTreeSet<String> = extractor.dep1_body_statuses.iter()
        .filter(|body| body.get("body_status").and_then(serde_json::Value::as_str) == Some("represented_body")
            && body.get("local").and_then(serde_json::Value::as_bool) == Some(false))
        .filter_map(|body| body.get("instance_id").and_then(serde_json::Value::as_str).map(str::to_string))
        .collect();
    let function_for_instance: BTreeMap<String, String> = represented.iter()
        .map(|id| (id.clone(), dep1_instance_function_key(id)))
        .collect();
    let mut body_nodes = Vec::new();
    for (instance_id, function) in &function_for_instance {
        let Some(blocks) = extractor.mir_representation.functions.get(function) else {
            return Err(format!("represented DEP1 Instance has no materialized body graph: {instance_id}"));
        };
        for block in blocks {
            let node_id = dep1_instance_node_id(instance_id, block.block_id);
            if !nodes.iter().any(|(id, _)| id == &node_id) {
                return Err(format!("materialized DEP1 body node missing from global ICFG: {node_id}"));
            }
            body_nodes.push(serde_json::json!({
                "body_identity":instance_id,
                "basic_block":block.block_id,
                "node_identity":[instance_id,block.block_id],
                "node_id":node_id
            }));
        }
    }
    body_nodes.sort_by(|a,b| {
        (a["body_identity"].as_str(),a["basic_block"].as_u64())
            .cmp(&(b["body_identity"].as_str(),b["basic_block"].as_u64()))
    });
    let mut link_map = BTreeMap::<&str, Vec<&serde_json::Value>>::new();
    for link in &extractor.dep1_icfg_callsite_links {
        if let Some(key) = link.get("call_key").and_then(serde_json::Value::as_str) {
            link_map.entry(key).or_default().push(link);
        }
    }
    let mut call_entry = Vec::new();
    let mut normal_returns = Vec::new();
    let mut unwind_relations = Vec::new();
    for call in &extractor.dep1_exact_call_bindings {
        if call.get("body_status").and_then(serde_json::Value::as_str) != Some("represented_body") { continue; }
        let Some(callee_id) = call.get("resolved_instance_id").and_then(serde_json::Value::as_str) else { continue; };
        let Some(callee_function) = function_for_instance.get(callee_id) else { continue; };
        let Some(call_key) = call.get("call_key").and_then(serde_json::Value::as_str) else {
            return Err("represented dependency call has no COV1 call_key".into());
        };
        let links = link_map.get(call_key).cloned().unwrap_or_default();
        let [link] = links.as_slice() else {
            return Err(format!("represented dependency call must have one callsite link: {call_key}"));
        };
        let call_node = link.get("icfg_node").and_then(serde_json::Value::as_str)
            .ok_or_else(|| format!("callsite link has no node for {call_key}"))?;
        let call_block = nodes.iter().find_map(|(id,node)| (id == call_node).then_some(node))
            .ok_or_else(|| format!("callsite node is absent for {call_key}: {call_node}"))?;
        let GlobalICFGNode::Mir(call_block) = call_block else {
            return Err(format!("callsite is not a MIR block for {call_key}"));
        };
        let drop_return;
        let (return_target,unwind_target) = match call_block.terminator.as_ref() {
            Some(MirTerminator::Call { return_target,unwind_target,.. }) if call["activation_kind"] != "mir_drop" => (return_target,unwind_target),
            Some(MirTerminator::Drop { return_target,unwind_target,.. }) if call["activation_kind"] == "mir_drop" => {
                drop_return=Some(return_target.clone()); (&drop_return,unwind_target)
            },
            _ => return Err(format!("activation kind/terminator mismatch for {call_key}")),
        };
        let call_relations: Vec<_> = rust_calls.iter().filter(|relation|
            relation.call_node == call_node && relation.callee_function == *callee_function
        ).collect();
        let diverging_call = return_target.is_none();
        let (dummy_call_node, dummy_ret_node) = if diverging_call {
            if !call_relations.is_empty() {
                return Err(format!("diverging represented call must not have a normal RustCallMetadata return relation: {call_key}"));
            }
            let entry_edges: Vec<_> = edges.iter().filter(|edge|
                edge.source.starts_with("dummyCall::")
                    && edge.destination == rust_functions.get(callee_function).map(|f| f.entry_node.clone()).unwrap_or_default()
                    && edge.label.as_deref() == Some("dummyCall -> Rust Entry")
                    && edges.iter().any(|incoming|
                        incoming.destination == edge.source
                            && incoming.source == call_node
                            && incoming.label.as_deref() == Some("Rust Call -> dummyCall"))
            ).collect();
            let [entry_edge] = entry_edges.as_slice() else {
                return Err(format!("diverging represented call must have one callsite-specific entry edge: {call_key}"));
            };
            let returns = rust_functions.get(callee_function)
                .map(|function| function.return_nodes.len()).unwrap_or(0);
            if returns != 0 {
                return Err(format!("call has no MIR normal target but represented callee has normal Return exits: {call_key}"));
            }
            (entry_edge.source.clone(), None)
        } else {
            let [relation] = call_relations.as_slice() else {
                return Err(format!("represented call must have one RustCallMetadata relation: {call_key}; call_node={call_node}; expected_callee={callee_function}; candidates={:?}",
                    rust_calls.iter().filter(|r| r.call_node == call_node).map(|r| (&r.callee_function,&r.dummy_call_node)).collect::<Vec<_>>()));
            };
            (relation.dummy_call_node.clone(), Some(relation.dummy_ret_node.clone()))
        };
        let function = rust_functions.get(callee_function)
            .ok_or_else(|| format!("callee function metadata missing for {call_key}"))?;
        let entry_edges = edges.iter().filter(|e|
            e.source == dummy_call_node && e.destination == function.entry_node
                && e.label.as_deref() == Some("dummyCall -> Rust Entry")
        ).count();
        if entry_edges != 1 {
            return Err(format!("expected exactly one call-to-entry edge for {call_key}, found {entry_edges}"));
        }
        if edges.iter().any(|e| e.source == call_node && return_target.as_ref().is_some_and(|rt|
            e.destination == format!("{}::{}", call_node.rsplit_once("::bb").map(|x| x.0).unwrap_or(""), rt)
                && !e.label.as_deref().unwrap_or("").contains("summary")
        )) {
            return Err(format!("ordinary call-to-return bypass remains for represented call {call_key}"));
        }
        call_entry.push(serde_json::json!({
            "call_key":call_key,
            "call_return_pair_id":call_key,
            "callsite_node":call_node,
            "dummy_call_node":dummy_call_node,
            "callee_instance_id":callee_id,
            "callee_body_function":callee_function,
            "callee_entry_node":function.entry_node,
            "diverging":diverging_call,
            "edge_count":1
        }));

        if let Some(target) = return_target {
            let dummy_ret_node = dummy_ret_node.as_ref().expect("normal call has dummyRet");
            let caller_scope = call_node.rsplit_once("::bb").map(|x| x.0)
                .ok_or_else(|| format!("invalid MIR call node id {call_node}"))?;
            let continuation = format!("{caller_scope}::{target}");
            for ret in &function.return_nodes {
                let exit_edge = edges.iter().filter(|e| e.source == *ret
                    && e.destination == *dummy_ret_node
                    && e.label.as_deref() == Some("Rust Return -> dummyRet")).count();
                let continuation_edge = edges.iter().filter(|e| e.source == *dummy_ret_node
                    && e.destination == continuation
                    && e.label.as_deref() == Some("dummyRet -> Rust Continuation")).count();
                if exit_edge != 1 || continuation_edge != 1 {
                    return Err(format!("normal return is not paired to exact continuation for {call_key}: {ret} -> {} (exit={exit_edge}, continuation={continuation_edge})", continuation));
                }
                normal_returns.push(serde_json::json!({
                    "call_key":call_key,"call_return_pair_id":call_key,
                    "return_exit_node":ret,"dummy_ret_node":dummy_ret_node,
                    "continuation_node":continuation,"return_target_from_mir":target
                }));
            }
        }
        let effective_unwind = extract_target(unwind_target);
        if effective_unwind == "continue" {
            // Rustc `Continue` is an unwind exit from the caller body, not a
            // normal continuation node. Record the callsite-paired propagation
            // without manufacturing a cleanup edge.
            for exit in unwind_exit_nodes_for(callee_function, &extractor.mir_representation.functions) {
                unwind_relations.push(serde_json::json!({
                    "call_key":call_key,"call_return_pair_id":call_key,
                    "unwind_exit_node":exit,"caller_unwind_exit_node":call_node,
                    "unwind_target_from_mir":unwind_target,
                    "unwind_relation_kind":"propagates_out_of_caller"
                }));
            }
        } else if effective_unwind != "unreachable" {
            let caller_scope = call_node.rsplit_once("::bb").map(|x| x.0)
                .ok_or_else(|| format!("invalid MIR call node id {call_node}"))?;
            let continuation = format!("{caller_scope}::{effective_unwind}");
            for exit in unwind_exit_nodes_for(callee_function, &extractor.mir_representation.functions) {
                let edge_count = edges.iter().filter(|e| e.source == exit && e.destination == continuation
                    && e.label.as_deref() == Some("DEP1 unwind exit -> matched caller cleanup")).count();
                if edge_count != 1 {
                    return Err(format!("unwind exit is not paired to exact cleanup for {call_key}: {exit} -> {continuation} (found {edge_count})"));
                }
                unwind_relations.push(serde_json::json!({
                    "call_key":call_key,"call_return_pair_id":call_key,
                    "unwind_exit_node":exit,"cleanup_continuation_node":continuation,
                    "unwind_target_from_mir":unwind_target,
                    "unwind_relation_kind":"cleanup"
                }));
            }
        }
    }
    call_entry.sort_by(|a,b| a["call_key"].as_str().cmp(&b["call_key"].as_str()));
    normal_returns.sort_by(|a,b| (a["call_key"].as_str(),a["return_exit_node"].as_str()).cmp(&(b["call_key"].as_str(),b["return_exit_node"].as_str())));
    unwind_relations.sort_by(|a,b| (a["call_key"].as_str(),a["unwind_exit_node"].as_str()).cmp(&(b["call_key"].as_str(),b["unwind_exit_node"].as_str())));
    Ok(serde_json::json!({
        "schema":"dep1_icfg_stitching_v1",
        "node_identity":"(concrete_instance_id,basic_block_index)",
        "call_return_pair_identity":"COV1 call_key",
        "path_semantics":"balanced_call_return_pairs_required",
        "body_nodes":body_nodes,
        "call_entry_relations":call_entry,
        "normal_return_relations":normal_returns,
        "unwind_relations":unwind_relations
    }))
}

/// Materialize rustc unwind-terminate destinations as explicit maximal states.
/// A dangling edge is not a transition relation over the serialized node domain;
/// dropping it at CQPL export time would also erase a concrete maximal path.
fn materialize_terminal_nodes(
    nodes: &mut Vec<(String, GlobalICFGNode)>,
    edges: &[IcfgEdge],
) {
    let existing: BTreeSet<String> = nodes.iter().map(|(id, _)| id.clone()).collect();
    let terminals: BTreeSet<String> = edges
        .iter()
        .filter(|edge| edge.destination.ends_with("::terminate") || edge.destination.ends_with("::unresolved_tail_call"))
        .map(|edge| edge.destination.clone())
        .filter(|id| !existing.contains(id))
        .collect();

    for id in terminals {
        let reason = if id.ends_with("::unresolved_tail_call") {
            "unresolved_tail_call".to_string()
        } else {
            "unwind_terminate".to_string()
        };
        nodes.push((
            id,
            GlobalICFGNode::Terminal(TerminalNode { reason }),
        ));
    }
}

fn validate_closed_edge_domain(
    nodes: &[(String, GlobalICFGNode)],
    edges: &[IcfgEdge],
) -> Result<(), String> {
    let ids: BTreeSet<&str> = nodes.iter().map(|(id, _)| id.as_str()).collect();
    let mut dangling = BTreeSet::new();
    for edge in edges {
        if !ids.contains(edge.source.as_str()) {
            dangling.insert(format!("missing source '{}' for edge '{} -> {}'", edge.source, edge.source, edge.destination));
        }
        if !ids.contains(edge.destination.as_str()) {
            dangling.insert(format!("missing destination '{}' for edge '{} -> {}'", edge.destination, edge.source, edge.destination));
        }
    }
    if dangling.is_empty() {
        Ok(())
    } else {
        Err(format!(
            "v6K canonical ICFG is not closed over its edge relation: {}",
            dangling.into_iter().collect::<Vec<_>>().join("; ")
        ))
    }
}

impl Callbacks for MirExtractor {fn after_analysis<'tcx>(&mut self, _compiler: &rustc_interface::interface::Compiler, queries: &'tcx Queries<'tcx>) -> rustc_driver::Compilation {
    // helpers fn per costruire ID univoci
    fn get_dummy_call_id(rust_func: &str, bb: usize, call_suffix: &str, internal: bool) -> String {
        if internal {
            format!("dummyCall::rust::{}::bb{}::{}_internal", rust_func, bb, call_suffix)
        } else {
            format!("dummyCall::rust::{}::bb{}::{}", rust_func, bb, call_suffix)
        }
    }
    fn get_dummy_ret_id(rust_func: &str, ret_target: &str, call_suffix: &str, internal: bool) -> String {
        if internal {
            format!("dummyRet::rust::{}::{}::{}_internal", rust_func, ret_target, call_suffix)
        } else {
            format!("dummyRet::rust::{}::{}::{}", rust_func, ret_target, call_suffix)
        }
    }
    // hashmap per memorizzare, per ciascuna  FFI, tutti i call suffix (cioè le chiamate)
    let mut ffi_call_sites: std::collections::HashMap<String, Vec<String>> = std::collections::HashMap::new();
    queries.global_ctxt().unwrap().enter(|tcx| {
        let mut dep1_pending: Option<(Vec<serde_json::Value>, Vec<serde_json::Value>, Vec<Dep1DiscoveredBody<'tcx>>)> = None;
        if let Some(catalog_path) = self.dep1_artifact_catalog_path.as_deref() {
            match dep1_correlate_loaded_crates(tcx, Path::new(catalog_path)) {
                Ok((target, records, package_scope)) => {
                    self.dep1_target_triple = Some(target);
                    self.dep1_crate_correlations = records;
                    self.dep1_package_scope = package_scope;
                    let inventory_path = Path::new(catalog_path).with_file_name("phase-b-loaded-crate-inventory.json");
                    let inventory = serde_json::json!({
                        "schema":"dep1_p1_phase_b_loaded_crate_inventory_v1",
                        "correlations":self.dep1_crate_correlations,
                        "package_scope":self.dep1_package_scope,
                    });
                    std::fs::write(&inventory_path, serde_json::to_vec_pretty(&inventory).unwrap())
                        .unwrap_or_else(|e| panic!("failed to write DEP1 rustc crate inventory {}: {e}", inventory_path.display()));
                    if self.dep1_crate_correlations.iter().any(|r| r.get("scope_reason").and_then(serde_json::Value::as_str) == Some("unresolved_scope_identity")) {
                        panic!("DEP1 unresolved_scope_identity: ordinary non-sysroot loaded crate lacks a unique exact Cargo artifact correlation; see {}", inventory_path.display());
                    }
                }
                Err(err) => panic!("DEP1 Cargo/rustc correlation failed closed: {err}"),
            }
        }
        if self.dep1_artifact_catalog_path.is_some() {
            match dep1_discover_bodies(tcx, &self.instance_entry_hint, &self.dep1_crate_correlations) {
                Ok((bodies, calls, represented)) => {
                    dep1_pending = Some((bodies, calls, represented));
                }
                Err(err) => panic!("DEP1 semantic body discovery failed closed: {err}"),
            }
        }
        // v6O-r1a: in Cargo-wrapper mode, discover foreign declarations from
        // the exact selected rustc invocation.  This replaces the historical
        // standalone ffi_extraction pre-pass for the opt-in v6O path.  The
        // legacy path remains unchanged because continue_after_analysis=false.
        //
        // Scientific boundary: this records declarations present in the
        // selected crate HIR only. It does not synthesize summaries for
        // external libraries or dependency crates and therefore cannot create
        // allocator/deallocator facts that are absent from the selected crate.
        if self.continue_after_analysis {
            let hir = tcx.hir();
            let mut ffi_names = BTreeSet::new();
            for item_id in hir.items() {
                let item = hir.item(item_id);
                if let ItemKind::ForeignMod { items, .. } = &item.kind {
                    for foreign_item_ref in *items {
                        let foreign_item = hir.foreign_item(foreign_item_ref.id);
                        if matches!(&foreign_item.kind, ForeignItemKind::Fn(..)) {
                            ffi_names.insert(foreign_item.ident.to_string());
                        }
                    }
                }
            }
            let payload = serde_json::json!({
                "ffi_functions": ffi_names.iter().cloned().collect::<Vec<_>>()
            });
            let serialized = serde_json::to_string_pretty(&payload)
                .expect("Failed to serialize v6O Cargo-selected FFI declarations");
            std::fs::write(&self.ffi_functions_path, serialized)
                .unwrap_or_else(|e| panic!(
                    "Failed to write v6O Cargo-selected FFI declarations {}: {e}",
                    self.ffi_functions_path
                ));
            println!(
                "V6O_CARGO_FFI_DECLARATIONS: PASS functions={} names={}",
                ffi_names.len(),
                ffi_names.iter().cloned().collect::<Vec<_>>().join(",")
            );
        }

        // --- 1. build concrete rustc Instance dispatch from the selected entry ---
        let reachable_dispatch = match resolve_reachable_instance_dispatch(
            tcx,
            &self.instance_entry_hint,
            panic_unwind_lifecycle_v1_enabled(),
        ) {
            Ok(dispatch) => dispatch,
            Err(boundary) => {
                self.instance_dispatch_boundary = Some(boundary);
                ReachableInstanceDispatch::default()
            }
        };
        let concrete_dispatch = &reachable_dispatch.calls;

        // --- 2. costruisco la MIR per ogni funzione ---
        // A3.6 seeds external user-destructor materialization from Drop
        // terminators found in local bodies, then closes the same set while
        // importing dependency MIR below.
        let mut a3_external_drop_bodies: BTreeMap<String, DefId> = BTreeMap::new();
        for def_id in tcx.hir().body_owners() {
            let _function_name = tcx.def_path_str(def_id.to_def_id());

            ///// QUESTO CI STO ANCORA LAVORANDO, E' IL CASO DELLA SPAZZATURA NELLA MIR...
            if !def_id.to_def_id().is_local() {
                continue;
            }
            let function_name = tcx.def_path_str(def_id);
            // filter
            if function_name.contains("::RE") {
                            println!("Skipping compiler-generated function: {}", function_name);
                                continue;
                            }
                          

             // 1) skip mir opitimized for constants
            match tcx.def_kind(def_id) {
                DefKind::Fn | DefKind::AssocFn | DefKind::Closure => { 
                     // ok, process
                     }
                _ => continue,
            }
         
            //println!("Processing function: {}", function_name);
            let body = tcx.optimized_mir(def_id.to_def_id());
            let mut function_blocks = Vec::new();
            for (bb, data) in body.basic_blocks.iter_enumerated() {
                if panic_unwind_lifecycle_v1_enabled() {
                    if let Some((drop_path, drop_def)) = a3_user_destructor_for_drop(
                        tcx,
                        &data.terminator,
                        &body.local_decls,
                    ) {
                        self.drop_destructors
                            .insert((function_name.clone(), bb.index()), drop_path.clone());

                        let body_required = drop_def.is_local()
                            || a3_external_mir_import_allowed(tcx, drop_def);
                        if body_required {
                            self.drop_destructor_requires_body
                                .insert((function_name.clone(), bb.index()));
                        }
                        if !drop_def.is_local()
                            && tcx.is_mir_available(drop_def)
                            && a3_external_mir_import_allowed(tcx, drop_def)
                        {
                            a3_external_drop_bodies
                                .entry(drop_path)
                                .or_insert(drop_def);
                        }
                    }
                }

                // Recover the local object that stores each closure environment
                // from the destination place type, not from debug/source text.
                // This binding survives lazy iterator adaptor construction in
                // the MAY abstraction and lets a later consumer enter the
                // callback with its captured environment.
                for stmt in &data.statements {
                    if let StatementKind::Assign(assign) = &stmt.kind {
                        let (place, _) = &**assign;
                        if !place.projection.is_empty() {
                            continue;
                        }
                        let place_ty = body.local_decls[place.local].ty;
                        if let TyKind::Closure(def_id, _) = place_ty.kind() {
                            let (desc, is_mut) = self.describe_place(place, &body.local_decls);
                            self.closure_bindings.entry(tcx.def_path_str(*def_id)).or_insert(
                                MirCallArgument { arg: desc, is_mutable: Some(is_mut) }
                            );
                        }
                    }
                }
                let mut terminator = self.convert_terminator_with_owner(
                    &data.terminator, &data.statements, &body.local_decls, tcx, def_id.to_def_id(),
                    None, &function_name, bb.index());
                if let Some(MirTerminator::Call {
                    resolved_instance_callees,
                    instance_dispatch_observed,
                    instance_dispatch_external,
                    instance_dispatch_unresolved,
                    ..
                }) = terminator.as_mut() {
                    if let Some(dispatch) = concrete_dispatch.get(&(function_name.clone(), bb.index())) {
                        *resolved_instance_callees = dispatch.local_callees.iter().cloned().collect();
                        *instance_dispatch_observed = dispatch.observed;
                        *instance_dispatch_external = dispatch.has_external;
                        *instance_dispatch_unresolved = dispatch.unresolved;
                    }
                }
                let mir_basic_block = MirBasicBlock {
                    block_id: bb.index(),
                    statements: data.statements.iter().map(|stmt| self.convert_statement(stmt, &body.local_decls, tcx)).collect(),
                    terminator,
                };
                function_blocks.push(mir_basic_block);
            }
            self.rust_function_arg_counts
                .insert(function_name.clone(), body.arg_count);
            self.mir_representation.functions.insert(function_name, function_blocks);
        }
        let mut a3_dep1_reuse = None;
        if let Some((bodies, mut calls, represented)) = dep1_pending.take() {
            if panic_unwind_lifecycle_v1_enabled() {
                a3_dep1_reuse = Some(a3_dep1_body_reuse_requests(
                    tcx, &represented, &bodies, &calls, &reachable_dispatch.native_external_requests,
                ).unwrap_or_else(|err| panic!("{err}")));
            }
            dep1_materialize_dependency_bodies(self, tcx, represented, &bodies, &mut calls);
            self.dep1_body_statuses = bodies;
            self.dep1_exact_call_bindings = calls;
        }
        // --- A3: import reachable external dependency MIR when rustc metadata
        // explicitly reports it as available.  This is opt-in so the frozen
        // corpus boundary remains unchanged. Generic dependency functions are
        // the primary target: rustc must encode their MIR for downstream
        // monomorphization.
        if panic_unwind_lifecycle_v1_enabled() {
            // A3.4 keeps body materialization closed over callback bodies that
            // are explicitly referenced by producer-certified higher-order
            // calls inside an imported dependency body.  This fixes the case
            // where `aligned_box::allocate` contains an inline `map_err` closure:
            // rustc exposes the closure DefId in the callback operand type, but
            // it is not a direct call target and therefore is absent from the
            // ordinary Instance-dispatch worklist.
            //
            // Importing the body does NOT assert invocation.  Invocation remains
            // governed by the certified higher-order summary below.
            let mut initial_external_mir: BTreeMap<String, DefId> = reachable_dispatch
                .external_mir_bodies
                .iter()
                .map(|(path, def_id)| (path.clone(), *def_id))
                .collect();
            initial_external_mir.extend(a3_external_drop_bodies.iter().map(
                |(path, def_id)| (path.clone(), *def_id),
            ));

            let mut external_mir_worklist: std::collections::VecDeque<(String, DefId)> =
                initial_external_mir
                    .iter()
                    .map(|(path, def_id)| (path.clone(), *def_id))
                    .collect();
            let mut external_mir_scheduled: BTreeSet<String> = initial_external_mir
                .keys()
                .cloned()
                .collect();

            while let Some((function_name, def_id)) = external_mir_worklist.pop_front() {
                if self.mir_representation.functions.contains_key(&function_name) {
                    continue;
                }
                if !tcx.is_mir_available(def_id)
                    || !a3_external_mir_import_allowed(tcx, def_id)
                {
                    continue;
                }
                match tcx.def_kind(def_id) {
                    DefKind::Fn | DefKind::AssocFn | DefKind::Closure => {}
                    _ => continue,
                }

                let body = tcx.optimized_mir(def_id);

                // Discover callback and custom-destructor bodies before building
                // the ICFG. The queue is deterministic by DefPath and
                // deduplicated by the scheduled set. Missing metadata remains
                // fail-closed later: we never manufacture a body.
                for data in body.basic_blocks.iter() {
                    let mut discovered_callbacks = a3_certified_external_callback_bodies(
                        tcx,
                        &data.terminator,
                        &body.local_decls,
                    );
                    discovered_callbacks.extend(a3_opt_in_iterator_callback_bodies(
                        tcx,
                        &data.terminator,
                        &body.local_decls,
                    ));
                    for (callback_path, callback_def) in discovered_callbacks {
                        if let Err(reason) = a3_legacy_callback_body_acquisition_allowed(
                            a3_dep1_reuse.is_some(),
                        ) {
                            // Do not turn DefId-only legacy evidence into a
                            // concrete Instance choice.  Omitting the optional
                            // callback body preserves fail-closed higher-order
                            // semantics and lets the rest of the crate export.
                            eprintln!(
                                "A3_EXTERNAL_CALLBACK_MIR_SKIPPED_FAIL_CLOSED: caller={} callback={} definition_id={} reason={}",
                                function_name,
                                callback_path,
                                dep1_stable_def_id(tcx, callback_def),
                                reason,
                            );
                            continue;
                        }
                        if external_mir_scheduled.insert(callback_path.clone()) {
                            eprintln!(
                                "A3_EXTERNAL_CALLBACK_MIR_DISCOVERED: caller={} callback={}",
                                function_name, callback_path
                            );
                            external_mir_worklist
                                .push_back((callback_path, callback_def));
                        }
                    }
                    if let Some((drop_path, drop_def)) = a3_user_destructor_for_drop(
                        tcx,
                        &data.terminator,
                        &body.local_decls,
                    ) {
                        if !drop_def.is_local()
                            && tcx.is_mir_available(drop_def)
                            && a3_external_mir_import_allowed(tcx, drop_def)
                            && external_mir_scheduled.insert(drop_path.clone())
                        {
                            eprintln!(
                                "A3_EXTERNAL_DROP_MIR_DISCOVERED: caller={} destructor={}",
                                function_name, drop_path
                            );
                            external_mir_worklist.push_back((drop_path, drop_def));
                        }
                    }
                }

                if let Some(reuse) = &a3_dep1_reuse {
                    let definition = dep1_stable_def_id(tcx, def_id);
                    if let Some(requests) = reuse.get(&definition) {
                        // Exact native requests were validated above. Do not
                        // rematerialize the legacy path-keyed program body or
                        // write historical Drop shortcuts into DEP1 control.
                        eprintln!("A3_DEP1_BODY_REUSED_V1: {}",serde_json::json!({
                            "definition_id":definition,"requests":requests,
                            "program_body_materialized":false,
                            "has_authoritative_body":requests.iter().any(|r| r["classification"] == "EXACT_DEP1_BODY_OVERLAP"),
                        }));
                        continue;
                    }
                    // An A3-only eligible executable request is not hidden.
                    // Acquisition/coherence must be repaired in its own gate.
                    panic!("P2_R10_RESIDUAL_DEP1_ACQUISITION_GAP: A3 requested in-scope body without certified concrete DEP1 overlap {definition}");
                }

                let mut function_blocks = Vec::new();
                for (bb, data) in body.basic_blocks.iter_enumerated() {
                    if let Some((drop_path, drop_def)) = a3_user_destructor_for_drop(
                        tcx,
                        &data.terminator,
                        &body.local_decls,
                    ) {
                        self.drop_destructors
                            .insert((function_name.clone(), bb.index()), drop_path);
                        if drop_def.is_local()
                            || a3_external_mir_import_allowed(tcx, drop_def)
                        {
                            self.drop_destructor_requires_body
                                .insert((function_name.clone(), bb.index()));
                        }
                    }
                    for stmt in &data.statements {
                        if let StatementKind::Assign(assign) = &stmt.kind {
                            let (place, _) = &**assign;
                            if place.projection.is_empty() {
                                let place_ty = body.local_decls[place.local].ty;
                                if let TyKind::Closure(closure_def, _) = place_ty.kind() {
                                    let (desc, is_mut) = self.describe_place(place, &body.local_decls);
                                    self.closure_bindings
                                        .entry(tcx.def_path_str(*closure_def))
                                        .or_insert(MirCallArgument { arg: desc, is_mutable: Some(is_mut) });
                                }
                            }
                        }
                    }

                    let mut terminator = self.convert_terminator_with_owner(
                        &data.terminator, &data.statements, &body.local_decls, tcx, def_id,
                        None, &function_name, bb.index());
                    if let Some(MirTerminator::Call {
                        resolved_instance_callees,
                        instance_dispatch_observed,
                        instance_dispatch_external,
                        instance_dispatch_unresolved,
                        ..
                    }) = terminator.as_mut() {
                        if let Some(dispatch) = concrete_dispatch.get(&(function_name.clone(), bb.index())) {
                            *resolved_instance_callees = dispatch.local_callees.iter().cloned().collect();
                            *instance_dispatch_observed = dispatch.observed;
                            *instance_dispatch_external = dispatch.has_external;
                            *instance_dispatch_unresolved = dispatch.unresolved;
                        }
                    }
                    function_blocks.push(MirBasicBlock {
                        block_id: bb.index(),
                        statements: data.statements.iter()
                            .map(|stmt| self.convert_statement(stmt, &body.local_decls, tcx))
                            .collect(),
                        terminator,
                    });
                }
                self.rust_function_arg_counts.insert(function_name.clone(), body.arg_count);
                self.mir_representation
                    .functions
                    .insert(function_name.clone(), function_blocks);
                println!("A3_EXTERNAL_MIR_IMPORTED: {}", function_name);
            }
        }

        // --- 2. LOAD LLVM IR (SVF) from this CREMA invocation only ---
        match load_all_llvm_json(&self.llvm_output_dir) {
            Ok(parsed) => self.llvm_representation = Some(parsed),
            Err(e) => eprintln!(
                "Failed to parse LLVM JSON files from {}: {:?}",
                self.llvm_output_dir, e
            ),
        }
        // --- 3. LOAD FFI functions da JSON ---
        let ffi_functions = match load_ffi_functions(&self.ffi_functions_path) {
            Ok(set) => set,
            Err(e) => {
                eprintln!("Failed to load FFI functions: {:?}", e);
                std::collections::HashSet::new()
            }
        };
        // --- 4. filters LLVM functions to reatins only the one marked as ffi ---
        if let Some(ref mut llvm_repr) = self.llvm_representation {
            llvm_repr.functions.retain(|func_name, _| ffi_functions.contains(func_name));
        }
        // --- 5. BUILD ICFG EDGES  ---
        let mut icfg_edges = Vec::new();
        let mut rust_calls: Vec<RustCallMetadata> = Vec::new();
        let mut activation_unwind_metadata = Vec::new();
        let mut rust_unwind_boundary_edges = BTreeSet::new();
        for (rust_func, blocks) in &self.mir_representation.functions {
            for block in blocks {
                if let Some(MirTerminator::Call {
                    function_called,
                    callee_def_path,
                    callee_is_local,
                    callback_def_paths,
                    higher_order_evidence,
                    resolved_instance_callees,
                    instance_dispatch_observed,
                    instance_dispatch_external,
                    instance_dispatch_unresolved,
                    return_target,
                    unwind_target,
                    arguments,
                    return_place,
                    ..
                }) = &block.terminator {
                    // definition of del call suffix as MIR caller node (es. "rust::main::bb2")
                    let call_suffix = format!("rust::{}::bb{}", rust_func, block.block_id);
                    // if function called is FFI, registr call suffix for the function

                    if ffi_functions.contains(function_called) {
                        ffi_call_sites.entry(function_called.clone()).or_default().push(call_suffix.clone());
                        let mir_arg = arguments.first().map(|arg| arg.arg.clone());
                        let rust_call_site = format!("rust::{}::bb{}", rust_func, block.block_id);
                        let rust_return_node = if let Some(rt) = return_target {
                            format!("rust::{}::{}", rust_func, rt)
                        } else {
                            format!("rust::{}::end", rust_func)
                        };
                        if let Some(llvm_repr) = &self.llvm_representation {
                            if let Some(llvm_func) = llvm_repr.functions.get(function_called).cloned() {
                                if !llvm_func.nodes.is_empty() {
                                    let dummy_call_id = get_dummy_call_id(rust_func, block.block_id, &call_suffix, false);
                                    if let Some(entry_node) = llvm_func
                                        .nodes
                                        .iter()
                                        .find(|node| {
                                            node.node_kind_string == "FunEntryBlock"
                                        })
                                        .or_else(|| llvm_func.nodes.first())
                                    {
                                        // set call_suffix to rename the entry node
                                        let llvm_entry = format!("llvm::{}::node{}::{}", function_called, entry_node.node_id, call_suffix);
                                        // MODIFIED: concatate  call_suffix to original var name
                                        let _llvm_var = entry_node.svf_statements.first().and_then(|stmt| {
                                            stmt.rhs_var_id.map(|id| format!("{}@{}", id, call_suffix))
                                        });
                                        icfg_edges.push(IcfgEdge {
                                            source: rust_call_site.clone(),
                                            destination: dummy_call_id.clone(),
                                            label: Some("FFI Call".to_string()),
                                            source_label: None,
                                            destination_label: mir_arg.clone(),
                                        });
                                        icfg_edges.push(IcfgEdge {
                                            source: dummy_call_id.clone(),
                                            destination: llvm_entry.clone(),
                                            label: Some("dummyCall->LLVM Entry".to_string()),
                                            source_label: mir_arg.clone(),
                                            destination_label: None,
                                        });
                                        if let Some(exit_node) = llvm_func.nodes.iter().find(|node| {
                                            node.node_kind_string == "FunExitBlock"
                                                && node.outgoing_edges.is_empty()
                                        }) {
                                            let llvm_exit = format!("llvm::{}::node{}::{}", function_called, exit_node.node_id, call_suffix);
                                            let ret_target = return_target.as_ref().unwrap_or(&"end".to_string()).clone();
                                            let dummy_ret_id = get_dummy_ret_id(rust_func, &ret_target, &call_suffix, false);
                                            icfg_edges.push(IcfgEdge {
                                                source: llvm_exit.clone(),
                                                destination: dummy_ret_id.clone(),
                                                label: Some("LLVM Exit->dummyRet".to_string()),
                                                source_label: Some(exit_node.basic_block_info.clone().unwrap_or_else(|| "llvm_param".to_string())),
                                                destination_label: None,
                                            });
                                            icfg_edges.push(IcfgEdge {
                                                source: dummy_ret_id.clone(),
                                                destination: rust_return_node.clone(),
                                                label: Some("dummyRet->MIR Return".to_string()),
                                                source_label: Some(exit_node.basic_block_info.clone().unwrap_or_else(|| "llvm_param".to_string())),
                                                destination_label: None,
                                            });
                                        }
                                    }
                                } else {
                                    icfg_edges.push(IcfgEdge {
                                        source: rust_call_site.clone(),
                                        destination: rust_return_node.clone(),
                                        label: Some("FFI Call (stdlib)".to_string()),
                                        source_label: Some(format!("Mir bb{}", block.block_id)),
                                        destination_label: None,
                                    });
                                }
                            } else {
                                icfg_edges.push(IcfgEdge {
                                    source: rust_call_site.clone(),
                                    destination: rust_return_node.clone(),
                                    label: Some("FFI Call (stdlib)".to_string()),
                                    source_label: Some(format!("Mir bb{}", block.block_id)),
                                    destination_label: None,
                                });
                            }
                        } else {
                            icfg_edges.push(IcfgEdge {
                                source: rust_call_site.clone(),
                                destination: rust_return_node.clone(),
                                label: Some("FFI Call (no LLVM info)".to_string()),
                                source_label: Some(format!("Mir bb{}", block.block_id)),
                                destination_label: None,
                            });
                        }
                        let effective_unwind = extract_target(unwind_target);
                        if effective_unwind != "unreachable" && effective_unwind != "continue" {
                            let src = format!("rust::{}::bb{}", rust_func, block.block_id);
                            let dst = format!("rust::{}::{}", rust_func, effective_unwind);
                            icfg_edges.push(IcfgEdge {
                                source: src,
                                destination: dst,
                                label: Some("Call unwind".to_string()),
                                source_label: Some(format!("Mir bb{}", block.block_id)),
                                destination_label: None,
                            });
                        }

                        } else {
                            // v6L: if this callsite was reached under concrete rustc
                            // Instances, use the deterministic union of concrete local
                            // targets. Otherwise preserve the v6K direct resolver.
                            let resolved_targets = resolved_local_targets(
                                function_called,
                                callee_def_path,
                                callback_def_paths,
                                resolved_instance_callees,
                                *instance_dispatch_observed,
                                &self.mir_representation.functions,
                            );
                            let multi_target = resolved_targets.len() > 1;
                            let call_site = format!("rust::{}::bb{}", rust_func, block.block_id);
                            let caller_return = return_target
                                .as_ref()
                                .map(|rt| format!("rust::{}::{}", rust_func, rt))
                                .unwrap_or_else(|| format!("rust::{}::end", rust_func));
                            let dep1_diverging_call = return_target.is_none()
                                && dep1_is_stitched_call_node(self, &call_site);

                            for (ordinal, (callee, is_closure_call)) in resolved_targets.iter().enumerate() {
                                let branch = if multi_target { Some(ordinal) } else { None };
                                let base_call = get_dummy_call_id(rust_func, block.block_id, &call_site, true);
                                let base_ret = get_dummy_ret_id(rust_func, &block.block_id.to_string(), &call_site, true);
                                let dummy_call_id = branch.map(|n| format!("{}::instance{}", base_call, n)).unwrap_or(base_call);
                                let dummy_ret_id = branch.map(|n| format!("{}::instance{}", base_ret, n)).unwrap_or(base_ret);

                                if !dep1_diverging_call {
                                    rust_calls.push(RustCallMetadata {
                                        caller_function: rust_func.clone(),
                                        call_node: call_site.clone(),
                                        callee_function: callee.clone(),
                                        dummy_call_node: dummy_call_id.clone(),
                                        dummy_ret_node: dummy_ret_id.clone(),
                                        arguments: arguments.clone(),
                                        return_place: return_place.clone(),
                                        return_node: caller_return.clone(),
                                        is_closure: *is_closure_call,
                                    });
                                    activation_unwind_metadata.push(RustActivationUnwindMetadata::direct(
                                        rust_calls.last().expect("just inserted direct activation"), unwind_target, false));
                                }

                                icfg_edges.push(IcfgEdge {
                                    source: call_site.clone(),
                                    destination: dummy_call_id.clone(),
                                    label: Some("Rust Call -> dummyCall".to_string()),
                                    source_label: Some(format!("Mir bb{}", block.block_id)),
                                    destination_label: None,
                                });
                                icfg_edges.push(IcfgEdge {
                                    source: dummy_call_id.clone(),
                                    destination: format!("rust::{}::bb0", callee),
                                    label: Some("dummyCall -> Rust Entry".to_string()),
                                    source_label: None,
                                    destination_label: None,
                                });
                                if !dep1_diverging_call {
                                    for ret in return_nodes_for(callee, &self.mir_representation.functions) {
                                        icfg_edges.push(IcfgEdge {
                                            source: ret,
                                            destination: dummy_ret_id.clone(),
                                            label: Some("Rust Return -> dummyRet".to_string()),
                                            source_label: None,
                                            destination_label: None,
                                        });
                                    }
                                    icfg_edges.push(IcfgEdge {
                                        source: dummy_ret_id,
                                        destination: caller_return.clone(),
                                        label: Some("dummyRet -> Rust Continuation".to_string()),
                                        source_label: None,
                                        destination_label: None,
                                    });
                                }
                            }

                            // Higher-order standard-library calls are modeled by
                            // API semantics over canonical DefPaths, never by the
                            // target name or pretty-printed MIR. Lazy iterator
                            // adaptors carry callbacks but do not invoke them.
                            // Consuming iterator operations overapproximate zero-or-
                            // more callback invocations with callback-return loops.
                            // thread::spawn exposes both caller continuation and a
                            // callback branch; this is callback reachability, not a
                            // claim of full concurrency/interleaving semantics.
                            let higher_order = if resolved_targets.is_empty() {
                                higher_order_call_semantics(
                                    callee_def_path.as_deref(),
                                    callback_def_paths,
                                    higher_order_evidence.as_ref(),
                                )
                            } else {
                                None
                            };
                            let callback_targets = match higher_order {
                                Some(HigherOrderCallSemantics::RepeatedCallbacks)
                                | Some(HigherOrderCallSemantics::SpawnMayOnce)
                                | Some(HigherOrderCallSemantics::ConditionalCallbackOnce) => {
                                    local_higher_order_callbacks(
                                        callback_def_paths,
                                        &self.mir_representation.functions,
                                    )
                                }
                                _ => Vec::new(),
                            };
                            let callback_bodies_complete = callback_def_paths.iter().all(|path| {
                                self.mir_representation.functions.contains_key(path)
                                    || self.bodyless_callback_summaries.contains(path)
                            });

                            if matches!(
                                higher_order,
                                Some(HigherOrderCallSemantics::RepeatedCallbacks)
                                    | Some(HigherOrderCallSemantics::SpawnMayOnce)
                                    | Some(HigherOrderCallSemantics::ConditionalCallbackOnce)
                            ) && callback_bodies_complete
                            {
                                let semantics = higher_order.unwrap();
                                for (ordinal, callee) in callback_targets.iter().enumerate() {
                                    let base_call = get_dummy_call_id(
                                        rust_func,
                                        block.block_id,
                                        &call_site,
                                        true,
                                    );
                                    let base_ret = get_dummy_ret_id(
                                        rust_func,
                                        &block.block_id.to_string(),
                                        &call_site,
                                        true,
                                    );
                                    let dummy_call_id = format!("{}::callback{}", base_call, ordinal);
                                    let dummy_ret_id = format!("{}::callback{}", base_ret, ordinal);
                                    let callback_return = higher_order_callback_return_node(
                                        semantics,
                                        &call_site,
                                        &caller_return,
                                    );
                                    let callback_arguments = self
                                        .closure_bindings
                                        .get(callee)
                                        .cloned()
                                        .into_iter()
                                        .collect();

                                    rust_calls.push(RustCallMetadata {
                                        caller_function: rust_func.clone(),
                                        call_node: call_site.clone(),
                                        callee_function: callee.clone(),
                                        dummy_call_node: dummy_call_id.clone(),
                                        dummy_ret_node: dummy_ret_id.clone(),
                                        arguments: callback_arguments,
                                        // A callback return value is not the return
                                        // value of spawn/collect/product/for_each.
                                        return_place: String::new(),
                                        return_node: callback_return.clone(),
                                        is_closure: true,
                                    });
                                    activation_unwind_metadata.push(RustActivationUnwindMetadata::callback(
                                        rust_calls.last().expect("just inserted callback activation"), Some(semantics)));

                                    icfg_edges.push(IcfgEdge {
                                        source: call_site.clone(),
                                        destination: dummy_call_id.clone(),
                                        label: Some("Higher-order callback -> dummyCall".to_string()),
                                        source_label: Some(format!("Mir bb{}", block.block_id)),
                                        destination_label: None,
                                    });
                                    icfg_edges.push(IcfgEdge {
                                        source: dummy_call_id.clone(),
                                        destination: format!("rust::{}::bb0", callee),
                                        label: Some("dummyCall -> Rust Entry".to_string()),
                                        source_label: None,
                                        destination_label: None,
                                    });
                                    for ret in return_nodes_for(callee, &self.mir_representation.functions) {
                                        icfg_edges.push(IcfgEdge {
                                            source: ret,
                                            destination: dummy_ret_id.clone(),
                                            label: Some("Rust Return -> dummyRet".to_string()),
                                            source_label: None,
                                            destination_label: None,
                                        });
                                    }
                                    icfg_edges.push(IcfgEdge {
                                        source: dummy_ret_id,
                                        destination: callback_return,
                                        label: Some(match semantics {
                                            HigherOrderCallSemantics::RepeatedCallbacks =>
                                                "Higher-order callback loop",
                                            HigherOrderCallSemantics::SpawnMayOnce =>
                                                "Spawn callback -> caller continuation",
                                            HigherOrderCallSemantics::ConditionalCallbackOnce =>
                                                "Conditional callback -> caller continuation",
                                            _ => unreachable!(),
                                        }.to_string()),
                                        source_label: None,
                                        destination_label: None,
                                    });
                                }
                            }

                            // Preserve the external/library return branch.  For a
                            // repeated consumer this is the zero/additional-exit
                            // branch; for spawn it represents caller continuation
                            // before the spawned callback's effects.
                            let need_summary = resolved_targets.is_empty()
                                || *instance_dispatch_external
                                || *instance_dispatch_unresolved;
                            if need_summary {
                                if let Some(rt) = return_target {
                                    let src = call_site.clone();
                                    let dst = format!("rust::{}::{}", rust_func, rt);
                                    let label = if *instance_dispatch_unresolved {
                                        "UNRESOLVED_LOCAL_CALL: concrete rustc Instance resolution incomplete"
                                    } else {
                                        match higher_order {
                                            Some(HigherOrderCallSemantics::LazyCarrier) =>
                                                "Higher-order lazy adaptor summary return",
                                            Some(HigherOrderCallSemantics::RepeatedCallbacks)
                                                if callback_bodies_complete =>
                                                    "Higher-order consumer exit",
                                            Some(HigherOrderCallSemantics::SpawnMayOnce)
                                                if callback_bodies_complete =>
                                                    "Spawn caller continuation",
                                            Some(HigherOrderCallSemantics::ConditionalCallbackOnce)
                                                if callback_bodies_complete
                                                    && !callback_def_paths.is_empty()
                                                    && callback_def_paths.iter().all(|path| self.bodyless_callback_summaries.contains(path)) =>
                                                    "A3_BODYLESS_ENUM_CONSTRUCTOR_CALLBACK_SUMMARY_V1",
                                            Some(HigherOrderCallSemantics::ConditionalCallbackOnce)
                                                if callback_bodies_complete =>
                                                    "Higher-order conditional callback exit",
                                            Some(HigherOrderCallSemantics::RepeatedCallbacks)
                                            | Some(HigherOrderCallSemantics::SpawnMayOnce)
                                            | Some(HigherOrderCallSemantics::ConditionalCallbackOnce) =>
                                                "UNRESOLVED_HIGHER_ORDER: local callback MIR body missing",
                                            Some(HigherOrderCallSemantics::Unknown) if higher_order_evidence.is_some() =>
                                                "UNRESOLVED_HIGHER_ORDER: producer-certified callback identity not recoverable",
                                            Some(HigherOrderCallSemantics::Unknown) =>
                                                "UNRESOLVED_HIGHER_ORDER: callback API semantics not modeled",
                                            None if *instance_dispatch_observed && *instance_dispatch_external =>
                                                "Resolved external Instance summary return",
                                            None if *instance_dispatch_observed =>
                                                "External/summary call return",
                                            None if *callee_is_local =>
                                                "UNRESOLVED_LOCAL_CALL: local FnDef has no canonical MIR body",
                                            None => "External/summary call return",
                                        }
                                    };
                                    icfg_edges.push(IcfgEdge {
                                        source: src,
                                        destination: dst,
                                        label: Some(label.to_string()),
                                        source_label: Some(format!("Mir bb{}", block.block_id)),
                                        destination_label: None,
                                    });
                                }
                            }

                            let effective_unwind = extract_target(unwind_target);
                            if effective_unwind != "unreachable" && effective_unwind != "continue" {
                                let dst = format!("rust::{}::{}", rust_func, effective_unwind);

                                // DEP1-P2: a represented dependency body owns this unwind
                                // transition. Preserve it as a callsite-paired relation from
                                // that body's unwind exits; never retain a caller-side summary
                                // edge that bypasses the body.
                                if dep1_is_stitched_call_node(self, &call_site) {
                                    for (callee, _) in &resolved_targets {
                                        for unwind_exit in unwind_exit_nodes_for(
                                            callee,
                                            &self.mir_representation.functions,
                                        ) {
                                            rust_unwind_boundary_edges.insert((unwind_exit.clone(), dst.clone()));
                                            icfg_edges.push(IcfgEdge {
                                                source: unwind_exit,
                                                destination: dst.clone(),
                                                label: Some("DEP1 unwind exit -> matched caller cleanup".to_string()),
                                                source_label: Some(format!(
                                                    "callsite={} callee={}", call_site, callee
                                                )),
                                                destination_label: None,
                                            });
                                        }
                                    }
                                // A3: once a Rust callee body is represented completely,
                                // exceptional control returns from the callee's unwind exits,
                                // not directly from the caller callsite.  Keeping the old
                                // callsite->cleanup edge here would join an imprecise summary
                                // with the callee state and erase exactly the partial lifecycle
                                // information this capability is intended to preserve.
                                } else if panic_unwind_lifecycle_v1_enabled()
                                    && !resolved_targets.is_empty()
                                    && !need_summary
                                {
                                    for (callee, _) in &resolved_targets {
                                        for unwind_exit in unwind_exit_nodes_for(
                                            callee,
                                            &self.mir_representation.functions,
                                        ) {
                                            rust_unwind_boundary_edges.insert((unwind_exit.clone(), dst.clone()));
                                            icfg_edges.push(IcfgEdge {
                                                source: unwind_exit,
                                                destination: dst.clone(),
                                                label: Some("Rust unwind propagate".to_string()),
                                                source_label: Some(format!(
                                                    "callee={} caller_bb={}",
                                                    callee, block.block_id
                                                )),
                                                destination_label: None,
                                            });
                                        }
                                    }
                                } else {
                                    let src = format!("rust::{}::bb{}", rust_func, block.block_id);
                                    icfg_edges.push(IcfgEdge {
                                        source: src,
                                        destination: dst,
                                        label: Some("Call unwind".to_string()),
                                        source_label: Some(format!("Mir bb{}", block.block_id)),
                                        destination_label: None,
                                    });
                                }
                            }
                        }
                    }
                //////////////////////////////////////////////////////////////////////////////////////////////////////
                // GOTO terminator
                if let Some(MirTerminator::Goto { target, .. }) = &block.terminator {
                    let src = format!("rust::{}::bb{}", rust_func, block.block_id);
                    let dst = format!("rust::{}::{}", rust_func, target);
                    icfg_edges.push(IcfgEdge {
                        source: src,
                        destination: dst,
                        label: Some("Goto".to_string()),
                        source_label: Some(format!("Mir bb{}", block.block_id)),
                        destination_label: None,
                    });
                }
                ///////////////////////////////////////////////////////////////////////////////////////////////////////
                // handle others terminators (SwitchInt, Assert, Drop) 
                if let Some(MirTerminator::SwitchInt { targets, otherwise, resolved_constant_target, .. }) = &block.terminator {
                    let src = format!("rust::{}::bb{}", rust_func, block.block_id);
                    for (target, edge_label) in exported_switch_successors(
                        targets, otherwise.as_ref(), resolved_constant_target.as_ref(),
                    ) {
                        let dst = format!("rust::{}::{}", rust_func, target);
                        icfg_edges.push(IcfgEdge {
                            source: src.clone(),
                            destination: dst,
                            label: Some(edge_label.to_string()),
                            source_label: Some(format!("Mir bb{}", block.block_id)),
                            destination_label: None,
                        });
                    }
                }
                if let Some(MirTerminator::Assert { return_target, unwind_target, .. }) = &block.terminator {
                    let src = format!("rust::{}::bb{}", rust_func, block.block_id);
                    let rt = return_target.clone();
                    let dst = format!("rust::{}::{}", rust_func, rt);
                    icfg_edges.push(IcfgEdge {
                        source: src.clone(),
                        destination: dst,
                        label: Some("Assert success".to_string()),
                        source_label: Some(format!("Mir bb{}", block.block_id)),
                        destination_label: None,
                    });
                    let effective_unwind = extract_target(unwind_target);
                    if effective_unwind != "unreachable" && effective_unwind != "continue" {
                        let dst = format!("rust::{}::{}", rust_func, effective_unwind);
                        icfg_edges.push(IcfgEdge {
                            source: src,
                            destination: dst,
                            label: Some("Assert unwind".to_string()),
                            source_label: Some(format!("Mir bb{}", block.block_id)),
                            destination_label: None,
                        });
                    }
                }
                if let Some(MirTerminator::Drop {
                    return_target,
                    unwind_target,
                    dropped_value,
                    ..
                }) = &block.terminator {
                    let src = format!("rust::{}::bb{}", rust_func, block.block_id);
                    let key = (rust_func.clone(), block.block_id);
                    let resolved_destructor = self
                        .drop_destructors
                        .get(&key)
                        .filter(|callee| self.mir_representation.functions.contains_key(*callee));

                    if let Some(callee) = resolved_destructor {
                        // A3.6: a MIR Drop of an ADT with user Drop is an
                        // interprocedural call to the exact rustc destructor
                        // body before drop-glue completion.  The completion
                        // summary itself is applied after the destructor's
                        // normal return by the abstract interpreter.
                        let call_site = src.clone();
                        let caller_return = format!("rust::{}::{}", rust_func, return_target);
                        let dummy_call_id = get_dummy_call_id(
                            rust_func,
                            block.block_id,
                            &call_site,
                            true,
                        );
                        let dummy_ret_id = get_dummy_ret_id(
                            rust_func,
                            &block.block_id.to_string(),
                            &call_site,
                            true,
                        );
                        rust_calls.push(RustCallMetadata {
                            caller_function: rust_func.clone(),
                            call_node: call_site.clone(),
                            callee_function: callee.clone(),
                            dummy_call_node: dummy_call_id.clone(),
                            dummy_ret_node: dummy_ret_id.clone(),
                            arguments: if dep1_is_stitched_call_node(self,&call_site) { Vec::new() } else { vec![MirCallArgument { arg:dropped_value.clone(),is_mutable:Some(true) }] },
                            return_place: String::new(),
                            return_node: caller_return.clone(),
                            is_closure: false,
                        });
                        activation_unwind_metadata.push(RustActivationUnwindMetadata::direct(
                            rust_calls.last().expect("just inserted destructor activation"), unwind_target, true));
                        icfg_edges.push(IcfgEdge {
                            source: call_site,
                            destination: dummy_call_id.clone(),
                            label: Some("Rust Drop -> dummyCall".to_string()),
                            source_label: Some(format!("Mir bb{}", block.block_id)),
                            destination_label: None,
                        });
                        icfg_edges.push(IcfgEdge {
                            source: dummy_call_id,
                            destination: format!("rust::{}::bb0", callee),
                            label: Some("dummyCall -> Rust Entry".to_string()),
                            source_label: None,
                            destination_label: None,
                        });
                        for ret in return_nodes_for(callee, &self.mir_representation.functions) {
                            icfg_edges.push(IcfgEdge {
                                source: ret,
                                destination: dummy_ret_id.clone(),
                                label: Some("Rust Return -> dummyRet".to_string()),
                                source_label: None,
                                destination_label: None,
                            });
                        }
                        icfg_edges.push(IcfgEdge {
                            source: dummy_ret_id,
                            destination: caller_return,
                            label: Some(if dep1_is_stitched_call_node(self,&src) { "dummyRet -> Rust Continuation" } else { "dummyRet -> Rust Drop Continuation" }.to_string()),
                            source_label: Some(dropped_value.clone()),
                            destination_label: None,
                        });

                        // If the destructor itself unwinds into an explicit
                        // caller cleanup/terminate target, propagate from the
                        // represented body rather than from the Drop site.
                        let effective_unwind = extract_target(unwind_target);
                        if effective_unwind != "unreachable" && effective_unwind != "continue" {
                            let dst = format!("rust::{}::{}", rust_func, effective_unwind);
                            for unwind_exit in unwind_exit_nodes_for(
                                callee,
                                &self.mir_representation.functions,
                            ) {
                                rust_unwind_boundary_edges.insert((unwind_exit.clone(), dst.clone()));
                                icfg_edges.push(IcfgEdge {
                                    source: unwind_exit,
                                    destination: dst.clone(),
                                    label: Some(if dep1_is_stitched_call_node(self,&src) { "DEP1 unwind exit -> matched caller cleanup" } else { "Rust drop unwind propagate" }.to_string()),
                                    source_label: Some(format!(
                                        "destructor={} caller_bb={}",
                                        callee, block.block_id
                                    )),
                                    destination_label: None,
                                });
                            }
                        }
                    } else if dep1_is_dynamic_trait_drop_summary_node(self,&src) {
                        // Opaque `dyn Trait` destructor dispatch: preserve the MIR
                        // normal/unwind control successors but do not fabricate an
                        // exact Rust body.  The abstract transfer attached to these
                        // labels widens tracked memory to TOP, so this is a sound MAY
                        // summary rather than an optimistic no-op.
                        let dst = format!("rust::{}::{}", rust_func, return_target);
                        icfg_edges.push(IcfgEdge {
                            source: src.clone(),
                            destination: dst,
                            label: Some("DYNAMIC_TRAIT_DROP_SUMMARY_V1".to_string()),
                            source_label: Some(format!("Mir bb{}", block.block_id)),
                            destination_label: None,
                        });
                        let effective_unwind = extract_target(unwind_target);
                        if effective_unwind != "unreachable" && effective_unwind != "continue" {
                            let dst = format!("rust::{}::{}", rust_func, effective_unwind);
                            icfg_edges.push(IcfgEdge {
                                source: src,
                                destination: dst,
                                label: Some("DYNAMIC_TRAIT_DROP_SUMMARY_UNWIND_V1".to_string()),
                                source_label: Some(format!("Mir bb{}", block.block_id)),
                                destination_label: None,
                            });
                        }
                    } else if self.drop_destructor_requires_body.contains(&key) {
                        let dst = format!("rust::{}::{}", rust_func, return_target);
                        icfg_edges.push(IcfgEdge {
                            source: src.clone(),
                            destination: dst,
                            label: Some(
                                "UNRESOLVED_DROP_DISPATCH: user Drop::drop MIR body missing"
                                    .to_string(),
                            ),
                            source_label: Some(format!("Mir bb{}", block.block_id)),
                            destination_label: None,
                        });
                        let effective_unwind = extract_target(unwind_target);
                        if effective_unwind != "unreachable" && effective_unwind != "continue" {
                            let dst = format!("rust::{}::{}", rust_func, effective_unwind);
                            icfg_edges.push(IcfgEdge {
                                source: src,
                                destination: dst,
                                label: Some("Drop unwind".to_string()),
                                source_label: Some(format!("Mir bb{}", block.block_id)),
                                destination_label: None,
                            });
                        }
                    } else {
                        // No represented user destructor (including sysroot
                        // drop glue): preserve the established Drop summary.
                        let dst = format!("rust::{}::{}", rust_func, return_target);
                        icfg_edges.push(IcfgEdge {
                            source: src.clone(),
                            destination: dst,
                            label: Some("Drop return".to_string()),
                            source_label: Some(format!("Mir bb{}", block.block_id)),
                            destination_label: None,
                        });
                        let effective_unwind = extract_target(unwind_target);
                        if effective_unwind != "unreachable" && effective_unwind != "continue" {
                            let dst = format!("rust::{}::{}", rust_func, effective_unwind);
                            icfg_edges.push(IcfgEdge {
                                source: src,
                                destination: dst,
                                label: Some("Drop unwind".to_string()),
                                source_label: Some(format!("Mir bb{}", block.block_id)),
                                destination_label: None,
                            });
                        }
                    }
                }
                // TailCall has a distinct stack discipline: rustc pops the
                // current frame and calls with the current caller's return address.
                // The current ICFG cannot encode that without changing call/return
                // matching, so preserve the terminator structurally but force
                // schema-v2 CQPL export to fail closed on a reachable occurrence.
                if let Some(MirTerminator::TailCall { .. }) = &block.terminator {
                    let src = format!("rust::{}::bb{}", rust_func, block.block_id);
                    let dst = format!("rust::{}::bb{}::unresolved_tail_call", rust_func, block.block_id);
                    icfg_edges.push(IcfgEdge {
                        source: src,
                        destination: dst,
                        label: Some("UNRESOLVED_TAIL_CALL: caller-pop return-address semantics not modeled".to_string()),
                        source_label: Some(format!("Mir bb{}", block.block_id)),
                        destination_label: None,
                    });
                }
                // Borrow-checking-only false edges are runtime gotos to the
                // real target; the imaginary edge is deliberately not put in
                // the executable ICFG.
                if let Some(MirTerminator::FalseEdge { real_target, .. }) = &block.terminator {
                    let src = format!("rust::{}::bb{}", rust_func, block.block_id);
                    let dst = format!("rust::{}::{}", rust_func, real_target);
                    icfg_edges.push(IcfgEdge {
                        source: src,
                        destination: dst,
                        label: Some("FalseEdge real target".to_string()),
                        source_label: Some(format!("Mir bb{}", block.block_id)),
                        destination_label: None,
                    });
                }
                if let Some(MirTerminator::FalseUnwind { real_target, .. }) = &block.terminator {
                    let src = format!("rust::{}::bb{}", rust_func, block.block_id);
                    let dst = format!("rust::{}::{}", rust_func, real_target);
                    icfg_edges.push(IcfgEdge {
                        source: src,
                        destination: dst,
                        label: Some("FalseUnwind real target".to_string()),
                        source_label: Some(format!("Mir bb{}", block.block_id)),
                        destination_label: None,
                    });
                }
                // Coroutine Yield is represented as a MAY abstraction over the
                // future resume continuation and optional drop continuation.
                if let Some(MirTerminator::Yield { resume_target, drop_target, .. }) = &block.terminator {
                    let src = format!("rust::{}::bb{}", rust_func, block.block_id);
                    let resume_dst = format!("rust::{}::{}", rust_func, resume_target);
                    icfg_edges.push(IcfgEdge {
                        source: src.clone(),
                        destination: resume_dst,
                        label: Some("Yield MAY resume".to_string()),
                        source_label: Some(format!("Mir bb{}", block.block_id)),
                        destination_label: None,
                    });
                    if let Some(drop_target) = drop_target {
                        let drop_dst = format!("rust::{}::{}", rust_func, drop_target);
                        icfg_edges.push(IcfgEdge {
                            source: src,
                            destination: drop_dst,
                            label: Some("Yield MAY drop".to_string()),
                            source_label: Some(format!("Mir bb{}", block.block_id)),
                            destination_label: None,
                        });
                    }
                }
                // InlineAsm may have multiple normal targets.  Preserve every
                // rustc-provided target plus a real cleanup unwind target.
                if let Some(MirTerminator::InlineAsm { targets, unwind_target, .. }) = &block.terminator {
                    let src = format!("rust::{}::bb{}", rust_func, block.block_id);
                    for target in targets {
                        let dst = format!("rust::{}::{}", rust_func, target);
                        icfg_edges.push(IcfgEdge {
                            source: src.clone(),
                            destination: dst,
                            label: Some("InlineAsm target".to_string()),
                            source_label: Some(format!("Mir bb{}", block.block_id)),
                            destination_label: None,
                        });
                    }
                    if let Some(unwind_target) = unwind_target {
                        let effective_unwind = extract_target(unwind_target);
                        if effective_unwind != "unreachable" && effective_unwind != "continue" {
                            let dst = format!("rust::{}::{}", rust_func, effective_unwind);
                            icfg_edges.push(IcfgEdge {
                                source: src,
                                destination: dst,
                                label: Some("InlineAsm unwind".to_string()),
                                source_label: Some(format!("Mir bb{}", block.block_id)),
                                destination_label: None,
                            });
                        }
                    }
                }
            }
        }
        // --- 6. BUILD GLOBAL ICFG ordered NODES ---
        let mut ordered_icfg_nodes: Vec<(String, GlobalICFGNode)> = Vec::new();
        let mut rust_node_owners = BTreeMap::new();
        for (owner_index, (rust_func, blocks)) in self.mir_representation.functions.iter().enumerate() {
            let mut sorted_blocks = blocks.clone();
            sorted_blocks.sort_by_key(|b| b.block_id);
            for block in sorted_blocks {
                let mir_node_id = format!("rust::{}::bb{}", rust_func, block.block_id);
                // Capture membership from the registered MIR body, before
                // flattening. This opaque table-local token is not a callsite
                // identity and carries no function-name semantics.
                rust_node_owners.insert(mir_node_id.clone(), format!("canonical-owner-{owner_index}"));
                ordered_icfg_nodes.push((mir_node_id.clone(), GlobalICFGNode::Mir(block.clone())));
                if let Some(MirTerminator::Call {
                    function_called,
                    callee_def_path,
                    callback_def_paths,
                    higher_order_evidence,
                    resolved_instance_callees,
                    instance_dispatch_observed,
                    instance_dispatch_external: _,
                    instance_dispatch_unresolved: _,
                    return_target,
                    arguments,
                    return_place,
                    ..
                }) = &block.terminator {
                    if ffi_functions.contains(function_called) {
                        // --- FFI CALL DUMMY NODES ---
                        let mir_arg =
                            arguments.first().map(|arg| arg.arg.clone());
                        let call_suffix =
                            format!("rust::{}::bb{}", rust_func, block.block_id);
                        let dummy_call_id = get_dummy_call_id(
                            rust_func,
                            block.block_id,
                            &call_suffix,
                            false,
                        );

                        if let Some(llvm_repr) = &self.llvm_representation {
                            if let Some(llvm_func) =
                                llvm_repr.functions.get(function_called).cloned()
                            {
                                if let Some(entry_node) = llvm_func
                                    .nodes
                                    .iter()
                                    .find(|node| {
                                        node.node_kind_string == "FunEntryBlock"
                                    })
                                    .or_else(|| llvm_func.nodes.first())
                                {
                                    let llvm_entry = format!(
                                        "llvm::{}::node{}::{}",
                                        function_called,
                                        entry_node.node_id,
                                        call_suffix
                                    );

                                    let certified_bindings =
                                        svf_certified_formal_param_var_ids(
                                            &llvm_func,
                                            arguments.len(),
                                        )
                                        .map(|formals| {
                                            arguments
                                                .iter()
                                                .zip(formals.iter().copied())
                                                .enumerate()
                                                .map(|(arg_index, (actual, formal))| {
                                                    let may_pts = svf_formal_may_points_to(
                                                        llvm_repr,
                                                        function_called,
                                                        arg_index,
                                                        formal,
                                                    );
                                                    DummyArgumentBinding {
                                                        arg_index,
                                                        mir_var: actual.arg.clone(),
                                                        llvm_var: format!(
                                                            "{}@{}",
                                                            formal, call_suffix
                                                        ),
                                                        svf_may_points_to: may_pts.clone().unwrap_or_default(),
                                                        svf_points_to_basis: may_pts.map(|_| "svf_andersen_wave_diff_may_v1".to_string()),
                                                    }
                                                })
                                                .collect::<Vec<_>>()
                                        })
                                        .unwrap_or_default();

                                    // Backward compatibility: historical SVF artifacts have
                                    // no positional certificate. Keep the frozen first-formal
                                    // bridge in that case, but never guess positions 1..N.
                                    let llvm_var = if let Some(first) = certified_bindings.first() {
                                        Some(first.llvm_var.clone())
                                    } else if mir_arg.is_some() {
                                        svf_first_formal_param_var_id(&llvm_func)
                                            .map(|id| format!("{}@{}", id, call_suffix))
                                    } else {
                                        None
                                    };

                                    ordered_icfg_nodes.push((
                                        dummy_call_id.clone(),
                                        GlobalICFGNode::DummyCall(DummyNode {
                                            dummy_node_name:
                                                "dummyCall".to_string(),
                                            incoming_edge: mir_node_id.clone(),
                                            outgoing_edge: llvm_entry.clone(),
                                            id: compute_hash(&(
                                                mir_node_id.clone(),
                                                llvm_entry.clone(),
                                            )),
                                            mir_var: mir_arg.clone(),
                                            llvm_var,
                                            argument_bindings: certified_bindings,
                                            is_internal: Some(false),
                                        }),
                                    ));
                                }
                            }
                        }
                        // replicate llvm nodes to each FFI call: each call has its body copy
                        if let Some(llvm_repr) = &self.llvm_representation {
                            if let Some(llvm_func) = llvm_repr.functions.get(function_called).cloned() {
                                let call_suffix = format!("rust::{}::bb{}", rust_func, block.block_id);
                                for llvm_node in &llvm_func.nodes {
                                    let new_node_id = format!("llvm::{}::node{}::{}", function_called, llvm_node.node_id, call_suffix);
                                    ordered_icfg_nodes.push((new_node_id, GlobalICFGNode::Llvm(llvm_node.clone())));
                                }
                            }
                        }
                        let rust_return_node = if let Some(ret) = return_target {
                            format!("rust::{}::{}", rust_func, ret)
                        } else {
                            format!("rust::{}::end", rust_func)
                        };
                        let ret_target = return_target.as_ref().unwrap_or(&"end".to_string()).clone();
                        let dummy_ret_id = get_dummy_ret_id(rust_func, &ret_target, &format!("rust::{}::bb{}", rust_func, block.block_id), false);
                        if let Some(llvm_repr) = &self.llvm_representation {
                            if let Some(llvm_func) = llvm_repr.functions.get(function_called).cloned() {
                                if let Some(exit_node) = llvm_func.nodes.iter().find(|node| {
                                    node.node_kind_string == "FunExitBlock"
                                        && node.outgoing_edges.is_empty()
                                }) {
                                    let call_suffix = format!("rust::{}::bb{}", rust_func, block.block_id);
                                    let llvm_exit = format!("llvm::{}::node{}::{}", function_called, exit_node.node_id, call_suffix);
                                    let llvm_return_var =
                                        svf_function_return_var_id(exit_node)
                                            .map(|id| {
                                                format!("{}@{}", id, call_suffix)
                                            });

                                    ordered_icfg_nodes.push((
                                        dummy_ret_id.clone(),
                                        GlobalICFGNode::DummyRet(DummyNode {
                                            dummy_node_name:
                                                "dummyRet".to_string(),
                                            incoming_edge: llvm_exit.clone(),
                                            outgoing_edge:
                                                rust_return_node.clone(),
                                            id: compute_hash(&(
                                                rust_return_node.clone(),
                                                llvm_exit.clone(),
                                            )),
                                            mir_var:
                                                Some(return_place.clone()),
                                            llvm_var: llvm_return_var,
                                            argument_bindings: Vec::new(),
                                            is_internal: Some(false),
                                        }),
                                    ));
                                }
                            }
                        }
                        } else {
                            let resolved_targets = resolved_local_targets(
                                function_called,
                                callee_def_path,
                                callback_def_paths,
                                resolved_instance_callees,
                                *instance_dispatch_observed,
                                &self.mir_representation.functions,
                            );
                            let multi_target = resolved_targets.len() > 1;
                            let call_site = format!("rust::{}::bb{}", rust_func, block.block_id);
                            let caller_return = return_target
                                .as_ref()
                                .map(|rt| format!("rust::{}::{}", rust_func, rt))
                                .unwrap_or_else(|| format!("rust::{}::end", rust_func));
                            let dep1_diverging_call = return_target.is_none()
                                && dep1_is_stitched_call_node(self, &call_site);
                            for (ordinal, (callee, _)) in resolved_targets.iter().enumerate() {
                                let branch = if multi_target { Some(ordinal) } else { None };
                                let base_call = get_dummy_call_id(rust_func, block.block_id, &call_site, true);
                                let base_ret = get_dummy_ret_id(rust_func, &block.block_id.to_string(), &call_site, true);
                                let dummy_call_id = branch.map(|n| format!("{}::instance{}", base_call, n)).unwrap_or(base_call);
                                let dummy_ret_id = branch.map(|n| format!("{}::instance{}", base_ret, n)).unwrap_or(base_ret);
                                let callee_entry = format!("rust::{}::bb0", callee);

                                ordered_icfg_nodes.push((
                                    dummy_call_id.clone(),
                                    GlobalICFGNode::DummyCall(DummyNode {
                                        dummy_node_name: "dummyCall".to_string(),
                                        incoming_edge: mir_node_id.clone(),
                                        outgoing_edge: callee_entry,
                                        id: compute_hash(&(mir_node_id.clone(), dummy_call_id.clone())),
                                        mir_var: arguments.first().map(|arg| arg.arg.clone()),
                                        llvm_var: None,
                                        argument_bindings: Vec::new(),
                                        is_internal: Some(true),
                                    }),
                                ));
                                if !dep1_diverging_call {
                                    ordered_icfg_nodes.push((
                                        dummy_ret_id.clone(),
                                        GlobalICFGNode::DummyRet(DummyNode {
                                            dummy_node_name: "dummyRet".to_string(),
                                            incoming_edge: callee.clone(),
                                            outgoing_edge: caller_return.clone(),
                                            id: compute_hash(&(caller_return.clone(), dummy_ret_id.clone())),
                                            mir_var: Some(return_place.clone()),
                                            llvm_var: Some("Local _0".to_string()),
                                            argument_bindings: Vec::new(),
                                            is_internal: Some(true),
                                        }),
                                    ));
                                }
                            }

                            let higher_order = if resolved_targets.is_empty() {
                                higher_order_call_semantics(
                                    callee_def_path.as_deref(),
                                    callback_def_paths,
                                    higher_order_evidence.as_ref(),
                                )
                            } else {
                                None
                            };
                            if matches!(
                                higher_order,
                                Some(HigherOrderCallSemantics::RepeatedCallbacks)
                                    | Some(HigherOrderCallSemantics::SpawnMayOnce)
                                    | Some(HigherOrderCallSemantics::ConditionalCallbackOnce)
                            ) {
                                let semantics = higher_order.unwrap();
                                let callback_targets = local_higher_order_callbacks(
                                    callback_def_paths,
                                    &self.mir_representation.functions,
                                );
                                if callback_def_paths.iter().all(|path| {
                                    self.mir_representation.functions.contains_key(path)
                                        || self.bodyless_callback_summaries.contains(path)
                                })
                                {
                                    for (ordinal, callee) in callback_targets.iter().enumerate() {
                                        let base_call = get_dummy_call_id(
                                            rust_func,
                                            block.block_id,
                                            &call_site,
                                            true,
                                        );
                                        let base_ret = get_dummy_ret_id(
                                            rust_func,
                                            &block.block_id.to_string(),
                                            &call_site,
                                            true,
                                        );
                                        let dummy_call_id = format!("{}::callback{}", base_call, ordinal);
                                        let dummy_ret_id = format!("{}::callback{}", base_ret, ordinal);
                                        let callee_entry = format!("rust::{}::bb0", callee);
                                        let callback_return = higher_order_callback_return_node(
                                            semantics,
                                            &call_site,
                                            &caller_return,
                                        );

                                        ordered_icfg_nodes.push((
                                            dummy_call_id.clone(),
                                            GlobalICFGNode::DummyCall(DummyNode {
                                                dummy_node_name: "dummyCall".to_string(),
                                                incoming_edge: mir_node_id.clone(),
                                                outgoing_edge: callee_entry,
                                                id: compute_hash(&(mir_node_id.clone(), dummy_call_id.clone())),
                                                mir_var: self
                                                    .closure_bindings
                                                    .get(callee)
                                                    .map(|arg| arg.arg.clone()),
                                                llvm_var: None,
                                                argument_bindings: Vec::new(),
                                                is_internal: Some(true),
                                            }),
                                        ));
                                        ordered_icfg_nodes.push((
                                            dummy_ret_id.clone(),
                                            GlobalICFGNode::DummyRet(DummyNode {
                                                dummy_node_name: "dummyRet".to_string(),
                                                incoming_edge: callee.clone(),
                                                outgoing_edge: callback_return.clone(),
                                                id: compute_hash(&(callback_return, dummy_ret_id.clone())),
                                                // Callback result is not the external
                                                // higher-order API's return value.
                                                mir_var: None,
                                                llvm_var: None,
                                                argument_bindings: Vec::new(),
                                                is_internal: Some(true),
                                            }),
                                        ));
                                    }
                                }
                            }
                        }
                    }

                if let Some(MirTerminator::Drop {
                    return_target,
                    dropped_value,
                    ..
                }) = &block.terminator {
                    let key = (rust_func.clone(), block.block_id);
                    if let Some(callee) = self
                        .drop_destructors
                        .get(&key)
                        .filter(|callee| self.mir_representation.functions.contains_key(*callee))
                    {
                        let call_site = mir_node_id.clone();
                        let caller_return = format!("rust::{}::{}", rust_func, return_target);
                        let dummy_call_id = get_dummy_call_id(
                            rust_func,
                            block.block_id,
                            &call_site,
                            true,
                        );
                        let dummy_ret_id = get_dummy_ret_id(
                            rust_func,
                            &block.block_id.to_string(),
                            &call_site,
                            true,
                        );
                        ordered_icfg_nodes.push((
                            dummy_call_id.clone(),
                            GlobalICFGNode::DummyCall(DummyNode {
                                dummy_node_name: "dummyCall".to_string(),
                                incoming_edge: mir_node_id.clone(),
                                outgoing_edge: format!("rust::{}::bb0", callee),
                                id: compute_hash(&(mir_node_id.clone(), dummy_call_id.clone())),
                                mir_var: Some(dropped_value.clone()),
                                llvm_var: None,
                                argument_bindings: Vec::new(),
                                is_internal: Some(true),
                            }),
                        ));
                        ordered_icfg_nodes.push((
                            dummy_ret_id.clone(),
                            GlobalICFGNode::DummyRet(DummyNode {
                                dummy_node_name: "dummyRet".to_string(),
                                incoming_edge: callee.clone(),
                                outgoing_edge: caller_return.clone(),
                                id: compute_hash(&(caller_return, dummy_ret_id.clone())),
                                mir_var: None,
                                llvm_var: None,
                                argument_bindings: Vec::new(),
                                is_internal: Some(true),
                            }),
                        ));
                    }
                }
            }
        }
        // --- 7. REPLICATE global LLVM edges for ech FFI call ---
        let mut final_edges = icfg_edges.clone();
        let ordered_ids: std::collections::HashSet<String> =
            ordered_icfg_nodes.iter().map(|(id, _)| id.clone()).collect();
        if let Some(llvm_repr) = &self.llvm_representation {
            // for each replicated ffi, use the registered call suffixes
            for (func_name, call_sites) in &ffi_call_sites {
                // FILTER global edges related to the current function
                for edge in &llvm_repr.global_edges {
                    // edge.source and edge.destination are the original IDs (without call_suffix)
                    for call_suffix in call_sites {
                        let src_str = format!("llvm::{}::node{}::{}", func_name, edge.source, call_suffix);
                        let dst_str = format!("llvm::{}::node{}::{}", func_name, edge.destination, call_suffix);
                        if ordered_ids.contains(&src_str) && ordered_ids.contains(&dst_str) {
                            if !final_edges.iter().any(|e| e.source == src_str && e.destination == dst_str) {
                                final_edges.push(IcfgEdge {
                                    source: src_str,
                                    destination: dst_str,
                                    label: Some("LLVM".to_string()),
                                    source_label: None,
                                    destination_label: None,
                                });
                            }
                        }
                    }
                }
            }
        }
        materialize_terminal_nodes(&mut ordered_icfg_nodes, &final_edges);
        if let Err(err) = validate_closed_edge_domain(&ordered_icfg_nodes, &final_edges) {
            panic!("{err}");
        }

        let mut node_label_map: std::collections::HashMap<String, String> = std::collections::HashMap::new();
        for (node_id, node) in &ordered_icfg_nodes {
            let label = match node {
                GlobalICFGNode::Mir(mir) => format!("Mir bb{}", mir.block_id),
                GlobalICFGNode::Llvm(llvm) => llvm.info.clone(),
                GlobalICFGNode::DummyCall(dummy) => format!("{} (id: {})", dummy.dummy_node_name, dummy.id),
                GlobalICFGNode::DummyRet(dummy) => format!("{} (id: {})", dummy.dummy_node_name, dummy.id),
                GlobalICFGNode::Terminal(terminal) => format!("Terminal ({})", terminal.reason),
            };
            node_label_map.insert(node_id.clone(), label);
        }
        let mut updated_edges: Vec<IcfgEdge> = final_edges.iter().map(|edge| {
            let source_label = node_label_map.get(&edge.source).cloned();
            let destination_label = node_label_map.get(&edge.destination).cloned();
            IcfgEdge {
                source: edge.source.clone(),
                destination: edge.destination.clone(),
                label: edge.label.clone(),
                source_label,
                destination_label,
            }
        }).collect();
        updated_edges.sort_by(|a, b| {
            (&a.source, &a.destination, &a.label).cmp(&(&b.source, &b.destination, &b.label))
        });
        updated_edges.dedup_by(|a, b| {
            a.source == b.source && a.destination == b.destination && a.label == b.label
        });
        ordered_icfg_nodes.sort_by(|a, b| a.0.cmp(&b.0));
        let rust_functions = self
            .mir_representation
            .functions
            .iter()
            .map(|(name, blocks)| {
                let mut return_nodes: Vec<String> = blocks
                    .iter()
                    .filter(|block| {
                        matches!(
                            block.terminator,
                            Some(MirTerminator::Return { .. })
                        )
                    })
                    .map(|block| format!("rust::{}::bb{}", name, block.block_id))
                    .collect();
                return_nodes.sort();
                return_nodes.dedup();

                (
                    name.clone(),
                    RustFunctionMetadata {
                        name: name.clone(),
                        arg_count: self
                            .rust_function_arg_counts
                            .get(name)
                            .copied()
                            .unwrap_or(0),
                        entry_node: format!("rust::{}::bb0", name),
                        return_nodes,
                    },
                )
            })
            .collect();

        rust_calls.sort_by(|a, b| {
            (
                &a.call_node,
                &a.callee_function,
                &a.dummy_call_node,
                &a.dummy_ret_node,
            )
                .cmp(&(
                    &b.call_node,
                    &b.callee_function,
                    &b.dummy_call_node,
                    &b.dummy_ret_node,
                ))
        });
        rust_calls.dedup_by(|a, b| {
            a.call_node == b.call_node
                && a.callee_function == b.callee_function
                && a.dummy_call_node == b.dummy_call_node
                && a.dummy_ret_node == b.dummy_ret_node
        });

        if self.dep1_artifact_catalog_path.is_some() {
            self.dep1_icfg_stitching_v1 = Some(
                dep1_build_icfg_stitching_v1(
                    self,
                    &rust_functions,
                    &rust_calls,
                    &ordered_icfg_nodes,
                    &updated_edges,
                ).unwrap_or_else(|err| panic!("DEP1-P2 ICFG stitching failed closed: {err}")),
            );
        }

        let global_icfg_ordered = GlobalICFGOrdered {
            llvm_memory_effects: self
                .llvm_representation
                .as_ref()
                .and_then(|repr| repr.llvm_memory_effects.clone()),
            svf_solved_points_to: self
                .llvm_representation
                .as_ref()
                .and_then(|repr| repr.svf_solved_points_to.clone()),
            ordered_nodes: ordered_icfg_nodes,
            icfg_edges: updated_edges,
            rust_functions,
            rust_calls,
            dependency_body_ingestion_v1: self.dep1_artifact_catalog_path.as_ref().map(|_| crate::structs::DependencyBodyIngestionExport {
                capability: "dependency_body_ingestion_v1".to_string(),
                target_triple: self.dep1_target_triple.clone().unwrap_or_default(),
                crate_correlations: self.dep1_crate_correlations.clone(),
                package_scope: self.dep1_package_scope.clone(),
                body_statuses: self.dep1_body_statuses.clone(),
                exact_call_bindings: self.dep1_exact_call_bindings.clone(),
                icfg_callsite_links: self.dep1_icfg_callsite_links.clone(),
                icfg_stitching_v1: self.dep1_icfg_stitching_v1.clone(),
                context_execution_graph_v1: None,
            }),
        };
        let output_filename = self.icfg_output_path.clone();
        let mut file = File::create(&output_filename)
            .expect("Failed to create output file");
        let activation_unwind_metadata = RustActivationUnwindMetadataV1::new(activation_unwind_metadata)
            .expect("activation unwind metadata must be unambiguous");
        activation_unwind_metadata.validate_calls(&global_icfg_ordered.rust_calls)
            .expect("every represented Rust activation needs matching internal unwind provenance");
        let mut operational_json = serde_json::to_value(&global_icfg_ordered).expect("Failed to serialize ICFG");
        let owner_metadata = RustDropOwnerPlaceMetadataV1::new(self.rust_drop_owner_places.clone())
            .and_then(|metadata| metadata.for_graph(&global_icfg_ordered))
            .expect("every represented MIR Drop needs unique structural owner metadata");
        operational_json.as_object_mut().expect("ICFG object").insert(
            "rust_drop_owner_place_metadata_v1".into(),
            serde_json::to_value(owner_metadata).expect("serialize structural Drop owner metadata"));
        operational_json.as_object_mut().expect("ICFG object").insert(
            "rust_activation_unwind_metadata_v1".into(),
            serde_json::to_value(&activation_unwind_metadata).expect("Failed to serialize activation provenance"));
        let scope_evidence = crate::cqpl_export::RustUnwindScopeEvidenceV1 {
            schema_version: 1, node_owners: rust_node_owners,
            boundary_edges: rust_unwind_boundary_edges.into_iter().map(|(source_node,destination_node)|
                crate::structs::RustActivationUnwindEdge {source_node,destination_node}).collect(),
        };
        operational_json.as_object_mut().expect("ICFG object").insert("rust_unwind_scope_evidence_v1".into(),
            serde_json::to_value(scope_evidence).expect("serialize preserved node ownership"));
        let json_output = serde_json::to_string_pretty(&operational_json).expect("Failed to serialize JSON");
        file.write_all(json_output.as_bytes())
            .expect("Failed to write JSON output");
        println!("Global ICFG saved to {}", output_filename);
    });
    if self.continue_after_analysis {
        rustc_driver::Compilation::Continue
    } else {
        rustc_driver::Compilation::Stop
    }
}
}



// ---------------------------------------------------------------------
// Helper functions 
// ---------------------------------------------------------------------
// extracts a clean target from an unwind_target string
fn extract_target<'a>(target: &'a str) -> &'a str {
    if target.starts_with("cleanup(") && target.ends_with(")") {
        &target["cleanup(".len()..target.len() - 1]
    } else {
        target
    }
}


fn efx1_valid_memory_access(access: &str) -> bool {
    matches!(access, "none" | "read" | "write" | "readwrite")
}

fn validate_efx1_snapshot(
    snapshot: &crate::structs::LlvmFunctionEffectsSnapshotV1,
    where_: &str,
) -> Result<(), String> {
    if snapshot.memory.encoded > 63 {
        return Err(format!("{where_}: invalid LLVM16 MemoryEffects encoding {}", snapshot.memory.encoded));
    }
    for (location, access) in [
        ("argmem", snapshot.memory.argmem.as_str()),
        ("inaccessiblemem", snapshot.memory.inaccessiblemem.as_str()),
        ("other", snapshot.memory.other.as_str()),
    ] {
        if !efx1_valid_memory_access(access) {
            return Err(format!("{where_}: invalid {location} memory access '{access}'"));
        }
    }
    let valid_alloc_kinds = ["alloc", "realloc", "free", "uninitialized", "zeroed", "aligned"];
    let mut seen_kinds = BTreeSet::new();
    for kind in &snapshot.alloc_kind {
        if !valid_alloc_kinds.contains(&kind.as_str()) || !seen_kinds.insert(kind.as_str()) {
            return Err(format!("{where_}: invalid/duplicate alloc kind '{kind}'"));
        }
    }
    let mut returned = 0usize;
    for (expected, formal) in snapshot.formals.iter().enumerate() {
        if formal.index != expected {
            return Err(format!("{where_}: formal index {} != declaration position {expected}", formal.index));
        }
        if formal.returned {
            returned += 1;
        }
        if (formal.nofree
            || formal.nocapture
            || formal.readnone
            || formal.readonly
            || formal.writeonly
            || formal.allocptr)
            && !formal.pointer_typed
        {
            return Err(format!("{where_}: pointer effect attached to non-pointer formal {expected}"));
        }
    }
    if returned > 1 {
        return Err(format!("{where_}: returned appears on more than one formal"));
    }
    if let Some(alloc_size) = snapshot.alloc_size.as_ref() {
        if alloc_size.element_size_arg >= snapshot.formals.len() {
            return Err(format!("{where_}: alloc_size element_size_arg out of range"));
        }
        if alloc_size
            .num_elements_arg
            .is_some_and(|index| index >= snapshot.formals.len())
        {
            return Err(format!("{where_}: alloc_size num_elements_arg out of range"));
        }
    }
    Ok(())
}

fn validate_efx1_effect_artifact(
    artifact: &crate::structs::LlvmMemoryEffectsArtifactV1,
) -> Result<(), String> {
    if artifact.schema != "llvm_memory_effects_v1"
        || artifact.llvm_version != "16.0.4"
        || artifact.explicit_basis != "llvm16_explicit_input_ir_v1"
        || artifact.tli_basis != "llvm16_tli_libfunc_attrs_v1"
    {
        return Err(format!(
            "unsupported EFX1 artifact header: schema={} llvm={} explicit_basis={} tli_basis={}",
            artifact.schema, artifact.llvm_version, artifact.explicit_basis, artifact.tli_basis
        ));
    }
    if artifact.modules.is_empty() {
        return Err("EFX1 artifact contains no modules".into());
    }
    for (mi, module) in artifact.modules.iter().enumerate() {
        if module.input.is_empty() || !module.input_ir_verified || !module.tli_clone_verified {
            return Err(format!("modules[{mi}]: missing input or LLVM verifier certificate"));
        }
        let mut names = BTreeSet::new();
        for (fi, record) in module.functions.iter().enumerate() {
            let where_ = format!("modules[{mi}].functions[{fi}]({})", record.name);
            if record.name.is_empty() || !names.insert(record.name.as_str()) {
                return Err(format!("{where_}: missing/duplicate function name"));
            }
            if record.origin_explicit != "explicit_input_ir"
                || record.origin_inferred != "llvm_tli_inferred"
            {
                return Err(format!("{where_}: invalid provenance origin"));
            }
            if record.tli_recognized != record.tli_libfunc.as_ref().is_some_and(|name| !name.is_empty()) {
                return Err(format!("{where_}: tli_recognized/tli_libfunc mismatch"));
            }
            validate_efx1_snapshot(&record.explicit, &format!("{where_}.explicit"))?;
            validate_efx1_snapshot(&record.tli_inferred, &format!("{where_}.tli_inferred"))?;
            let structural_delta = record.explicit != record.tli_inferred;
            if record.tli_changed != structural_delta {
                return Err(format!("{where_}: tli_changed disagrees with structural delta"));
            }
            if record.tli_changed
                && (!record.tli_recognized
                    || !record.is_declaration
                    || record.explicit.nobuiltin
                    || record.explicit.optnone)
            {
                return Err(format!("{where_}: inadmissible TLI-inferred mutation"));
            }
        }
        if module.callsites_explicit.len() != module.callsites_tli_inferred.len() {
            return Err(format!("modules[{mi}]: TLI clone changed callsite cardinality"));
        }
        for (ci, (before, after)) in module
            .callsites_explicit
            .iter()
            .zip(&module.callsites_tli_inferred)
            .enumerate()
        {
            if before.caller != after.caller
                || before.ordinal != after.ordinal
                || before.direct != after.direct
                || before.callee != after.callee
            {
                return Err(format!("modules[{mi}].callsites[{ci}]: TLI clone changed callsite identity"));
            }
            for access in [
                before.effective_memory.argmem.as_str(),
                before.effective_memory.inaccessiblemem.as_str(),
                before.effective_memory.other.as_str(),
                after.effective_memory.argmem.as_str(),
                after.effective_memory.inaccessiblemem.as_str(),
                after.effective_memory.other.as_str(),
            ] {
                if !efx1_valid_memory_access(access) {
                    return Err(format!("modules[{mi}].callsites[{ci}]: invalid memory access '{access}'"));
                }
            }
        }
    }
    Ok(())
}

fn validate_svf_solved_points_to_artifact(
    artifact: &crate::structs::SvfSolvedPointsToArtifactV1,
) -> Result<(), String> {
    if artifact.schema != "svf_solved_points_to_v1"
        || artifact.analysis != "AndersenWaveDiff"
        || artifact.semantics != "may"
        || artifact.formal_mapping_schema != "svf_formal_arg_index_v1"
    {
        return Err("invalid solved Andersen points-to artifact header".into());
    }
    let mut functions = BTreeSet::new();
    for function in &artifact.functions {
        if function.function.is_empty() || !functions.insert(function.function.as_str()) {
            return Err("missing/duplicate function in solved points-to artifact".into());
        }
        let mut var_ids = BTreeSet::new();
        for (expected, formal) in function.formals.iter().enumerate() {
            if formal.formal_index != expected {
                return Err(format!(
                    "{}: formal index {} != declaration position {expected}",
                    function.function, formal.formal_index
                ));
            }
            if !var_ids.insert(formal.svf_var_id) {
                return Err(format!("{}: duplicate formal SVF VarID", function.function));
            }
            if !formal.points_to.windows(2).all(|w| w[0] < w[1]) {
                return Err(format!("{} formal {expected}: points-to set is not sorted unique", function.function));
            }
        }
    }
    Ok(())
}

/// Cross-check the per-function positional certificate embedded in each final
/// ICFG against the solved Andersen artifact.  Both are producer evidence from
/// the same run; disagreement is a producer-integrity error, not uncertainty.
fn validate_svf_formal_certificate_consistency(
    functions: &HashMap<String, LlvmFunction>,
    artifact: &crate::structs::SvfSolvedPointsToArtifactV1,
) -> Result<(), String> {
    for record in &artifact.functions {
        let Some(function) = functions.get(&record.function) else {
            // Some body-backed helper functions may have no materialized ICFG
            // nodes in the current exporter.  There is nothing to correlate in
            // CREMA for those functions, so absence is not itself an error.
            continue;
        };

        if function.formal_param_mapping_schema.as_deref()
            != Some("svf_formal_arg_index_v1")
        {
            return Err(format!(
                "{}: final ICFG lacks svf_formal_arg_index_v1 certificate",
                record.function
            ));
        }

        let expected = record
            .formals
            .iter()
            .map(|formal| formal.svf_var_id)
            .collect::<Vec<_>>();
        if function.formal_param_var_ids != expected {
            return Err(format!(
                "{}: final ICFG formal VarIDs {:?} disagree with solved-PTA certificate {:?}",
                record.function,
                function.formal_param_var_ids,
                expected
            ));
        }
    }
    Ok(())
}

pub fn load_all_llvm_json(dir: &str) -> Result<LlvmRepresentation, Box<dyn Error>> {
    let mut combined_functions: HashMap<String, LlvmFunction> = HashMap::new();
    let mut combined_global_edges: Vec<LlvmEdge> = Vec::new();
    
    let mut entries = read_dir(dir)?.collect::<Result<Vec<_>, _>>()?;
    entries.sort_by_key(|entry| entry.file_name());
    for entry in entries {
        let path = entry.path();
        if path.is_file() {
            if let Some(fname) = path.file_name().and_then(|f| f.to_str()) {
                if fname.ends_with("_A_FINAL_ICFG.json") {
                    println!("Loading LLVM JSON file: {}", fname);
                    let file_path = path.to_str().unwrap();
                    let representation = parse_llvm_json(file_path)?;
                    for (func_name, llvm_function) in representation.functions {
                        combined_functions
                            .entry(func_name.clone())
                            .and_modify(|existing_function| {
                                existing_function.nodes.extend(llvm_function.nodes.clone());
                                if existing_function.formal_param_var_ids.is_empty() {
                                    existing_function.formal_param_var_ids =
                                        llvm_function.formal_param_var_ids.clone();
                                    existing_function.formal_param_mapping_schema =
                                        llvm_function.formal_param_mapping_schema.clone();
                                }
                            })
                            .or_insert(llvm_function);
                    }
                    combined_global_edges.extend(representation.global_edges);
                }
            }
        }
    }
    
    combined_global_edges.sort_by(|a, b| {
        a.source.cmp(&b.source)
            .then(a.destination.cmp(&b.destination))
            .then(a.edge_type.cmp(&b.edge_type))
    });
    combined_global_edges.dedup();

    let effects_path = std::path::Path::new(dir).join("LLVM_MEMORY_EFFECTS_V1.json");
    let llvm_memory_effects = if effects_path.is_file() {
        let text = std::fs::read_to_string(&effects_path)?;
        let artifact: crate::structs::LlvmMemoryEffectsArtifactV1 = serde_json::from_str(&text)?;
        validate_efx1_effect_artifact(&artifact)
            .map_err(|e| format!("invalid EFX1 artifact {}: {e}", effects_path.display()))?;
        Some(artifact)
    } else {
        None
    };

    let pts_path = std::path::Path::new(dir).join("SVF_SOLVED_POINTS_TO_V1.json");
    let svf_solved_points_to = if pts_path.is_file() {
        let text = std::fs::read_to_string(&pts_path)?;
        let artifact: crate::structs::SvfSolvedPointsToArtifactV1 = serde_json::from_str(&text)?;
        validate_svf_solved_points_to_artifact(&artifact)
            .map_err(|e| format!("invalid solved PTA artifact {}: {e}", pts_path.display()))?;
        validate_svf_formal_certificate_consistency(&combined_functions, &artifact)
            .map_err(|e| format!("inconsistent SVF positional certificate {}: {e}", pts_path.display()))?;
        Some(artifact)
    } else {
        None
    };
    
    Ok(LlvmRepresentation {
        functions: combined_functions,
        global_edges: combined_global_edges,
        llvm_memory_effects,
        svf_solved_points_to,
    })
}

pub fn parse_llvm_json(file_path: &str) -> Result<LlvmRepresentation, Box<dyn Error>> {
    let mut file = File::open(file_path)?;
    let mut contents = String::new();
    file.read_to_string(&mut contents)?;
    let llvm_json: LlvmJson = serde_json::from_str(&contents)?;
    let formal_param_var_ids = llvm_json.formal_param_var_ids.clone();
    let formal_param_mapping_schema = llvm_json.formal_param_mapping_schema.clone();
    
    let mut functions: HashMap<String, LlvmFunction> = HashMap::new();
    
    for node in llvm_json.nodes.into_iter() {
        if let Some(func_name) = node.function_name.clone() {
            functions
                .entry(func_name.clone())
                .and_modify(|func| {
                    func.nodes.push(node.clone());
                })
                .or_insert_with(|| LlvmFunction {
                    function_name: func_name,
                    nodes: vec![node],
                    formal_param_var_ids: formal_param_var_ids.clone(),
                    formal_param_mapping_schema: formal_param_mapping_schema.clone(),
                });
        }
    }
    
    let mut global_edges = llvm_json.edges;
    global_edges.sort_by(|a, b| a.source.cmp(&b.source).then(a.destination.cmp(&b.destination)));
    global_edges.dedup();
    
    Ok(LlvmRepresentation {
        functions,
        global_edges,
        llvm_memory_effects: None,
        svf_solved_points_to: None,
    })
}

#[cfg(test)]
mod phase6k_callee_resolution_tests {
    use super::*;

    fn empty_functions(names: &[&str]) -> BTreeMap<String, Vec<MirBasicBlock>> {
        names.iter().map(|name| ((*name).to_string(), Vec::new())).collect()
    }

    #[test]
    fn a3_external_mir_boundary_keeps_sysroot_behind_summaries() {
        for name in [
            "std",
            "core",
            "alloc",
            "proc_macro",
            "test",
            "panic_unwind",
            "panic_abort",
            "unwind",
            "compiler_builtins",
        ] {
            assert!(a3_is_sysroot_crate_name(name), "expected sysroot crate: {name}");
        }
    }

    #[test]
    fn a3_external_mir_boundary_allows_application_dependencies() {
        for name in ["aligned_box", "serde", "my_dependency"] {
            assert!(!a3_is_sysroot_crate_name(name), "unexpected sysroot classification: {name}");
        }
    }

    #[test]
    fn bodyless_constructor_summary_requires_capability_and_typed_ctor() {
        assert!(a3_bodyless_constructor_summary_allowed(true, true));
        assert!(!a3_bodyless_constructor_summary_allowed(false, true));
        assert!(!a3_bodyless_constructor_summary_allowed(true, false));
    }

    #[test]
    fn generic_pretty_print_resolves_by_canonical_def_path() {
        let functions = empty_functions(&["MyStruct::new"]);
        assert_eq!(
            resolve_local_callee(
                "MyStruct::new::<[u8; 3]>",
                &Some("MyStruct::new".into()),
                &functions,
            ),
            Some("MyStruct::new".into())
        );
    }

    #[test]
    fn higher_order_carrier_does_not_execute_callback_at_constructor_callsite() {
        let functions = empty_functions(&["main::{closure#0}"]);
        assert_eq!(
            resolve_direct_closure_callee(
                "Iterator::map::<_, {closure@x}>",
                &Some("core::iter::traits::iterator::Iterator::map".into()),
                &["main::{closure#0}".into()],
                &functions,
            ),
            None
        );
    }

    #[test]
    fn result_map_err_producer_evidence_is_conditional_once() {
        let evidence = RustHigherOrderCallEvidence {
            kind: RustHigherOrderCallEvidenceKind::ResultMapErr,
            callee_def_path: "core::result::Result::<T, E>::map_err".to_string(),
            owner_def_path: "core::result::Result".to_string(),
            callback_argument_indices: vec![1],
        };
        assert_eq!(
            producer_certified_higher_order_semantics(Some(&evidence)),
            Some(HigherOrderCallSemantics::ConditionalCallbackOnce)
        );
    }

    #[test]
    fn higher_order_standard_library_semantics_are_classified_structurally() {
        let callbacks = vec!["main::{closure#0}".to_string()];
        for path in [
            "std::iter::Iterator::map",
            "std::iter::Iterator::filter",
        ] {
            assert_eq!(
                higher_order_call_semantics(Some(path), &callbacks, None),
                Some(HigherOrderCallSemantics::LazyCarrier)
            );
        }
        for path in [
            "std::iter::Iterator::collect",
            "std::iter::Iterator::product",
            "std::iter::Iterator::for_each",
        ] {
            assert_eq!(
                higher_order_call_semantics(Some(path), &callbacks, None),
                Some(HigherOrderCallSemantics::RepeatedCallbacks)
            );
        }
        assert_eq!(
            higher_order_call_semantics(Some("std::thread::spawn"), &callbacks, None),
            Some(HigherOrderCallSemantics::SpawnMayOnce)
        );
        assert_eq!(
            higher_order_call_semantics(Some("third_party::register_callback"), &callbacks, None),
            Some(HigherOrderCallSemantics::Unknown)
        );
    }

    #[test]
    fn producer_certified_option_family_maps_to_conditional_once() {
        for kind in [
            RustHigherOrderCallEvidenceKind::OptionMap,
            RustHigherOrderCallEvidenceKind::OptionMapOr,
            RustHigherOrderCallEvidenceKind::OptionMapOrElse,
            RustHigherOrderCallEvidenceKind::OptionAndThen,
            RustHigherOrderCallEvidenceKind::OptionFilter,
            RustHigherOrderCallEvidenceKind::OptionInspect,
            RustHigherOrderCallEvidenceKind::OptionOrElse,
            RustHigherOrderCallEvidenceKind::OptionUnwrapOrElse,
            RustHigherOrderCallEvidenceKind::OptionOkOrElse,
            RustHigherOrderCallEvidenceKind::OptionIsSomeAnd,
            RustHigherOrderCallEvidenceKind::OptionIsNoneOr,
        ] {
            let evidence = RustHigherOrderCallEvidence {
                kind,
                callee_def_path: "audit-only".into(),
                owner_def_path: "core::option::Option".into(),
                callback_argument_indices: vec![1],
            };
            assert_eq!(
                producer_certified_higher_order_semantics(Some(&evidence)),
                Some(HigherOrderCallSemantics::ConditionalCallbackOnce)
            );
        }
        assert_eq!(producer_certified_higher_order_semantics(None), None);
    }

    #[test]
    fn certified_higher_order_without_callback_identity_fails_closed() {
        let evidence = RustHigherOrderCallEvidence {
            kind: RustHigherOrderCallEvidenceKind::OptionMap,
            callee_def_path: "core::option::{impl#0}::map".into(),
            owner_def_path: "core::option::Option".into(),
            callback_argument_indices: vec![1],
        };
        assert_eq!(
            higher_order_call_semantics(Some("audit-only"), &[], Some(&evidence)),
            Some(HigherOrderCallSemantics::Unknown)
        );
    }

    #[test]
    fn higher_order_repeated_callbacks_loop_but_spawn_returns_to_continuation() {
        assert_eq!(
            higher_order_callback_return_node(
                HigherOrderCallSemantics::RepeatedCallbacks,
                "rust::main::bb7",
                "rust::main::bb8",
            ),
            "rust::main::bb7"
        );
        assert_eq!(
            higher_order_callback_return_node(
                HigherOrderCallSemantics::SpawnMayOnce,
                "rust::main::bb7",
                "rust::main::bb8",
            ),
            "rust::main::bb8"
        );
    }

    #[test]
    fn higher_order_callback_targets_are_local_sorted_and_deduplicated() {
        let functions = empty_functions(&[
            "main::{closure#0}",
            "main::{closure#1}",
        ]);
        let got = local_higher_order_callbacks(
            &[
                "main::{closure#1}".into(),
                "missing::{closure#0}".into(),
                "main::{closure#0}".into(),
                "main::{closure#1}".into(),
            ],
            &functions,
        );
        assert_eq!(
            got,
            vec![
                "main::{closure#0}".to_string(),
                "main::{closure#1}".to_string(),
            ]
        );
    }

    #[test]
    fn concrete_instance_targets_form_sorted_deduplicated_union() {
        let functions = empty_functions(&["impl_a::new", "impl_b::new", "Trait::new"]);
        let got = resolved_local_targets(
            "<T as Trait>::new",
            &Some("Trait::new".into()),
            &[],
            &["impl_b::new".into(), "impl_a::new".into(), "impl_b::new".into()],
            true,
            &functions,
        );
        assert_eq!(
            got,
            vec![("impl_a::new".into(), false), ("impl_b::new".into(), false)]
        );
    }

    #[test]
    fn observed_instance_dispatch_does_not_fallback_to_generic_trait_item() {
        let functions = empty_functions(&["Trait::new"]);
        let got = resolved_local_targets(
            "<T as Trait>::new",
            &Some("Trait::new".into()),
            &[],
            &[],
            true,
            &functions,
        );
        assert!(got.is_empty());
    }

    #[test]
    fn direct_fn_once_call_resolves_exact_single_callback() {
        let functions = empty_functions(&["main::{closure#0}", "main::{closure#1}"]);
        assert_eq!(
            resolve_direct_closure_callee(
                "<main::{closure#1} as std::ops::FnOnce<()>>::call_once",
                &Some("core::ops::function::FnOnce::call_once".into()),
                &["main::{closure#1}".into()],
                &functions,
            ),
            Some("main::{closure#1}".into())
        );
    }

    #[test]
    fn unwind_terminate_destination_is_materialized_as_terminal_node() {
        let mut nodes = vec![(
            "rust::main::bb0".to_string(),
            GlobalICFGNode::Mir(MirBasicBlock {
                block_id: 0,
                statements: vec![],
                terminator: None,
            }),
        )];
        let edges = vec![IcfgEdge {
            source: "rust::main::bb0".into(),
            destination: "rust::main::terminate".into(),
            label: Some("Call unwind".into()),
            source_label: None,
            destination_label: None,
        }];

        materialize_terminal_nodes(&mut nodes, &edges);
        assert!(matches!(
            nodes.iter().find(|(id, _)| id == "rust::main::terminate").map(|(_, n)| n),
            Some(GlobalICFGNode::Terminal(TerminalNode { reason })) if reason == "unwind_terminate"
        ));
        assert!(validate_closed_edge_domain(&nodes, &edges).is_ok());
    }

    #[test]
    fn unresolved_tail_call_destination_is_materialized_and_labeled_fail_closed() {
        let mut nodes = vec![(
            "rust::main::bb0".to_string(),
            GlobalICFGNode::Mir(MirBasicBlock {
                block_id: 0,
                statements: vec![],
                terminator: None,
            }),
        )];
        let edges = vec![IcfgEdge {
            source: "rust::main::bb0".into(),
            destination: "rust::main::bb0::unresolved_tail_call".into(),
            label: Some("UNRESOLVED_TAIL_CALL: caller-pop return-address semantics not modeled".into()),
            source_label: None,
            destination_label: None,
        }];

        materialize_terminal_nodes(&mut nodes, &edges);
        assert!(matches!(
            nodes.iter().find(|(id, _)| id.ends_with("::unresolved_tail_call")).map(|(_, n)| n),
            Some(GlobalICFGNode::Terminal(TerminalNode { reason })) if reason == "unresolved_tail_call"
        ));
        assert!(edges[0]
            .label
            .as_deref()
            .is_some_and(|label| label.starts_with("UNRESOLVED_")));
        assert!(validate_closed_edge_domain(&nodes, &edges).is_ok());
    }

    #[test]
    fn canonical_edge_domain_rejects_nonterminal_dangling_destination() {
        let nodes = vec![(
            "rust::main::bb0".to_string(),
            GlobalICFGNode::Mir(MirBasicBlock {
                block_id: 0,
                statements: vec![],
                terminator: None,
            }),
        )];
        let edges = vec![IcfgEdge {
            source: "rust::main::bb0".into(),
            destination: "rust::main::missing".into(),
            label: None,
            source_label: None,
            destination_label: None,
        }];
        assert!(validate_closed_edge_domain(&nodes, &edges).is_err());
    }
}

#[cfg(test)]
mod phase5_ffi_bridge_tests {
    use super::{
        svf_certified_formal_param_var_ids, svf_first_formal_param_var_id,
        svf_function_return_var_id, validate_svf_formal_certificate_consistency,
        LlvmFunction, LlvmJsonNode, SvfStatement,
    };
    use crate::structs::{
        SvfFormalPointsToV1, SvfFunctionPointsToV1, SvfSolvedPointsToArtifactV1,
    };
    use std::collections::HashMap;

    fn stmt(
        stmt_type: &str,
        lhs: Option<usize>,
        rhs: Option<usize>,
        operands: Option<Vec<usize>>,
    ) -> SvfStatement {
        SvfStatement {
            stmt_id: 1,
            stmt_type: stmt_type.to_string(),
            stmt_info: String::new(),
            edge_id: None,
            pta_edge: None,
            lhs_var_id: lhs,
            rhs_var_id: rhs,
            res_var_id: None,
            operand_var_ids: operands,
            operand_vars: None,
            call_inst: None,
            is_conditional: None,
            condition_var_id: None,
            successors: None,
        }
    }

    fn node(kind: &str, statements: Vec<SvfStatement>) -> LlvmJsonNode {
        LlvmJsonNode {
            node_id: 1,
            node_type: false,
            info: String::new(),
            node_kind_string: kind.to_string(),
            node_kind: 0,
            node_source_loc: String::new(),
            function_name: Some("f".to_string()),
            basic_block: None,
            basic_block_name: None,
            basic_block_info: None,
            svf_statements: statements,
            incoming_edges: Vec::new(),
            outgoing_edges: Vec::new(),
        }
    }

    fn function(nodes: Vec<LlvmJsonNode>) -> LlvmFunction {
        LlvmFunction {
            function_name: "f".to_string(),
            nodes,
            formal_param_var_ids: Vec::new(),
            formal_param_mapping_schema: None,
        }
    }

    #[test]
    fn ffi_formal_parameter_is_store_rhs_not_alloca_object() {
        let f = function(vec![node(
            "FunEntryBlock",
            vec![
                stmt("AddrStmt", Some(8), Some(9), None),
                stmt("StoreStmt", Some(8), Some(7), None),
            ],
        )]);

        assert_eq!(svf_first_formal_param_var_id(&f), Some(7));
    }

    #[test]
    fn ffi_formal_bridge_is_deliberately_first_store_only() {
        let f = function(vec![node(
            "FunEntryBlock",
            vec![
                stmt("AddrStmt", Some(8), Some(80), None),
                stmt("AddrStmt", Some(10), Some(100), None),
                stmt("StoreStmt", Some(8), Some(7), None),
                stmt("StoreStmt", Some(10), Some(9), None),
            ],
        )]);

        // Phase 5 supports only the first relevant formal bridge. A later phase
        // must derive argument-index -> formal-VarID mapping explicitly.
        assert_eq!(svf_first_formal_param_var_id(&f), Some(7));
    }

    #[test]
    fn ffi_formal_parameter_accepts_real_svf_shape_with_empty_funentry() {
        let f = function(vec![
            node("FunEntryBlock", vec![]),
            node("IntraBlock", vec![stmt("AddrStmt", Some(37), Some(38), None)]),
            node("IntraBlock", vec![stmt("StoreStmt", Some(37), Some(36), None)]),
        ]);

        // Real c_free_i32 output observed in the focus corpus:
        //   Var37 = alloca ptr
        //   StoreStmt: [Var37 <-- Var36]
        assert_eq!(svf_first_formal_param_var_id(&f), Some(36));
    }

    #[test]
    fn bmulti_certified_formals_preserve_declared_argument_order() {
        let mut f = function(vec![node("FunEntryBlock", vec![])]);
        f.formal_param_var_ids = vec![7, 9, 11];
        f.formal_param_mapping_schema = Some("svf_formal_arg_index_v1".into());

        assert_eq!(
            svf_certified_formal_param_var_ids(&f, 3),
            Some(&[7, 9, 11][..])
        );
    }

    #[test]
    fn bmulti_partial_or_wrong_arity_certificate_fails_closed() {
        let mut f = function(vec![node(
            "FunEntryBlock",
            vec![
                stmt("AddrStmt", Some(8), Some(80), None),
                stmt("StoreStmt", Some(8), Some(7), None),
            ],
        )]);
        f.formal_param_var_ids = vec![7, 9];
        f.formal_param_mapping_schema = Some("svf_formal_arg_index_v1".into());

        assert_eq!(svf_certified_formal_param_var_ids(&f, 3), None);
        // Legacy compatibility remains first-formal only; no position 1 guess.
        assert_eq!(svf_first_formal_param_var_id(&f), Some(7));

        f.formal_param_var_ids = vec![7, 9, 11];
        f.formal_param_mapping_schema = None;
        assert_eq!(svf_certified_formal_param_var_ids(&f, 3), None);
        f.formal_param_mapping_schema = Some("unknown_mapping_v0".into());
        assert_eq!(svf_certified_formal_param_var_ids(&f, 3), None);

        f.formal_param_mapping_schema = Some("svf_formal_arg_index_v1".into());
        f.formal_param_var_ids = vec![7, 7, 11];
        assert_eq!(svf_certified_formal_param_var_ids(&f, 3), None);
    }

    #[test]
    fn solved_pta_and_final_icfg_formal_certificates_must_match() {
        let mut f = function(vec![node("FunEntryBlock", vec![])]);
        f.formal_param_var_ids = vec![7, 9];
        f.formal_param_mapping_schema = Some("svf_formal_arg_index_v1".into());
        let functions = HashMap::from([("f".to_string(), f)]);
        let artifact = SvfSolvedPointsToArtifactV1 {
            schema: "svf_solved_points_to_v1".into(),
            analysis: "AndersenWaveDiff".into(),
            semantics: "may".into(),
            formal_mapping_schema: "svf_formal_arg_index_v1".into(),
            functions: vec![SvfFunctionPointsToV1 {
                function: "f".into(),
                formals: vec![
                    SvfFormalPointsToV1 {
                        formal_index: 0,
                        svf_var_id: 7,
                        points_to: Vec::new(),
                    },
                    SvfFormalPointsToV1 {
                        formal_index: 1,
                        svf_var_id: 9,
                        points_to: Vec::new(),
                    },
                ],
            }],
        };

        validate_svf_formal_certificate_consistency(&functions, &artifact).unwrap();
    }

    #[test]
    fn solved_pta_and_final_icfg_formal_disagreement_is_rejected() {
        let mut f = function(vec![node("FunEntryBlock", vec![])]);
        f.formal_param_var_ids = vec![7, 8];
        f.formal_param_mapping_schema = Some("svf_formal_arg_index_v1".into());
        let functions = HashMap::from([("f".to_string(), f)]);
        let artifact = SvfSolvedPointsToArtifactV1 {
            schema: "svf_solved_points_to_v1".into(),
            analysis: "AndersenWaveDiff".into(),
            semantics: "may".into(),
            formal_mapping_schema: "svf_formal_arg_index_v1".into(),
            functions: vec![SvfFunctionPointsToV1 {
                function: "f".into(),
                formals: vec![
                    SvfFormalPointsToV1 {
                        formal_index: 0,
                        svf_var_id: 7,
                        points_to: Vec::new(),
                    },
                    SvfFormalPointsToV1 {
                        formal_index: 1,
                        svf_var_id: 9,
                        points_to: Vec::new(),
                    },
                ],
            }],
        };

        let error = validate_svf_formal_certificate_consistency(&functions, &artifact).unwrap_err();
        assert!(error.contains("disagree"), "{error}");
    }

    #[test]
    fn solved_pta_requires_final_icfg_mapping_schema_when_function_is_loaded() {
        let f = function(vec![node("FunEntryBlock", vec![])]);
        let functions = HashMap::from([("f".to_string(), f)]);
        let artifact = SvfSolvedPointsToArtifactV1 {
            schema: "svf_solved_points_to_v1".into(),
            analysis: "AndersenWaveDiff".into(),
            semantics: "may".into(),
            formal_mapping_schema: "svf_formal_arg_index_v1".into(),
            functions: vec![SvfFunctionPointsToV1 {
                function: "f".into(),
                formals: vec![],
            }],
        };

        let error = validate_svf_formal_certificate_consistency(&functions, &artifact).unwrap_err();
        assert!(error.contains("lacks svf_formal_arg_index_v1"), "{error}");
    }

    #[test]
    fn ffi_return_value_is_funexit_phi_lhs() {
        let exit = node(
            "FunExitBlock",
            vec![stmt("PhiStmt", Some(6), None, Some(vec![30]))],
        );

        assert_eq!(svf_function_return_var_id(&exit), Some(6));
    }

    #[test]
    fn ffi_return_value_accepts_legacy_svf_phi_schema() {
        // This is the schema emitted by the pre-Phase-5 SVF exporter:
        // Phi result in `res_var_id`, incoming values in `operand_vars`.
        let raw = r#"{
            "node_id": 2,
            "node_type": false,
            "info": "",
            "node_kind_string": "FunExitBlock",
            "node_kind": 0,
            "node_source_loc": "",
            "function_name": "c_alloc",
            "basic_block": null,
            "basic_block_name": null,
            "basic_block_info": null,
            "svf_statements": [{
                "stmt_id": 1,
                "stmt_type": "PhiStmt",
                "stmt_info": "PhiStmt: [Var6 <-- ([Var30, ICFGNode20],)]",
                "edge_id": null,
                "pta_edge": true,
                "res_var_id": 6,
                "operand_vars": [{"op_var_id": 30, "icfg_node": 20}],
                "call_inst": null,
                "is_conditional": null,
                "condition_var_id": null,
                "successors": null
            }],
            "incoming_edges": [],
            "outgoing_edges": []
        }"#;

        let exit: LlvmJsonNode = serde_json::from_str(raw).unwrap();
        assert_eq!(svf_function_return_var_id(&exit), Some(6));
        assert_eq!(
            exit.svf_statements[0].normalized_operand_var_ids(),
            vec![30]
        );
    }
    #[test]
    fn ffi_return_bridge_does_not_guess_non_phi_lhs() {
        let exit = node(
            "FunExitBlock",
            vec![stmt("CopyStmt", Some(77), Some(30), None)],
        );

        assert_eq!(svf_function_return_var_id(&exit), None);
    }

}

#[cfg(test)]
mod dg2_body_provider_tests {
    use super::*;
    #[test]
    fn dg2_generated_provider_uses_instance_mir() {
        assert_eq!(Dep1BodyProvider::CompilerGeneratedInstanceMir.query(), "instance_mir");
        assert_eq!(Dep1BodyProvider::CompilerGeneratedInstanceMir.name(), "compiler_generated_instance_mir");
    }
    #[test]
    fn dg2_item_provider_remains_optimized_mir() {
        assert_eq!(Dep1BodyProvider::ItemMir.query(), "optimized_mir");
        assert_eq!(Dep1BodyProvider::ItemMir.name(), "item_mir");
    }
    #[test]
    fn dg2_drop_key_is_instance_and_kind_exact() {
        assert_ne!(dep1_drop_key("caller",3,"glue-A"),dep1_drop_key("caller",3,"glue-B"));
        assert_ne!(dep1_drop_key("caller",3,"glue-A"),dep1_call_key("caller",3,"glue-A"));
        assert_ne!(dep1_drop_key("caller",3,"glue-A"),dep1_drop_key("other-caller",3,"glue-A"));
    }
    #[test]
    fn dg2_mir_availability_does_not_override_sysroot_scope() {
        assert_eq!(dep1_classify_resolved_body_status(false,"sysroot_out_of_scope",||true),"out_of_scope");
    }
}

#[cfg(test)]
mod a3_dep1_reuse_tests {
    use super::*;
    fn body() -> serde_json::Value { serde_json::json!({"instance_id":"native-T1", "definition_id":"native-definition", "body_status":"represented_body", "body_provider_kind":"item_mir", "package_id":"exact-PackageId"}) }
    fn request() -> serde_json::Value { serde_json::json!({"request_kind":"mir_call", "caller_instance_id":"native-caller", "basic_block":2,"instance_id":"native-T1", "definition_id":"native-definition"}) }
    fn call() -> serde_json::Value { serde_json::json!({"caller_instance_id":"native-caller", "basic_block":2,"resolved_instance_id":"native-T1", "body_status":"represented_body", "call_key":"exact-call-key"}) }
    #[test] fn r10_reuses_exact_native_instance_and_activation() {
        let mut r=request();a3_dep1_certify_request(&mut r,&[body()],&[call()]).unwrap();
        assert_eq!(r["call_key"],"exact-call-key");assert_eq!(r["lifecycle_body_source"],"dep1_authoritative_body");
    }
    #[test] fn r10_same_definition_other_generic_instance_is_not_overlap() {
        let mut r=request();r["instance_id"]=serde_json::json!("native-T2");
        assert!(a3_dep1_certify_request(&mut r,&[body()],&[call()]).unwrap_err().contains("RESIDUAL_DEP1_ACQUISITION_GAP"));
    }
    #[test] fn r10_definition_only_callback_request_cannot_reuse_body() {
        let mut r=serde_json::json!({"definition_id":"native-definition","request_kind":"callback"});
        assert!(a3_dep1_certify_request(&mut r,&[body()],&[call()]).unwrap_err().contains("lacks concrete Instance"));
    }
    #[test] fn r10_required_missing_body_fails_closed() {
        assert!(a3_dep1_certify_request(&mut request(),&[],&[call()]).is_err());
    }
    #[test] fn r10_wrong_callsite_is_not_activation_overlap() {
        let mut r=request();r["basic_block"]=serde_json::json!(3);
        assert!(a3_dep1_certify_request(&mut r,&[body()],&[call()]).is_err());
    }
    #[test] fn r10_out_of_scope_body_is_not_promoted_by_mir_availability() {
        let mut b=body();b["body_status"]=serde_json::json!("out_of_scope");b["mir_available"]=serde_json::json!(true);
        assert!(a3_dep1_certify_request(&mut request(),&[b],&[call()]).is_err());
    }
}

#[cfg(test)]
mod a3_dep1_scope_tests {
    use super::*;
    #[test] fn r10_known_out_of_scope_destructor_remains_information_only() {
        let mut request=serde_json::json!({"instance_id":"sysroot-native","definition_id":"sysroot-definition","request_kind":"mir_drop_user_destructor_information"});
        let leaf=serde_json::json!({"resolved_instance_id":"sysroot-native","resolved_definition_id":"sysroot-definition","body_status":"out_of_scope","scope_reason":"sysroot_out_of_scope"});
        a3_dep1_certify_request(&mut request,&[],&[leaf]).unwrap();
        assert_eq!(request["classification"],"A3_ONLY_OUT_OF_SCOPE_INFORMATION");
        assert_eq!(request["program_body_imported"],false);
    }
}

#[cfg(test)]
mod certified_switch_successor_tests {
    use super::exported_switch_successors;

    fn dynamic_targets() -> Vec<String> {
        vec!["(0, bb_false)".to_string(), "(1, bb_true)".to_string()]
    }

    #[test]
    fn certified_constant_false_exports_only_false_successor() {
        let targets = dynamic_targets();
        let otherwise = "bb_otherwise".to_string();
        let resolved = "bb_false".to_string();
        assert_eq!(
            exported_switch_successors(&targets, Some(&otherwise), Some(&resolved)),
            vec![("bb_false".to_string(), "SwitchInt constant target")],
        );
    }

    #[test]
    fn certified_constant_true_exports_only_true_successor() {
        let targets = dynamic_targets();
        let otherwise = "bb_otherwise".to_string();
        let resolved = "bb_true".to_string();
        assert_eq!(
            exported_switch_successors(&targets, Some(&otherwise), Some(&resolved)),
            vec![("bb_true".to_string(), "SwitchInt constant target")],
        );
    }

    #[test]
    fn dynamic_switch_preserves_every_successor() {
        let targets = dynamic_targets();
        let otherwise = "bb_otherwise".to_string();
        assert_eq!(
            exported_switch_successors(&targets, Some(&otherwise), None),
            vec![
                ("bb_false".to_string(), "SwitchInt target"),
                ("bb_true".to_string(), "SwitchInt target"),
                ("bb_otherwise".to_string(), "SwitchInt otherwise"),
            ],
        );
    }
}

#[cfg(test)]
mod legacy_callback_acquisition_tests {
    use super::a3_legacy_callback_body_acquisition_allowed;

    #[test]
    fn def_id_only_callback_is_rejected_without_aborting_dep1_export() {
        let error = a3_legacy_callback_body_acquisition_allowed(true)
            .expect_err("DEP1 must not select an Instance from DefId-only evidence");
        assert!(error.contains("lacks concrete Instance certificate"));
    }

    #[test]
    fn legacy_non_dep1_body_worklist_remains_available() {
        assert!(a3_legacy_callback_body_acquisition_allowed(false).is_ok());
    }
}

#[cfg(test)]
#[test]
fn rc_uncertainty_recognizes_typed_standard_apis_only() {
    struct Check {
        observed: BTreeMap<String, Vec<Option<RustRcUncertainty>>>,
        drop: Option<RustRcUncertainty>,
    }

    impl Callbacks for Check {
        fn after_analysis<'tcx>(
            &mut self,
            _: &rustc_interface::interface::Compiler,
            queries: &'tcx Queries<'tcx>,
        ) -> rustc_driver::Compilation {
            queries.global_ctxt().unwrap().enter(|tcx| {
                for owner in tcx.hir().body_owners() {
                    let def_id = owner.to_def_id();
                    let name = tcx.def_path_str(def_id);
                    if !matches!(name.as_str(), "standard_new" | "standard_make_mut" | "lookalike") {
                        continue;
                    }
                    let body = tcx.optimized_mir(def_id);
                    for block in body.basic_blocks.iter() {
                        let TerminatorKind::Call { func, args, .. } = &block.terminator().kind else { continue; };
                        let TyKind::FnDef(callee, _) = *func.ty(&body.local_decls, tcx).kind() else { continue; };
                        let arg_ty = args.first().map(|arg| arg.node.ty(&body.local_decls, tcx));
                        self.observed.entry(name.clone()).or_default().push(rust_rc_uncertainty(callee, arg_ty, tcx));
                    }
                    if name == "standard_make_mut" {
                        let TyKind::Ref(_, payload, _) = body.local_decls[Local::from_usize(1)].ty.kind() else {
                            panic!("expected an Rc reference");
                        };
                        let glue = ty::Instance::resolve_drop_in_place(tcx, *payload);
                        let glue_body = tcx.instance_mir(glue.def);
                        self.drop = glue_body.basic_blocks.iter().find_map(|block| {
                            let TerminatorKind::Call { func, args, .. } = &block.terminator().kind else {
                                return None;
                            };
                            let TyKind::FnDef(callee, _) = *func.ty(&glue_body.local_decls, tcx).kind() else {
                                return None;
                            };
                            let arg_ty = args.first().map(|arg| arg.node.ty(&glue_body.local_decls, tcx));
                            rust_rc_uncertainty(callee, arg_ty, tcx)
                        });
                    }
                }
            });
            rustc_driver::Compilation::Stop
        }
    }

    let dir = std::env::temp_dir().join(format!("crema-rc-api-{}", std::process::id()));
    std::fs::create_dir(&dir).unwrap();
    let source = dir.join("probe.rs");
    std::fs::write(&source, r#"
use std::rc::Rc;
pub fn standard_new(value: Box<i32>) -> Rc<Box<i32>> { Rc::new(value) }
pub fn standard_make_mut(owner: &mut Rc<Box<i32>>) -> &mut Box<i32> { Rc::make_mut(owner) }
mod fake {
    pub struct Rc<T>(pub T);
    impl<T> Rc<T> {
        pub fn new(value: T) -> Self { Self(value) }
        pub fn make_mut(owner: &mut Self) -> &mut T { &mut owner.0 }
    }
}
pub fn lookalike(value: Box<i32>) -> i32 {
    let mut owner = fake::Rc::new(value);
    **fake::Rc::make_mut(&mut owner)
}
"#).unwrap();
    let sysroot = std::process::Command::new(std::env::var_os("RUSTC").unwrap_or_else(|| "rustc".into()))
        .args(["--print", "sysroot"]).output().unwrap();
    assert!(sysroot.status.success());
    let args = vec![
        "rustc".into(), source.to_string_lossy().into_owned(), "--crate-type=lib".into(),
        "--edition=2021".into(), "-Zmir-opt-level=0".into(), "--sysroot".into(),
        String::from_utf8(sysroot.stdout).unwrap().trim().into(), "--emit=metadata".into(),
        "-o".into(), dir.join("probe.rmeta").to_string_lossy().into_owned(),
    ];
    let mut check = Check { observed: BTreeMap::new(), drop: None };
    let result = rustc_driver::RunCompiler::new(&args, &mut check).run();
    std::fs::remove_dir_all(dir).unwrap();
    result.unwrap();
    assert!(check.observed["standard_new"].contains(&Some(RustRcUncertainty::New)));
    assert!(check.observed["standard_make_mut"].contains(&Some(RustRcUncertainty::MakeMut)));
    assert_eq!(check.observed["lookalike"], vec![None, None]);
    assert_eq!(check.drop, Some(RustRcUncertainty::Drop));
}
