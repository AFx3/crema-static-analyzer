//! Canonical Rust memory-event classification used by the abstract domain,
//! allocation identity analysis, and CQPL exporter.
//!
//! Scientific invariant: an operation is classified in one place only.  In
//! particular, ownership-preserving conversions such as `into_vec` are not
//! fresh allocation sites, while low-level allocation primitives such as
//! `exchange_malloc` are.

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum RustAllocationSemantics {
    None,
    /// A fresh backing allocation exists on every normal return represented by
    /// the call summary.
    Fresh,
    /// A fresh backing allocation may exist on normal return, but the result
    /// never acquires ownership of an input allocation.  This is used for
    /// constructors such as `String::from(&str)`: non-empty inputs allocate,
    /// while the empty-string representation may require no heap allocation.
    MayFresh,
    /// On a normal return the result may either own freshly allocated storage
    /// or reuse/consume storage supplied by an input value.  Identity therefore
    /// joins a fresh site with source identities; event semantics is MAY.
    MayFreshOrTransfer,
    /// Ownership/representation changes while the backing allocation identity
    /// is preserved.
    Transfer,
    /// `GlobalAlloc::realloc`-style conditional reallocation.  On a non-null
    /// return the old pointer is invalidated and the result is the only valid
    /// handle; on a null return the old allocation remains valid.  This is not
    /// a MUST-fresh allocation and therefore must not be collapsed into `Fresh`.
    ConditionalReallocation,
}

/// A represented-only call keeps its effects in the callee. A call with a
/// separate external dispatch alternative still has an opaque contribution.
pub(crate) fn opaque_rc_uncertainty(
    term: &crate::structs::MirTerminator,
    represented: bool,
) -> Option<crate::structs::RustRcUncertainty> {
    match term {
        crate::structs::MirTerminator::Call {
            rc_uncertainty,
            instance_dispatch_external,
            ..
        } if !represented || *instance_dispatch_external => *rc_uncertainty,
        _ => None,
    }
}

fn has_method(s: &str, method: &str) -> bool {
    let plain = format!("::{method}");
    s.ends_with(&plain) || s.contains(&format!("::{method}::<"))
}

pub fn is_exchange_malloc_call(s: &str) -> bool {
    s.contains("alloc::alloc::exchange_malloc")
        || s.contains("std::alloc::exchange_malloc")
}

pub fn is_into_vec_transfer_call(s: &str) -> bool {
    (s.contains("std::slice::<impl [") || s.contains("alloc::slice::<impl ["))
        && s.contains(">::into_vec::<")
}

fn is_box_new_call(s: &str) -> bool {
    (s.contains("std::boxed::Box::<") || s.contains("alloc::boxed::Box::<"))
        && has_method(s, "new")
}

fn is_raw_alloc_zeroed_call(s: &str) -> bool {
    s.contains("std::alloc::alloc_zeroed") || s.contains("alloc::alloc::alloc_zeroed")
}

fn is_raw_alloc_call(s: &str) -> bool {
    (s.contains("std::alloc::alloc") || s.contains("alloc::alloc::alloc"))
        && !is_raw_alloc_zeroed_call(s)
        && !s.contains("handle_alloc_error")
        && !s.contains("dealloc")
}

pub fn is_raw_realloc_call(s: &str) -> bool {
    s.contains("std::alloc::realloc") || s.contains("alloc::alloc::realloc")
}

const STRING_FROM_STR: &[&str] = &[
    "<std::string::String as std::convert::From<&str>>::from",
    "<alloc::string::String as core::convert::From<&str>>::from",
    "<alloc::string::String as std::convert::From<&str>>::from",
];

fn is_string_from_str(s: &str) -> bool {
    STRING_FROM_STR.iter().any(|name| s.contains(name))
}

#[derive(Clone, Copy, PartialEq, Eq, Debug)]
pub(crate) enum StringBufferCall {
    CopyFromStr,
    Borrow,
    StrPointer,
}

/// The generic trait DefPath does not identify a String implementation.
/// For trait calls require its exact implementation spelling as well.
pub(crate) fn string_buffer_call(term: &crate::structs::MirTerminator) -> Option<StringBufferCall> {
    use crate::structs::MirTerminator;
    let MirTerminator::Call { function_called, callee_def_path, arguments, .. } = term else {
        return None;
    };
    if arguments.len() != 1 {
        return None;
    }
    let spelling = function_called.as_str();
    let def = callee_def_path.as_deref();
    let agrees = |canonical: &str, alias: &str| def.is_none_or(|path| path == canonical || path == alias);
    if STRING_FROM_STR.contains(&spelling)
        && agrees("core::convert::From::from", "std::convert::From::from")
    {
        return Some(StringBufferCall::CopyFromStr);
    }
    let (owner, method) = spelling.rsplit_once("::")?;
    let is_string = |name| matches!(name, "std::string::String" | "alloc::string::String");
    if is_string(owner) && matches!(method, "as_str" | "as_mut_str")
        && (def.is_none() || def == Some(spelling) || def.is_some_and(|path| {
            path.rsplit_once("::").is_some_and(|(owner, name)| is_string(owner) && name == method)
        }))
    {
        return Some(StringBufferCall::Borrow);
    }
    if let Some((ty, trait_path)) = owner.strip_prefix('<').and_then(|owner| owner.strip_suffix('>'))
        .and_then(|owner| owner.split_once(" as "))
    {
        if is_string(ty) && match method {
            "deref" => matches!(trait_path, "std::ops::Deref" | "core::ops::Deref" | "core::ops::deref::Deref")
                && def.is_none_or(|path| matches!(path, "std::ops::Deref::deref" | "core::ops::Deref::deref" | "core::ops::deref::Deref::deref")),
            "deref_mut" => matches!(trait_path, "std::ops::DerefMut" | "core::ops::DerefMut" | "core::ops::deref::DerefMut")
                && def.is_none_or(|path| matches!(path, "std::ops::DerefMut::deref_mut" | "core::ops::DerefMut::deref_mut" | "core::ops::deref::DerefMut::deref_mut")),
            _ => false,
        } {
            return Some(StringBufferCall::Borrow);
        }
    }
    (owner == "core::str::<impl str>" && matches!(method, "as_ptr" | "as_mut_ptr")
        && def.is_none_or(|path| path == spelling)).then_some(StringBufferCall::StrPointer)
}

fn is_cstring_new(s: &str) -> bool {
    s.contains("CString") && has_method(s, "new")
}

fn is_cstring_from_cstr(s: &str) -> bool {
    s.contains("<std::ffi::CString as std::convert::From<&std::ffi::CStr>>::from")
        || s.contains("<alloc::ffi::c_str::CString as core::convert::From<&core::ffi::c_str::CStr>>::from")
}

pub fn rust_allocation_semantics(s: &str) -> RustAllocationSemantics {
    if is_into_vec_transfer_call(s) {
        return RustAllocationSemantics::Transfer;
    }

    if is_raw_realloc_call(s) {
        return RustAllocationSemantics::ConditionalReallocation;
    }

    if is_exchange_malloc_call(s)
        || is_box_new_call(s)
        || is_raw_alloc_call(s)
        || is_raw_alloc_zeroed_call(s)
        || is_cstring_from_cstr(s)
    {
        return RustAllocationSemantics::Fresh;
    }

    if is_string_from_str(s) {
        // `String::from(&str)` copies borrowed bytes into owned String storage.
        // The empty string may use the non-allocating empty Vec representation,
        // so this is MAY-fresh rather than MUST-fresh.  Crucially it is *not*
        // a transfer of the borrowed source allocation.
        return RustAllocationSemantics::MayFresh;
    }

    if is_cstring_new(s) {
        // CString::new<&str> necessarily creates owned CString storage on its
        // Ok path.  For generic Into<Vec<u8>> inputs, existing storage may be
        // reused; represent both alternatives as MAY identity information.
        if s.contains("::new::<&str>") {
            RustAllocationSemantics::Fresh
        } else {
            RustAllocationSemantics::MayFreshOrTransfer
        }
    } else {
        RustAllocationSemantics::None
    }
}

/// Whether a CQPL `alloc` MAY event is semantically justified at this call.
/// `Fresh`, `MayFresh`, and `MayFreshOrTransfer` qualify. `Transfer` and
/// `ConditionalReallocation` deliberately do not: `realloc` may return null
/// or reuse the existing allocation, so it is not a producer-certified fresh
/// allocation event even though identity analysis must model a fresh-success
/// alternative.
pub fn is_modeled_fresh_allocation(s: &str) -> bool {
    matches!(
        rust_allocation_semantics(s),
        RustAllocationSemantics::Fresh
            | RustAllocationSemantics::MayFresh
            | RustAllocationSemantics::MayFreshOrTransfer
    )
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn exchange_malloc_is_fresh() {
        assert_eq!(
            rust_allocation_semantics("alloc::alloc::exchange_malloc"),
            RustAllocationSemantics::Fresh
        );
    }

    #[test]
    fn into_vec_is_transfer_not_fresh() {
        let call = "std::slice::<impl [Numbers]>::into_vec::<std::alloc::Global>";
        assert_eq!(rust_allocation_semantics(call), RustAllocationSemantics::Transfer);
        assert!(!is_modeled_fresh_allocation(call));
    }

    #[test]
    fn cstring_generic_input_is_may_fresh_or_transfer() {
        assert_eq!(
            rust_allocation_semantics("std::ffi::CString::new::<Vec<u8>>"),
            RustAllocationSemantics::MayFreshOrTransfer
        );
    }

    #[test]
    fn string_from_str_is_may_fresh_without_source_transfer() {
        let call = "<std::string::String as std::convert::From<&str>>::from";
        assert_eq!(
            rust_allocation_semantics(call),
            RustAllocationSemantics::MayFresh
        );
        assert!(is_modeled_fresh_allocation(call));
    }

    #[test]
    fn raw_realloc_is_conditional_reallocation_not_fresh() {
        let call = "std::alloc::realloc";
        assert_eq!(
            rust_allocation_semantics(call),
            RustAllocationSemantics::ConditionalReallocation
        );
        assert!(!is_modeled_fresh_allocation(call));
    }
}
