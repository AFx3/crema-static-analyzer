use crate::ast::{LabelPredicate, MayPredicate, StructuralLabelKind};
use crate::truth::Truth;
use serde::{Deserialize, Serialize};
use std::collections::{BTreeMap, BTreeSet};

#[derive(Debug, Clone, Copy, PartialEq, Eq, Serialize, Deserialize)]
#[serde(rename_all = "SCREAMING_SNAKE_CASE")]
pub enum CellValue {
    Bottom,
    Boxtimes,
    Alloc,
    Freed,
    Mb,
    Immb,
    Mv,
    Top,
}

impl CellValue {
    /// Exact Phase-5 CellValue order:
    /// BOTTOM <= all; ALLOC <= MB/IMMB/MV; all <= TOP.
    pub fn leq(self, other: Self) -> bool {
        use CellValue::*;
        match (self, other) {
            (x, y) if x == y => true,
            (Bottom, _) => true,
            (_, Top) => true,
            (Alloc, Mb | Immb | Mv) => true,
            _ => false,
        }
    }
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
#[serde(rename_all = "lowercase")]
pub enum ProgramLanguage {
    Rust,
    C,
    Other,
}

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct ProgramVariable {
    /// Globally unique cross-language identifier used in CQPL environments.
    pub id: String,
    pub language: ProgramLanguage,
    #[serde(default)]
    pub display: Option<String>,
    #[serde(default)]
    pub function: Option<String>,
}

#[derive(Debug, Clone, Copy, PartialEq, Eq, Serialize, Deserialize)]
#[serde(rename_all = "lowercase")]
pub enum EventKind {
    Alloc,
    Drop,
    Read,
    Write,
    Use,
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
pub struct EventLabel {
    pub predicate: EventKind,
    pub variable: String,
}

#[derive(Debug, Clone, Copy, PartialEq, Eq, PartialOrd, Ord, Serialize, Deserialize)]
#[serde(rename_all = "snake_case")]
pub enum TypedEdgeFlow {
    Normal,
    Unwind,
}

#[derive(Debug, Clone, PartialEq, Eq, PartialOrd, Ord, Serialize, Deserialize)]
pub struct TypedEdgeRecord {
    pub source: String,
    pub destination: String,
    pub flow: TypedEdgeFlow,
    pub label: Option<String>,
    pub source_label: Option<String>,
    pub destination_label: Option<String>,
}

/// W1 diagnostic-only source grounding.  These records are parsed as a side
/// overlay so the historical AnnotatedNode serde boundary stays unchanged.
#[derive(Debug, Clone, PartialEq, Eq, PartialOrd, Ord, Serialize, Deserialize)]
pub struct ParsedSourceSpan {
    pub file: String,
    pub start_line: u32,
    pub start_column: u32,
    pub end_line: u32,
    pub end_column: u32,
}

#[derive(Debug, Clone, PartialEq, Eq, PartialOrd, Ord, Serialize, Deserialize)]
pub struct SourceAnchor {
    pub kind: String,
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub statement_index: Option<usize>,
    pub raw_span: String,
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub parsed_span: Option<ParsedSourceSpan>,
    pub basis: String,
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
pub struct AllocationEventSourceRecord {
    pub predicate: EventKind,
    pub allocation: String,
    pub certainty: AllocationEventCertainty,
    #[serde(default)]
    pub anchors: Vec<SourceAnchor>,
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
pub struct NodeSourceProvenance {
    pub language: String,
    #[serde(default)]
    pub anchors: Vec<SourceAnchor>,
    #[serde(default)]
    pub allocation_events: Vec<AllocationEventSourceRecord>,
}

pub type SourceProvenanceOverlay = BTreeMap<String, NodeSourceProvenance>;

#[derive(Debug, Clone, Copy, PartialEq, Eq, Serialize, Deserialize)]
#[serde(rename_all = "snake_case")]
pub enum AllocationEventCertainty {
    /// Schema-v2 allocation-event facts are derived only from MAY identity
    /// information.  A singleton abstract target is not a concrete MUST fact.
    MayAbstract,
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
pub struct AllocationContract {
    pub family: String,
    pub operation: String,
    pub language: String,
    /// allocation_contracts_v2 proof basis for deallocator contracts.
    /// The checker validates this closed vocabulary; it never derives family
    /// from diagnostic provenance strings.
    #[serde(default)]
    pub basis: Option<String>,
    #[serde(default)]
    pub owner_def_path: Option<String>,
    #[serde(default)]
    pub allocator_def_path: Option<String>,
    #[serde(default)]
    pub callee_def_path: Option<String>,
}

#[derive(Debug, Clone, Copy, PartialEq, Eq, Serialize, Deserialize)]
#[serde(rename_all = "snake_case")]
pub enum ExternalDeallocationEffectStatus {
    CertifiedAbsent,
    ObservedMayDeallocate,
    Unresolved,
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
pub struct ExternalDeallocationEffectRecord {
    pub node: String,
    pub callee: String,
    pub status: ExternalDeallocationEffectStatus,
    pub basis: String,
    #[serde(default)]
    pub corroborating_bases: Vec<String>,
}


#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
pub struct ExternalFormalMemoryEffectRecord {
    pub node: String,
    pub callee: String,
    pub semantic_class: String,
    pub formal_index: usize,
    pub access: String,
    pub event_variable: String,
    pub actual_variable: String,
    #[serde(default)]
    pub size_argument_index: Option<usize>,
    #[serde(default)]
    pub extent_kind: Option<ExternalMemoryExtentKind>,
    #[serde(default)]
    pub extent_argument_index: Option<usize>,
    pub basis: String,
    #[serde(default)]
    pub semantic_sources: Vec<String>,
}

#[derive(Debug, Clone, Copy, PartialEq, Eq, Serialize, Deserialize)]
#[serde(rename_all = "snake_case")]
pub enum ExternalMemoryExtentKind {
    BytesFromFormal,
    CStringUntilNul,
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
pub struct FfiArgumentIdentityRecord {
    pub node: String,
    pub callee: String,
    pub callsite: String,
    pub arg_index: usize,
    pub actual_variable: String,
    pub formal_variable: String,
    #[serde(default)]
    pub allocations: Vec<String>,
    pub certainty: String,
    pub basis: String,
    pub formal_mapping_basis: String,
    #[serde(default)]
    pub svf_may_points_to: Vec<usize>,
    #[serde(default)]
    pub svf_points_to_basis: Option<String>,
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize, Default)]
#[serde(deny_unknown_fields)]
pub struct LlvmMemoryAccessEvidenceV1 {
    pub argmem: String,
    pub inaccessiblemem: String,
    pub other: String,
    #[serde(default)]
    pub encoded: u32,
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize, Default)]
#[serde(deny_unknown_fields)]
pub struct LlvmFormalEffectsEvidenceV1 {
    pub index: usize,
    #[serde(default)] pub pointer_typed: bool,
    #[serde(default)] pub nofree: bool,
    #[serde(default)] pub nocapture: bool,
    #[serde(default)] pub returned: bool,
    #[serde(default)] pub readnone: bool,
    #[serde(default)] pub readonly: bool,
    #[serde(default)] pub writeonly: bool,
    #[serde(default)] pub allocptr: bool,
    #[serde(default)] pub allocalign: bool,
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
#[serde(deny_unknown_fields)]
pub struct LlvmAllocSizeEvidenceV1 {
    pub element_size_arg: usize,
    #[serde(default)]
    pub num_elements_arg: Option<usize>,
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize, Default)]
#[serde(deny_unknown_fields)]
pub struct LlvmFunctionEffectsEvidenceV1 {
    #[serde(default)] pub nofree: bool,
    #[serde(default)] pub nosync: bool,
    #[serde(default)] pub willreturn: bool,
    #[serde(default)] pub nobuiltin: bool,
    #[serde(default)] pub optnone: bool,
    #[serde(default)] pub memory_explicit: bool,
    pub memory: LlvmMemoryAccessEvidenceV1,
    #[serde(default)] pub alloc_kind: Vec<String>,
    #[serde(default)] pub alloc_family: Option<String>,
    #[serde(default)] pub return_noalias: bool,
    #[serde(default)] pub alloc_size: Option<LlvmAllocSizeEvidenceV1>,
    #[serde(default)] pub formals: Vec<LlvmFormalEffectsEvidenceV1>,
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize, Default)]
#[serde(deny_unknown_fields)]
pub struct LlvmFunctionEffectsRecordEvidenceV1 {
    pub name: String,
    pub is_declaration: bool,
    pub origin_explicit: String,
    pub explicit: LlvmFunctionEffectsEvidenceV1,
    #[serde(default)] pub tli_recognized: bool,
    #[serde(default)] pub tli_libfunc: Option<String>,
    pub origin_inferred: String,
    pub tli_inferred: LlvmFunctionEffectsEvidenceV1,
    #[serde(default)] pub tli_changed: bool,
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize, Default)]
#[serde(deny_unknown_fields)]
pub struct LlvmCallsiteEffectsEvidenceV1 {
    pub caller: String,
    pub ordinal: usize,
    pub direct: bool,
    #[serde(default)] pub callee: Option<String>,
    #[serde(default)] pub callsite_memory_explicit: bool,
    pub effective_memory: LlvmMemoryAccessEvidenceV1,
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize, Default)]
#[serde(deny_unknown_fields)]
pub struct LlvmEffectsModuleEvidenceV1 {
    pub input: String,
    pub target_triple: String,
    pub input_ir_verified: bool,
    pub tli_clone_verified: bool,
    #[serde(default)] pub functions: Vec<LlvmFunctionEffectsRecordEvidenceV1>,
    #[serde(default)] pub callsites_explicit: Vec<LlvmCallsiteEffectsEvidenceV1>,
    #[serde(default)] pub callsites_tli_inferred: Vec<LlvmCallsiteEffectsEvidenceV1>,
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize, Default)]
#[serde(deny_unknown_fields)]
pub struct LlvmMemoryEffectsEvidenceV1 {
    pub schema: String,
    pub llvm_version: String,
    pub explicit_basis: String,
    pub tli_basis: String,
    #[serde(default)] pub modules: Vec<LlvmEffectsModuleEvidenceV1>,
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize, Default)]
#[serde(deny_unknown_fields)]
pub struct SvfFormalPointsToEvidenceV1 {
    pub formal_index: usize,
    pub svf_var_id: usize,
    #[serde(default)] pub points_to: Vec<usize>,
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize, Default)]
#[serde(deny_unknown_fields)]
pub struct SvfFunctionPointsToEvidenceV1 {
    pub function: String,
    #[serde(default)] pub formals: Vec<SvfFormalPointsToEvidenceV1>,
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize, Default)]
#[serde(deny_unknown_fields)]
pub struct SvfSolvedPointsToEvidenceV1 {
    pub schema: String,
    pub analysis: String,
    pub semantics: String,
    pub formal_mapping_schema: String,
    #[serde(default)] pub functions: Vec<SvfFunctionPointsToEvidenceV1>,
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
pub struct AllocationEventLabel {
    pub predicate: EventKind,
    pub allocation: String,
    pub certainty: AllocationEventCertainty,
    #[serde(default)]
    pub deallocator_contract: Option<AllocationContract>,
}

/// Satellite panic/unwind lifecycle evidence keyed by AbstractAllocId.
///
/// Stage A3.7-v1 exports positive MAY facts only. Capability v2 adds an
/// explicit producer-coverage frontier: matching MAY evidence is `unk`;
/// absence is `ff` only under complete coverage and `unk` when unresolved.
/// `tt` remains unavailable for this MAY-only predicate.
#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
pub struct PanicLifecycleRecord {
    pub allocation: String,
    pub certainty: AllocationEventCertainty,
    #[serde(default)]
    pub may_own: bool,
    #[serde(default)]
    pub may_partial_drop: bool,
    #[serde(default)]
    pub may_stale_owner: bool,
    #[serde(default)]
    pub may_committed: bool,
    #[serde(default)]
    pub may_complete: bool,
}

impl PanicLifecycleRecord {
    pub fn may_repeat_drop(&self) -> bool {
        self.may_own && self.may_partial_drop && self.may_stale_owner
    }
}

#[derive(Debug, Clone, Copy, PartialEq, Eq, Serialize, Deserialize)]
#[serde(rename_all = "snake_case")]
pub enum PanicLifecycleCoverage {
    Complete,
    Unresolved,
}

#[derive(Debug, Clone, Default)]
pub struct PanicLifecycleOverlay {
    records: BTreeMap<String, Vec<PanicLifecycleRecord>>,
    coverage: BTreeMap<String, PanicLifecycleCoverage>,
}

impl std::ops::Deref for PanicLifecycleOverlay {
    type Target = BTreeMap<String, Vec<PanicLifecycleRecord>>;

    fn deref(&self) -> &Self::Target {
        &self.records
    }
}

impl std::ops::DerefMut for PanicLifecycleOverlay {
    fn deref_mut(&mut self) -> &mut Self::Target {
        &mut self.records
    }
}

impl<'a> IntoIterator for &'a PanicLifecycleOverlay {
    type Item = (&'a String, &'a Vec<PanicLifecycleRecord>);
    type IntoIter = std::collections::btree_map::Iter<'a, String, Vec<PanicLifecycleRecord>>;

    fn into_iter(self) -> Self::IntoIter {
        self.records.iter()
    }
}

impl PanicLifecycleOverlay {
    pub fn new() -> Self {
        Self::default()
    }

    pub fn coverage_at(&self, node_id: &str) -> Option<PanicLifecycleCoverage> {
        self.coverage.get(node_id).copied()
    }

    pub fn set_coverage(
        &mut self,
        node_id: impl Into<String>,
        coverage: PanicLifecycleCoverage,
    ) -> Option<PanicLifecycleCoverage> {
        self.coverage.insert(node_id.into(), coverage)
    }

    pub fn coverage_is_empty(&self) -> bool {
        self.coverage.is_empty()
    }
}

/// Parse node-local lifecycle records and, for capability v2, the explicit
/// producer coverage frontier without changing the frozen AnnotatedNode serde
/// boundary.
pub fn panic_lifecycle_overlay_from_json(root: &serde_json::Value) -> Result<PanicLifecycleOverlay, String> {
    let mut overlay = PanicLifecycleOverlay::new();
    let Some(nodes) = root.get("nodes").and_then(serde_json::Value::as_array) else {
        return Ok(overlay);
    };
    for (index, node) in nodes.iter().enumerate() {
        let Some(object) = node.as_object() else { continue; };
        let Some(node_id) = object.get("id").and_then(serde_json::Value::as_str) else { continue; };
        if let Some(raw_records) = object.get("panic_lifecycle") {
            let records: Vec<PanicLifecycleRecord> = serde_json::from_value(raw_records.clone())
                .map_err(|err| format!("invalid nodes[{index}].panic_lifecycle: {err}"))?;
            if overlay.insert(node_id.to_string(), records).is_some() {
                return Err(format!("duplicate node id '{node_id}' while parsing panic_lifecycle overlay"));
            }
        }
        if let Some(raw_coverage) = object.get("panic_lifecycle_coverage") {
            let coverage: PanicLifecycleCoverage = serde_json::from_value(raw_coverage.clone())
                .map_err(|err| format!("invalid nodes[{index}].panic_lifecycle_coverage: {err}"))?;
            if overlay.set_coverage(node_id.to_string(), coverage).is_some() {
                return Err(format!("duplicate node id '{node_id}' while parsing panic lifecycle coverage"));
            }
        }
    }
    Ok(overlay)
}

/// Diagnostic-only producer-certified callsite pairing, not a truth relation.
#[derive(Debug, Clone, PartialEq, Eq, PartialOrd, Ord, Serialize, Deserialize)]
#[serde(deny_unknown_fields)]
pub struct RustCallReturnRelationRecord {
    pub caller_function: String,
    pub call_node: String,
    pub dummy_call_node: String,
    pub callee_function: String,
    pub callee_entry_node: String,
    #[serde(default)]
    pub callee_return_nodes: Vec<String>,
    pub dummy_ret_node: String,
    pub continuation_node: String,
    pub basis: String,
    #[serde(default, skip_serializing_if = "Vec::is_empty")]
    pub resource_returns: Vec<ExactResourceReturn>,
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub return_destination: Option<String>,
}

#[derive(Debug, Clone, PartialEq, Eq, PartialOrd, Ord, Serialize, Deserialize)]
#[serde(deny_unknown_fields)]
pub struct ExactResourceReturn {
    pub return_node: String,
    pub destination_variable: String,
    pub fields: Vec<usize>,
    pub allocation: String,
}

pub type RustCallReturnRelationOverlay = Vec<RustCallReturnRelationRecord>;

fn validate_rust_call_return_relation_shape(records: &[RustCallReturnRelationRecord]) -> Result<(), String> {
    for record in records {
        if record.basis != "rust_call_metadata_v1" {
            return Err("rust_call_return_relations has unsupported basis".into());
        }
        if [&record.caller_function, &record.call_node, &record.dummy_call_node,
            &record.callee_function, &record.callee_entry_node, &record.dummy_ret_node,
            &record.continuation_node].into_iter().chain(record.callee_return_nodes.iter())
            .any(|s| s.trim().is_empty()) {
            return Err("rust_call_return_relations has an empty structural string".into());
        }
        if record.callee_return_nodes.windows(2).any(|pair| pair[0] >= pair[1]) {
            return Err("rust_call_return_relations callee_return_nodes must be sorted and unique".into());
        }
    }
    let key = |r: &RustCallReturnRelationRecord| (
        r.caller_function.clone(), r.call_node.clone(), r.dummy_call_node.clone(),
        r.callee_function.clone(), r.dummy_ret_node.clone(), r.continuation_node.clone(),
    );
    if records.windows(2).any(|pair| key(&pair[0]) > key(&pair[1])) {
        return Err("rust_call_return_relations records must be in producer canonical order".into());
    }
    Ok(())
}

/// Parse from the original JSON, leaving the core AnnotatedIcfg unchanged.
pub fn rust_call_return_relation_overlay_from_json(
    root: &serde_json::Value,
) -> Result<Option<RustCallReturnRelationOverlay>, String> {
    let Some(payload) = root.get("rust_call_return_relations") else { return Ok(None); };
    if !payload.is_array() {
        return Err("rust_call_return_relations must be an array".into());
    }
    let records: RustCallReturnRelationOverlay = serde_json::from_value(payload.clone())
        .map_err(|e| format!("invalid rust_call_return_relations: {e}"))?;
    validate_rust_call_return_relation_shape(&records)?;
    Ok(Some(records))
}

/// Diagnostic-only producer certificates; never copied into CqplTruthModel.
#[derive(Debug, Clone, PartialEq, Eq, PartialOrd, Ord, Serialize, Deserialize)]
#[serde(deny_unknown_fields)]
pub struct RustUnwindActivation {
    pub caller_function: String, pub call_node: String, pub dummy_call_node: String, pub callee_function: String,
}
impl RustCallReturnRelationRecord {
    pub fn unwind_activation(&self) -> RustUnwindActivation {
        RustUnwindActivation { caller_function:self.caller_function.clone(),call_node:self.call_node.clone(),
            dummy_call_node:self.dummy_call_node.clone(),callee_function:self.callee_function.clone() }
    }
}
#[derive(Debug, Clone, Copy, PartialEq, Eq, Serialize, Deserialize)]
#[serde(rename_all="snake_case")]
pub enum RustUnwindActivationKind { Direct, SynchronousCallback, DetachedCallback, Unresolved }
#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
#[serde(rename_all="snake_case")]
pub enum RustHigherOrderPolicy { LazyCarrier, RepeatedCallbacks, SpawnMayOnce, ConditionalCallbackOnce, Unknown }
#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
#[serde(tag="kind",rename_all="snake_case",deny_unknown_fields)]
pub enum RustUnwindSource { MirCall, MirDrop, HigherOrderPolicy { policy:RustHigherOrderPolicy }, ExecutionActivation { call_key:String }, MissingPolicy }
#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
#[serde(tag="kind",rename_all="snake_case",deny_unknown_fields)]
pub enum RustUnwindAction { Cleanup { target:String }, Continue, Terminate, Unreachable }
#[derive(Debug, Clone, Copy, PartialEq, Eq, Serialize, Deserialize)]
#[serde(rename_all="snake_case")]
pub enum RustUnwindSemantics { Cleanup, Continue, Terminate, Unreachable, CertifiedCallback, DetachedNoCallerUnwind, Unresolved }
#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
#[serde(rename_all="snake_case")]
pub enum RustUnwindReason { MissingCallbackPolicy, MissingCallbackUnwindEvidence, UnsupportedMirUnwindAction }
#[derive(Debug, Clone, PartialEq, Eq, PartialOrd, Ord, Serialize, Deserialize)]
#[serde(deny_unknown_fields)]
pub struct RustUnwindEdge { pub source_node:String, pub destination_node:String }
#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
#[serde(rename_all="snake_case")]
pub enum RustUnwindBasis { RustActivationUnwindMetadataV1 }
#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
#[serde(deny_unknown_fields)]
pub struct RustCallUnwindRelationRecord {
    pub caller_function:String, pub call_node:String, pub dummy_call_node:String,
    pub callee_function:String, pub callee_entry_node:String,
    pub activation_kind:RustUnwindActivationKind, pub activation_source:RustUnwindSource,
    pub unwind_semantics:RustUnwindSemantics,
    #[serde(default,skip_serializing_if="Option::is_none")] pub unwind_action:Option<RustUnwindAction>,
    #[serde(default,skip_serializing_if="Option::is_none")] pub unresolved_reason:Option<RustUnwindReason>,
    pub unwind_edges:Vec<RustUnwindEdge>, pub basis:RustUnwindBasis,
}
impl RustCallUnwindRelationRecord {
    pub fn activation(&self) -> RustUnwindActivation {
        RustUnwindActivation { caller_function:self.caller_function.clone(),call_node:self.call_node.clone(),
            dummy_call_node:self.dummy_call_node.clone(),callee_function:self.callee_function.clone() }
    }
}
pub type RustCallUnwindRelationOverlay=Vec<RustCallUnwindRelationRecord>;
#[derive(Debug, Clone, Copy, PartialEq, Eq, Serialize, Deserialize)]
#[serde(rename_all="snake_case")]
pub enum RustUnwindEdgeScope { IntraActivation, RustActivationBoundary, NonRust, Unresolved }
#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
#[serde(rename_all="snake_case")]
pub enum RustUnwindScopeBasis { RustActivationUnwindMetadataV1, CanonicalRustFunctionMembershipV1, NonRustUnwindScopeV1, UnresolvedUnwindScopeV1, ExecutionContextMembershipV1 }
#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
#[serde(deny_unknown_fields)]
pub struct RustUnwindEdgeScopeRecord {
    pub source_node:String, pub destination_node:String, pub scope:RustUnwindEdgeScope,
    // Actual F6B1.5 wire field is singular `activation`, containing a canonical list.
    #[serde(default,skip_serializing_if="Option::is_none")] pub activation:Option<Vec<RustUnwindActivation>>,
    pub basis:RustUnwindScopeBasis,
}
pub type RustUnwindEdgeScopeOverlay=Vec<RustUnwindEdgeScopeRecord>;
fn canonical_unwind_strings<'a>(values:impl IntoIterator<Item=&'a String>) -> Result<(),String> {
    if values.into_iter().any(|s|s.trim().is_empty()) { Err("empty unwind structural string".into()) } else { Ok(()) }
}
pub fn rust_call_unwind_relation_overlay_from_json(root:&serde_json::Value) -> Result<Option<RustCallUnwindRelationOverlay>,String> {
    let Some(value)=root.get("rust_call_unwind_relations") else {return Ok(None)};
    let records:RustCallUnwindRelationOverlay=serde_json::from_value(value.clone()).map_err(|e|format!("invalid rust_call_unwind_relations: {e}"))?;
    for r in &records {
        canonical_unwind_strings([&r.caller_function,&r.call_node,&r.dummy_call_node,&r.callee_function,&r.callee_entry_node])?;
        for e in &r.unwind_edges {canonical_unwind_strings([&e.source_node,&e.destination_node])?;}
        if !r.unwind_edges.windows(2).all(|w|w[0]<w[1]) {return Err("noncanonical or duplicate unwind edge".into())}
        if let Some(RustUnwindAction::Cleanup{target})=&r.unwind_action {canonical_unwind_strings([target])?;}
        if let RustUnwindSource::ExecutionActivation{call_key}=&r.activation_source {canonical_unwind_strings([call_key])?;}
        let action_ok=match r.unwind_semantics {
            RustUnwindSemantics::Cleanup=>matches!(r.unwind_action,Some(RustUnwindAction::Cleanup{..})),
            RustUnwindSemantics::Continue=>r.unwind_action==Some(RustUnwindAction::Continue),
            RustUnwindSemantics::Terminate=>r.unwind_action==Some(RustUnwindAction::Terminate),
            RustUnwindSemantics::Unreachable=>r.unwind_action==Some(RustUnwindAction::Unreachable),
            RustUnwindSemantics::CertifiedCallback=>r.unwind_action.is_some(),
            RustUnwindSemantics::DetachedNoCallerUnwind|RustUnwindSemantics::Unresolved=>r.unwind_action.is_none(),
        };
        if !action_ok || (r.unwind_semantics==RustUnwindSemantics::Unresolved)!=r.unresolved_reason.is_some() {
            return Err("inconsistent unwind semantics/action/reason".into())
        }
        if matches!(r.unwind_semantics,RustUnwindSemantics::DetachedNoCallerUnwind|RustUnwindSemantics::Unresolved|RustUnwindSemantics::Unreachable)
            && !r.unwind_edges.is_empty() {return Err("non-continuing unwind semantics has concrete edges".into())}
        // Native F6B1 may certify an explicit terminal node for Terminate.
        if r.unwind_semantics==RustUnwindSemantics::Terminate && !r.unwind_edges.is_empty()
            && !matches!(r.activation_source,RustUnwindSource::ExecutionActivation{..}) {return Err("invented terminate continuation".into())}
    }
    if !records.windows(2).all(|w|w[0].activation()<w[1].activation()) {return Err("noncanonical or duplicate unwind activation".into())}
    Ok(Some(records))
}
pub fn rust_unwind_edge_scope_overlay_from_json(root:&serde_json::Value) -> Result<Option<RustUnwindEdgeScopeOverlay>,String> {
    let Some(value)=root.get("rust_unwind_edge_scopes") else {return Ok(None)};
    let records:RustUnwindEdgeScopeOverlay=serde_json::from_value(value.clone()).map_err(|e|format!("invalid rust_unwind_edge_scopes: {e}"))?;
    for r in &records {
        canonical_unwind_strings([&r.source_node,&r.destination_node])?;
        if r.scope==RustUnwindEdgeScope::RustActivationBoundary {
            let keys=r.activation.as_ref().ok_or("boundary missing activation list")?;
            if keys.is_empty() || !keys.windows(2).all(|w|w[0]<w[1]) {return Err("noncanonical or empty boundary activation list".into())}
            for k in keys {canonical_unwind_strings([&k.caller_function,&k.call_node,&k.dummy_call_node,&k.callee_function])?;}
        } else if r.activation.is_some() {return Err("non-boundary scope has activation".into())}
    }
    if !records.windows(2).all(|w|(&w[0].source_node,&w[0].destination_node)<(&w[1].source_node,&w[1].destination_node)) {return Err("noncanonical or duplicate scope edge".into())}
    Ok(Some(records))
}

/// Parse the A/R2 typed canonical edge payload without changing the frozen
/// AnnotatedIcfg serde struct used by legacy/unit-test constructors.
pub fn typed_edge_overlay_from_json(
    root: &serde_json::Value,
) -> Result<Option<Vec<TypedEdgeRecord>>, String> {
    let Some(raw_edges) = root.get("typed_edges") else {
        return Ok(None);
    };
    let edges: Vec<TypedEdgeRecord> = serde_json::from_value(raw_edges.clone())
        .map_err(|err| format!("invalid typed_edges payload: {err}"))?;
    Ok(Some(edges))
}

/// Parse W1 node-local source provenance without adding the field to the frozen
/// AnnotatedNode serde type used by legacy constructors/tests.
pub fn source_provenance_overlay_from_json(
    root: &serde_json::Value,
) -> Result<SourceProvenanceOverlay, String> {
    let mut overlay = SourceProvenanceOverlay::new();
    let Some(nodes) = root.get("nodes").and_then(serde_json::Value::as_array) else {
        return Ok(overlay);
    };
    for (index, node) in nodes.iter().enumerate() {
        let Some(object) = node.as_object() else { continue; };
        let Some(node_id) = object.get("id").and_then(serde_json::Value::as_str) else { continue; };
        let Some(raw) = object.get("source_provenance") else { continue; };
        let record: NodeSourceProvenance = serde_json::from_value(raw.clone())
            .map_err(|err| format!("invalid nodes[{index}].source_provenance: {err}"))?;
        if overlay.insert(node_id.to_string(), record).is_some() {
            return Err(format!("duplicate node id '{node_id}' while parsing source provenance"));
        }
    }
    Ok(overlay)
}

fn validate_source_anchor(anchor: &SourceAnchor, where_: &str) -> Result<(), String> {
    if anchor.raw_span.is_empty() {
        return Err(format!("{where_}.raw_span must be non-empty"));
    }
    match (anchor.kind.as_str(), anchor.basis.as_str(), anchor.statement_index) {
        ("mir_statement", "rustc_mir_source_info_v1", Some(_)) => {}
        ("mir_terminator", "rustc_mir_source_info_v1", None) => {}
        ("llvm_node", "svf_llvm_node_source_loc_v1", None) => {}
        _ => {
            return Err(format!(
                "{where_} has unsupported source anchor tuple kind='{}' basis='{}' statement_index={:?}",
                anchor.kind, anchor.basis, anchor.statement_index
            ));
        }
    }
    if let Some(span) = &anchor.parsed_span {
        if span.file.is_empty()
            || span.start_line == 0
            || span.start_column == 0
            || span.end_line == 0
            || span.end_column == 0
            || span.end_line < span.start_line
            || (span.end_line == span.start_line && span.end_column < span.start_column)
        {
            return Err(format!("{where_}.parsed_span is not a valid non-empty source interval"));
        }
        if anchor.basis != "rustc_mir_source_info_v1" {
            return Err(format!("{where_}.parsed_span is currently supported only for rustc MIR anchors"));
        }
    }
    Ok(())
}

fn validate_source_provenance_overlay(
    overlay: &SourceProvenanceOverlay,
    nodes: &BTreeMap<String, AnnotatedNode>,
    allocations: &BTreeMap<String, AbstractAllocation>,
) -> Result<(), String> {
    for node_id in nodes.keys() {
        if !overlay.contains_key(node_id) {
            return Err(format!(
                "artifact declares source_provenance_v1 but node '{node_id}' is missing source_provenance"
            ));
        }
    }
    for (node_id, provenance) in overlay {
        let node = nodes.get(node_id).ok_or_else(|| {
            format!("source_provenance_v1 references unknown node '{node_id}'")
        })?;
        if !matches!(provenance.language.as_str(), "rust" | "c" | "synthetic") {
            return Err(format!(
                "node '{node_id}' source_provenance has unsupported language '{}'",
                provenance.language
            ));
        }
        let mut node_anchors = BTreeSet::new();
        for (index, anchor) in provenance.anchors.iter().enumerate() {
            validate_source_anchor(anchor, &format!("nodes['{node_id}'].source_provenance.anchors[{index}]"))?;
            if !node_anchors.insert(anchor.clone()) {
                return Err(format!("node '{node_id}' source_provenance contains a duplicate anchor"));
            }
        }
        let mut event_keys = BTreeSet::new();
        for (index, record) in provenance.allocation_events.iter().enumerate() {
            if !allocations.contains_key(&record.allocation) {
                return Err(format!(
                    "node '{node_id}' source_provenance allocation_events[{index}] references undeclared allocation '{}'",
                    record.allocation
                ));
            }
            if record.certainty != AllocationEventCertainty::MayAbstract {
                return Err(format!(
                    "node '{node_id}' source_provenance allocation event must remain may_abstract"
                ));
            }
            if !node.allocation_labels.iter().any(|label| {
                label.allocation == record.allocation
                    && label.predicate == record.predicate
                    && label.certainty == record.certainty
            }) {
                return Err(format!(
                    "node '{node_id}' source_provenance event {:?}('{}') has no matching allocation_label",
                    record.predicate, record.allocation
                ));
            }
            let predicate_key = match record.predicate {
                EventKind::Alloc => "alloc",
                EventKind::Drop => "drop",
                EventKind::Read => "read",
                EventKind::Write => "write",
                EventKind::Use => "use",
            };
            if !event_keys.insert((predicate_key, record.allocation.clone())) {
                return Err(format!(
                    "node '{node_id}' source_provenance contains duplicate event provenance for {:?}('{}')",
                    record.predicate, record.allocation
                ));
            }
            let mut seen = BTreeSet::new();
            for (anchor_index, anchor) in record.anchors.iter().enumerate() {
                validate_source_anchor(
                    anchor,
                    &format!(
                        "nodes['{node_id}'].source_provenance.allocation_events[{index}].anchors[{anchor_index}]"
                    ),
                )?;
                if !seen.insert(anchor.clone()) {
                    return Err(format!(
                        "node '{node_id}' source_provenance event contains a duplicate anchor"
                    ));
                }
                if !node_anchors.contains(anchor) {
                    return Err(format!(
                        "node '{node_id}' source_provenance event anchor is not present in the node anchor set"
                    ));
                }
            }
        }
    }
    Ok(())
}

fn expected_typed_edge_flow(label: Option<&str>) -> TypedEdgeFlow {
    match label {
        Some("Call unwind")
        | Some("Drop unwind")
        | Some("Assert unwind")
        | Some("InlineAsm unwind")
        | Some("Rust unwind propagate")
        | Some("Rust drop unwind propagate")
        | Some("DYNAMIC_TRAIT_DROP_SUMMARY_UNWIND_V1")
        | Some("OPAQUE_HIGHER_ORDER_CALLBACK_SUMMARY_UNWIND_V1")
        | Some("DEP1 unwind exit -> matched caller cleanup") => TypedEdgeFlow::Unwind,
        _ => TypedEdgeFlow::Normal,
    }
}

fn validate_typed_edge_relation(
    edges: &[TypedEdgeRecord],
    nodes: &BTreeMap<String, AnnotatedNode>,
) -> Result<(), String> {
    let mut seen = BTreeSet::new();
    let mut projected: BTreeMap<String, BTreeSet<String>> = BTreeMap::new();
    for edge in edges {
        if edge.source.is_empty() || edge.destination.is_empty() {
            return Err("typed_edge_flow_v1 contains an empty edge endpoint".into());
        }
        if !nodes.contains_key(&edge.source) || !nodes.contains_key(&edge.destination) {
            return Err(format!(
                "typed_edge_flow_v1 edge '{}' -> '{}' is not closed over the node domain",
                edge.source, edge.destination
            ));
        }
        if !seen.insert(edge.clone()) {
            return Err(format!(
                "typed_edge_flow_v1 contains duplicate canonical edge '{}' -> '{}' ({:?})",
                edge.source, edge.destination, edge.flow
            ));
        }
        let expected = expected_typed_edge_flow(edge.label.as_deref());
        if edge.flow != expected {
            return Err(format!(
                "typed_edge_flow_v1 flow/label mismatch on '{}' -> '{}': label={:?} flow={:?} expected={:?}",
                edge.source, edge.destination, edge.label, edge.flow, expected
            ));
        }
        projected
            .entry(edge.source.clone())
            .or_default()
            .insert(edge.destination.clone());
    }

    for (node_id, node) in nodes {
        let legacy: BTreeSet<String> = node.successors.iter().cloned().collect();
        let typed = projected.get(node_id).cloned().unwrap_or_default();
        if legacy != typed {
            return Err(format!(
                "typed_edge_flow_v1 projection mismatch at '{node_id}': successors={legacy:?} typed={typed:?}"
            ));
        }
    }
    Ok(())
}

#[derive(Debug, Clone, Copy, PartialEq, Eq, Serialize, Deserialize)]
#[serde(rename_all = "snake_case")]
pub enum AllocationDispositionKind {
    BoxIntoRaw,
    BoxFromRaw,
    BoxLeak,
    // Pin the versioned wire vocabulary explicitly. Serde supports per-variant
    // rename attributes (<https://serde.rs/variant-attrs.html>); do not let
    // Rust identifier case-conversion define an artifact protocol.
    #[serde(rename = "cstring_into_raw")]
    CStringIntoRaw,
    #[serde(rename = "cstring_from_raw")]
    CStringFromRaw,
    MemForgetOwnedBox,
    RawPointerDropNoop,
    ReturnEscape,
    MayDeallocate,
}

#[derive(Debug, Clone, Copy, PartialEq, Eq, Serialize, Deserialize)]
#[serde(rename_all = "snake_case")]
pub enum AllocationObligationEffect {
    PreserveManualObligation,
    RestoreRaiiObligation,
    PreservePersistentObligation,
    PreserveUnreclaimedObligation,
    NoPointeeLifecycleEffect,
    MayEscapeToCaller,
    MayDischarge,
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
pub struct AllocationDispositionRecord {
    pub allocation: String,
    pub kind: AllocationDispositionKind,
    pub certainty: AllocationEventCertainty,
    pub obligation_effect: AllocationObligationEffect,
    pub basis: String,
    #[serde(default)]
    pub source_variable: Option<String>,
    #[serde(default)]
    pub target_variable: Option<String>,
    #[serde(default)]
    pub callee_def_path: Option<String>,
}

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct AbstractAllocation {
    pub id: String,
    #[serde(default)]
    pub display: Option<String>,
    #[serde(default)]
    pub site: Option<serde_json::Value>,
    #[serde(default)]
    pub context: Vec<String>,
    /// Present when `allocation_contracts_v1` is declared by the artifact.
    #[serde(default)]
    pub allocator_contract: Option<AllocationContract>,
}

#[derive(Debug, Clone, Default, PartialEq, Eq, Serialize, Deserialize)]
pub struct IdentityPointsToRecord {
    pub variable: String,
    #[serde(default)]
    pub allocations: Vec<String>,
}

#[derive(Debug, Clone, Default, PartialEq, Eq, Serialize, Deserialize)]
pub struct NodeIdentityAnnotation {
    #[serde(default, skip_serializing_if = "Vec::is_empty")]
    pub uncertain_resource_effects: Vec<String>,
    #[serde(default, skip_serializing_if = "Vec::is_empty")]
    pub place_points_to: Vec<serde_json::Value>,
    #[serde(default)]
    pub access_bases: Vec<IdentityPointsToRecord>,
    #[serde(default)]
    pub points_to: Vec<IdentityPointsToRecord>,
    // Stack-reference records are exported for auditability by CREMA v2 but
    // are not needed by the checker after allocation_labels are materialized.
    #[serde(default)]
    pub stack_refs: Vec<serde_json::Value>,
}

#[derive(Debug, Clone, PartialEq, Eq, PartialOrd, Ord, Serialize, Deserialize)]
pub struct OpaqueMemoryEffectRecord {
    pub node: String,
    pub effect: String,
    pub basis: String,
}

pub type OpaqueMemoryEffectOverlay = Vec<OpaqueMemoryEffectRecord>;

pub const PROJECTED_STORE_UNCERTAINTY_CAPABILITY: &str = "projected_store_uncertainty_v1";

#[derive(Debug, Clone, Deserialize)]
#[serde(deny_unknown_fields)]
pub struct ProjectedStoreUncertainty {
    node: String,
    top_default: bool,
    post_identity_incomplete: bool,
    event_identity_incomplete: bool,
    event_kinds: Vec<EventKind>,
    allocation_drop_possible: bool,
}

impl ProjectedStoreUncertainty {
    fn valid(&self) -> bool {
        !self.node.is_empty()
            && (self.top_default || self.post_identity_incomplete || self.event_identity_incomplete)
            && (!self.allocation_drop_possible || self.event_kinds.contains(&EventKind::Drop))
            && self.event_kinds.iter().enumerate().all(|(index, event)| !self.event_kinds[..index].contains(event))
    }

    fn may_have_event(&self, predicate: LabelPredicate) -> bool {
        self.event_kinds.iter().any(|kind| match predicate {
            LabelPredicate::Alloc => *kind == EventKind::Alloc,
            LabelPredicate::Drop | LabelPredicate::AllocatorMismatch => *kind == EventKind::Drop,
            LabelPredicate::Read => *kind == EventKind::Read,
            LabelPredicate::Write => *kind == EventKind::Write,
            LabelPredicate::Use => matches!(kind, EventKind::Use | EventKind::Read | EventKind::Write),
        })
    }

    fn may_have_unbound_allocation_event(&self, predicate: LabelPredicate) -> bool {
        // A store cannot create a fresh origin. Modeled allocation events
        // must still have their producer-certified catalog binding.
        self.event_identity_incomplete && match predicate {
            LabelPredicate::Alloc => false,
            LabelPredicate::Drop | LabelPredicate::AllocatorMismatch => self.allocation_drop_possible,
            _ => self.may_have_event(predicate),
        }
    }

    fn state_only(&self, node: &str) -> Option<Self> {
        (self.top_default || self.post_identity_incomplete).then(|| Self {
            node: node.to_string(),
            top_default: self.top_default,
            post_identity_incomplete: self.post_identity_incomplete,
            event_identity_incomplete: false,
            event_kinds: Vec::new(),
            allocation_drop_possible: false,
        })
    }
}

/// Schema-v3 program-variable labels are the producer's syntactic label
/// relation. Allocation-event subject coverage is a separate relation.
fn syntactic_variable_label(
    node: &AnnotatedNode,
    variable: &str,
    predicate: LabelPredicate,
) -> Truth {
    let exact = node.labels.iter().any(|label| label.variable == variable
        && match predicate {
            LabelPredicate::Alloc => label.predicate == EventKind::Alloc,
            LabelPredicate::Drop => label.predicate == EventKind::Drop,
            LabelPredicate::Read => label.predicate == EventKind::Read,
            LabelPredicate::Write => label.predicate == EventKind::Write,
            LabelPredicate::Use => matches!(label.predicate, EventKind::Read | EventKind::Write),
            LabelPredicate::AllocatorMismatch => false,
        });
    if exact {
        Truth::True
    } else {
        Truth::False
    }
}

pub fn projected_store_uncertainty_from_json(
    root: &serde_json::Value,
) -> Result<Option<Vec<ProjectedStoreUncertainty>>, String> {
    let version = root.get("schema_version").and_then(serde_json::Value::as_u64);
    let required = root.get("capabilities").and_then(serde_json::Value::as_array)
        .is_some_and(|caps| caps.iter().any(|cap| cap.as_str() == Some(PROJECTED_STORE_UNCERTAINTY_CAPABILITY)));
    let payload = root.get("projected_store_uncertainty");
    if required != payload.is_some() || required != (version == Some(3)) {
        return Err("schema v3 requires projected_store_uncertainty_v1 and its payload; legacy schemas forbid both".into());
    }
    let Some(payload) = payload else { return Ok(None); };
    let records: Vec<ProjectedStoreUncertainty> = serde_json::from_value(payload.clone())
        .map_err(|error| format!("invalid projected-store uncertainty payload: {error}"))?;
    Ok(Some(records))
}

fn supported_opaque_memory_effect_basis(basis: &str) -> bool {
    matches!(basis,
        "rust_dyn_trait_drop_vtable_summary_v1"
            | "rust_higher_order_callback_opaque_summary_v1")
}

fn supported_opaque_synthetic_allocation_label(label: &str) -> bool {
    matches!(label,
        "opaque_dynamic_trait_drop_allocation_v1"
            | "opaque_higher_order_callback_allocation_v1")
}

pub fn opaque_memory_effect_overlay_from_json(
    root: &serde_json::Value,
) -> Result<Option<OpaqueMemoryEffectOverlay>, String> {
    let Some(raw) = root.get("opaque_memory_effects") else { return Ok(None); };
    let records: OpaqueMemoryEffectOverlay = serde_json::from_value(raw.clone())
        .map_err(|err| format!("invalid opaque_memory_effects payload: {err}"))?;
    if records.is_empty() {
        return Err("opaque_memory_effects must be nonempty when present".into());
    }
    let mut seen = BTreeSet::new();
    for record in &records {
        if record.node.is_empty()
            || record.effect != "may_read_write_allocate_deallocate"
            || !supported_opaque_memory_effect_basis(&record.basis)
            || !seen.insert(record.node.clone())
        {
            return Err("invalid or duplicate opaque_memory_effect_v1 record".into());
        }
    }
    Ok(Some(records))
}

#[derive(Debug, Clone, PartialEq, Eq, PartialOrd, Ord, Serialize, Deserialize)]
pub struct AllocationExistenceGuardRecord {
    pub allocation: String,
    pub producer_call_node: String,
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub producer_call_canonical_node: Option<String>,
    pub predicate_call_node: String,
    pub switch_node: String,
    pub tested_variable: String,
    pub predicate_result_variable: String,
    pub null_successor: String,
    pub non_null_successor: String,
    pub callee_def_path: String,
    pub allocation_return_basis: String,
    pub basis: String,
}

/// AGE1 read-only proof overlay.  This evidence is intentionally absent from
/// `CqplTruthModel`; it may orient an already-UNKNOWN diagnostic but cannot
/// change temporal truth.
pub type AllocationExistenceGuardOverlay = Vec<AllocationExistenceGuardRecord>;

pub fn allocation_existence_guard_overlay_from_json(
    root: &serde_json::Value,
) -> Result<Option<AllocationExistenceGuardOverlay>, String> {
    let Some(raw) = root.get("allocation_existence_guards") else {
        return Ok(None);
    };
    let records: AllocationExistenceGuardOverlay = serde_json::from_value(raw.clone())
        .map_err(|err| format!("invalid allocation_existence_guards payload: {err}"))?;
    Ok(Some(records))
}

#[derive(Debug, Clone, PartialEq, Eq, PartialOrd, Ord, Serialize, Deserialize)]
pub struct ReallocationBoundaryRecord {
    pub node: String,
    pub source_allocation: String,
    pub source_variable: String,
    pub result_variable: String,
    pub family: String,
    pub operation: String,
    pub certainty: String,
    pub status: String,
    pub basis: String,
    #[serde(default = "unknown_reallocation_size_semantics")]
    pub size_semantics: String,
}

fn unknown_reallocation_size_semantics() -> String { "unknown".into() }

/// RBF1 diagnostic-only unresolved conditional reallocation boundary. This
/// evidence is intentionally absent from `CqplTruthModel`.
pub type ReallocationBoundaryOverlay = Vec<ReallocationBoundaryRecord>;

pub fn reallocation_boundary_overlay_from_json(
    root: &serde_json::Value,
) -> Result<Option<ReallocationBoundaryOverlay>, String> {
    let Some(raw) = root.get("reallocation_boundaries") else {
        return Ok(None);
    };
    let records: ReallocationBoundaryOverlay = serde_json::from_value(raw.clone())
        .map_err(|err| format!("invalid reallocation_boundaries payload: {err}"))?;
    Ok(Some(records))
}

fn allocation_return_basis_matches_site(
    basis: &str,
    site_node: &str,
    producer_call_node: &str,
    producer_canonical_node: &str,
) -> bool {
    match basis {
        // Rust-side bodyless allocator sites are materialized in the
        // execution-node namespace once context-explicit ICFG is active.
        "rust_foreign_decl_c_malloc_contract_v1" => site_node == producer_call_node,
        // SVF sites remain LLVM node IDs suffixed by the canonical Rust
        // boundary, so the canonical namespace is correct for this basis.
        "svf_single_source_c_allocator_return_v1" => {
            site_node.starts_with("llvm::")
                && site_node.ends_with(&format!("::{producer_canonical_node}"))
        }
        _ => false,
    }
}

fn producer_certified_rn1_source_for_reallocation_boundary(
    record: &ReallocationBoundaryRecord,
    allocation: &AbstractAllocation,
    guards: &[AllocationExistenceGuardRecord],
) -> bool {
    let Some(contract) = allocation.allocator_contract.as_ref() else {
        return false;
    };
    if contract.family != "c_malloc"
        || contract.operation != "realloc"
        || contract.language != "c"
    {
        return false;
    }
    let Some(site) = allocation.site.as_ref() else {
        return false;
    };
    if site.get("kind").and_then(serde_json::Value::as_str) != Some("c_call")
        || site.get("allocator").and_then(serde_json::Value::as_str) != Some("realloc")
    {
        return false;
    }
    let Some(site_node) = site.get("node_id").and_then(serde_json::Value::as_str) else {
        return false;
    };

    guards.iter().any(|guard| {
        guard.allocation == record.source_allocation
            // AllocationSiteId::c_call is serialized in the execution-node
            // namespace once context-explicit ICFG is active.  Compare like
            // with like: execution site to producer_call_node.  The optional
            // canonical node is provenance for the exec->canonical mapping,
            // not the identity of the allocation site itself.
            && allocation_return_basis_matches_site(
                &guard.allocation_return_basis,
                site_node,
                &guard.producer_call_node,
                guard.producer_call_canonical_node.as_deref().unwrap_or(&guard.producer_call_node),
            )
            && guard.tested_variable == record.source_variable
            && guard.non_null_successor == record.node
            && guard.allocation_return_basis == "rust_foreign_decl_c_malloc_contract_v1"
            && guard.basis == "rust_raw_pointer_is_null_switch_v1"
    })
}

fn validate_reallocation_boundaries(
    records: &[ReallocationBoundaryRecord],
    variables: &BTreeMap<String, ProgramVariable>,
    allocations: &BTreeMap<String, AbstractAllocation>,
    nodes: &BTreeMap<String, AnnotatedNode>,
    guards: &[AllocationExistenceGuardRecord],
    allow_v2_family_consumers: bool,
) -> Result<(), String> {
    if records.is_empty() {
        return Err("reallocation_boundaries_v1 payload must contain at least one record".into());
    }
    let mut seen = BTreeSet::new();
    for record in records {
        let legacy_v1 = record.basis == "rust_foreign_decl_c_realloc_boundary_v1";
        let family_consumer_v2 = record.basis == "rust_foreign_decl_c_realloc_allocptr_family_v2";
        if record.family != "c_malloc"
            || record.operation != "realloc"
            || record.certainty != "may_abstract"
            || record.status != "conditional_unmodeled"
            || (!legacy_v1 && !(allow_v2_family_consumers && family_consumer_v2))
        {
            return Err(format!(
                "reallocation_boundaries invalid proof tuple at '{}' for '{}'",
                record.node, record.source_allocation
            ));
        }
        let allocation = allocations.get(&record.source_allocation).ok_or_else(|| {
            format!(
                "reallocation_boundaries_v1 references undeclared allocation '{}'",
                record.source_allocation
            )
        })?;
        if legacy_v1 {
            let ordinary_c_malloc_source = allocation.allocator_contract.as_ref().is_some_and(|contract| {
                contract.family == "c_malloc"
                    && matches!(contract.operation.as_str(), "malloc" | "calloc")
            });
            let rn1_realloc_source = producer_certified_rn1_source_for_reallocation_boundary(
                record, allocation, guards,
            );
            if !ordinary_c_malloc_source && !rn1_realloc_source {
                return Err(format!(
                    "reallocation_boundaries_v1 source '{}' is not a c_malloc malloc/calloc allocation or a producer-certified RN1 realloc allocation on its non-null successor",
                    record.source_allocation
                ));
            }
        }
        if family_consumer_v2 && allocation.allocator_contract.is_none() {
            return Err(format!(
                "reallocation_boundaries_v2 source '{}' lacks allocation_contracts_v1 metadata",
                record.source_allocation
            ));
        }
        let node = nodes.get(&record.node).ok_or_else(|| {
            format!("reallocation_boundaries_v1 references unknown node '{}'", record.node)
        })?;
        if family_consumer_v2
            && !node.semantic_labels.iter().any(|label| label == "term:call")
        {
            return Err(format!(
                "reallocation_boundaries_v2 record at '{}' is not anchored at a MIR call node",
                record.node
            ));
        }
        for variable in [&record.source_variable, &record.result_variable] {
            if !variables.contains_key(variable) {
                return Err(format!(
                    "reallocation_boundaries_v1 references undeclared variable '{}'",
                    variable
                ));
            }
        }
        let source_is_bound = node.identity.as_ref().is_some_and(|identity| {
            identity.points_to.iter().any(|relation| {
                relation.variable == record.source_variable
                    && relation.allocations.iter().any(|a| a == &record.source_allocation)
            })
        });
        if !source_is_bound {
            return Err(format!(
                "reallocation_boundaries_v1 source variable '{}' is not bound to allocation '{}' at '{}'",
                record.source_variable, record.source_allocation, record.node
            ));
        }
        if !seen.insert((record.node.clone(), record.source_allocation.clone())) {
            return Err("reallocation_boundaries_v1 contains a duplicate boundary record".into());
        }
    }
    Ok(())
}


#[derive(Debug, Clone, PartialEq, Eq, PartialOrd, Ord, Serialize, Deserialize)]
pub struct ConditionalReallocationResultDeallocationRecord {
    pub node: String,
    pub variable: String,
    #[serde(default)]
    pub argument_variable: Option<String>,
    pub callee_def_path: String,
    pub family: String,
    pub operation: String,
    pub basis: String,
    #[serde(default)]
    pub argument_correlation_basis: Option<String>,
    #[serde(default)]
    pub value_flow_basis: Option<String>,
}

#[derive(Debug, Clone, PartialEq, Eq, PartialOrd, Ord, Serialize, Deserialize)]
pub struct ConditionalReallocationRecord {
    pub source_allocation: String,
    pub reallocation_node: String,
    pub source_variable: String,
    pub result_variable: String,
    pub source_existence_predicate_call_node: String,
    pub outcome_predicate_call_node: String,
    #[serde(default)]
    pub outcome_argument_variable: Option<String>,
    pub outcome_predicate_result_variable: String,
    pub outcome_switch_node: String,
    pub failure_successor: String,
    pub success_successor: String,
    pub reallocation_callee_def_path: String,
    pub outcome_callee_def_path: String,
    pub family: String,
    pub operation: String,
    pub certainty: String,
    pub size_semantics: String,
    pub status: String,
    pub basis: String,
    #[serde(default)]
    pub outcome_correlation_basis: Option<String>,
    #[serde(default)]
    pub outcome_value_flow_basis: Option<String>,
    #[serde(default)]
    pub result_overwrite_node: Option<String>,
    #[serde(default)]
    pub result_overwrite_basis: Option<String>,
    #[serde(default)]
    pub result_deallocations: Vec<ConditionalReallocationResultDeallocationRecord>,
}

/// CR1 proof-carrying conditional realloc relation. Unlike AGE1/RBF1, this
/// overlay is allowed to refine CQPL truth, but only through a checker-local
/// semantic outcome state on the certified success edge. It never mutates the
/// producer ICFG or CREMA fixed point.
pub type ConditionalReallocationOverlay = Vec<ConditionalReallocationRecord>;

pub fn conditional_reallocation_overlay_from_json(
    root: &serde_json::Value,
) -> Result<Option<ConditionalReallocationOverlay>, String> {
    let Some(raw) = root.get("conditional_reallocations") else {
        return Ok(None);
    };
    let records: ConditionalReallocationOverlay = serde_json::from_value(raw.clone())
        .map_err(|err| format!("invalid conditional_reallocations payload: {err}"))?;
    Ok(Some(records))
}

fn node_reaches(nodes: &BTreeMap<String, AnnotatedNode>, start: &str, target: &str) -> bool {
    let mut seen = BTreeSet::new();
    let mut pending = vec![start.to_string()];
    while let Some(node_id) = pending.pop() {
        if node_id == target {
            return true;
        }
        if !seen.insert(node_id.clone()) {
            continue;
        }
        if let Some(node) = nodes.get(&node_id) {
            pending.extend(node.successors.iter().cloned());
        }
    }
    false
}

fn event_label_matches_canonical_variable(label: &EventLabel, canonical: &str) -> bool {
    label.variable == canonical
        || canonical.rsplit("::").next().is_some_and(|leaf| label.variable == leaf)
}

fn validate_conditional_reallocations(
    records: &[ConditionalReallocationRecord],
    variables: &BTreeMap<String, ProgramVariable>,
    allocations: &BTreeMap<String, AbstractAllocation>,
    nodes: &BTreeMap<String, AnnotatedNode>,
    boundaries: &[ReallocationBoundaryRecord],
    guards: &[AllocationExistenceGuardRecord],
    hardened_v2: bool,
) -> Result<(), String> {
    if records.is_empty() {
        return Err("conditional_reallocations_v1 payload must contain at least one record".into());
    }
    let mut seen = BTreeSet::new();
    for record in records {
        if record.family != "c_malloc"
            || record.operation != "realloc"
            || record.certainty != "may_abstract"
            || record.size_semantics != "positive_nonzero_constant"
            || record.status != "conditional_guarded"
            || record.basis != "rust_foreign_decl_c_realloc_is_null_switch_v1"
        {
            return Err(format!(
                "conditional_reallocations_v1 invalid proof tuple at '{}' for '{}'",
                record.reallocation_node, record.source_allocation
            ));
        }
        if record.reallocation_callee_def_path.is_empty()
            || !record.reallocation_callee_def_path.ends_with("::realloc")
                && record.reallocation_callee_def_path != "realloc"
        {
            return Err("conditional_reallocations_v1 requires an exact realloc callee_def_path".into());
        }
        if !is_raw_pointer_is_null_def_path(&record.outcome_callee_def_path) {
            return Err("conditional_reallocations_v1 requires an exact raw-pointer is_null outcome predicate".into());
        }
        if record.failure_successor == record.success_successor {
            return Err("conditional_reallocations_v1 success/failure successors must be distinct".into());
        }
        if !allocations.contains_key(&record.source_allocation) {
            return Err(format!("conditional_reallocations_v1 references undeclared allocation '{}'", record.source_allocation));
        }
        for variable in [
            &record.source_variable,
            &record.result_variable,
            &record.outcome_predicate_result_variable,
        ] {
            if !variables.contains_key(variable) {
                return Err(format!("conditional_reallocations_v1 references undeclared variable '{variable}'"));
            }
        }
        for node_id in [
            &record.reallocation_node,
            &record.source_existence_predicate_call_node,
            &record.outcome_predicate_call_node,
            &record.outcome_switch_node,
            &record.failure_successor,
            &record.success_successor,
        ] {
            if !nodes.contains_key(node_id) {
                return Err(format!("conditional_reallocations_v1 references unknown node '{node_id}'"));
            }
        }
        let boundary_matches = boundaries.iter().any(|boundary| {
            boundary.node == record.reallocation_node
                && boundary.source_allocation == record.source_allocation
                && boundary.source_variable == record.source_variable
                && boundary.result_variable == record.result_variable
        });
        if !boundary_matches {
            return Err("conditional_reallocations_v1 has no matching reallocation_boundaries_v1 record".into());
        }
        let guard_matches = guards.iter().any(|guard| {
            guard.allocation == record.source_allocation
                && guard.tested_variable == record.source_variable
                && guard.predicate_call_node == record.source_existence_predicate_call_node
                && guard.non_null_successor == record.reallocation_node
        });
        if !guard_matches {
            return Err("conditional_reallocations_v1 has no matching source allocation_existence_guards_v1 proof".into());
        }
        if hardened_v2 {
            if record.outcome_correlation_basis.as_deref() != Some("direct_cfg_edge_realloc_to_is_null_v1") {
                return Err("conditional_reallocations_v2 requires direct realloc-result outcome correlation evidence".into());
            }
            match (&record.result_overwrite_node, &record.result_overwrite_basis) {
                (None, None) => {}
                (Some(node), Some(basis))
                    if node == &record.success_successor
                        && basis == "rust_mir_immediate_result_overwrite_with_source_v1"
                        && nodes.get(node).is_some_and(|candidate| candidate.semantic_labels.iter().any(|label| label == "stmt:assign")) => {}
                _ => return Err("conditional_reallocations_v2 contains an invalid immediate result-overwrite proof".into()),
            }
            let realloc_node = nodes.get(&record.reallocation_node).expect("closed above");
            if !realloc_node.successors.iter().any(|s| s == &record.outcome_predicate_call_node) {
                return Err("conditional_reallocations_v2 requires realloc -> is_null as one direct canonical CFG edge".into());
            }
            let outcome_argument = record.outcome_argument_variable.as_deref().ok_or_else(|| {
                "conditional_reallocations_v2 requires the observed is_null argument variable".to_string()
            })?;
            if !variables.contains_key(outcome_argument) {
                return Err(format!(
                    "conditional_reallocations_v2 references undeclared outcome argument variable '{outcome_argument}'"
                ));
            }
            match record.outcome_value_flow_basis.as_deref() {
                Some("rust_mir_direct_result_operand_v1")
                    if outcome_argument == record.result_variable.as_str() => {}
                Some("rust_mir_single_local_copy_result_operand_v1")
                    if outcome_argument != record.result_variable.as_str() => {}
                _ => {
                    return Err("conditional_reallocations_v2 requires a closed MIR result-to-is_null operand proof".into());
                }
            }
        }
        let outcome_call = nodes.get(&record.outcome_predicate_call_node).expect("closed above");
        let outcome_switch = nodes.get(&record.outcome_switch_node).expect("closed above");
        if !outcome_call.semantic_labels.iter().any(|l| l == "term:call")
            || !outcome_switch.semantic_labels.iter().any(|l| l == "term:switch_int")
        {
            return Err("conditional_reallocations_v1 outcome proof requires structural call/switch labels".into());
        }
        if hardened_v2
            && record.outcome_value_flow_basis.as_deref()
                == Some("rust_mir_single_local_copy_result_operand_v1")
            && !(outcome_call.semantic_labels.iter().any(|l| l == "stmt:assign")
                && outcome_call.semantic_labels.iter().any(|l| l == "rvalue:use"))
        {
            return Err("conditional_reallocations_v2 single-copy outcome proof lacks matching MIR assignment labels".into());
        }
        if !outcome_call.successors.iter().any(|s| s == &record.outcome_switch_node) {
            return Err("conditional_reallocations_v1 outcome predicate does not reach certified switch".into());
        }
        let switch_successors: BTreeSet<_> = outcome_switch.successors.iter().cloned().collect();
        let certified = BTreeSet::from([record.failure_successor.clone(), record.success_successor.clone()]);
        if switch_successors != certified {
            return Err("conditional_reallocations_v1 outcome switch successor set disagrees with certified branches".into());
        }
        let mut dealloc_seen = BTreeSet::new();
        for deallocation in &record.result_deallocations {
            if deallocation.variable != record.result_variable
                || deallocation.family != "c_malloc"
                || deallocation.operation != "free"
                || deallocation.basis != "rust_foreign_decl_c_free_result_v1"
                || deallocation.callee_def_path.is_empty()
                || !(deallocation.callee_def_path == "free" || deallocation.callee_def_path.ends_with("::free"))
            {
                return Err("conditional_reallocations_v1 contains an invalid result-deallocation proof tuple".into());
            }
            let deallocation_argument = if hardened_v2 {
                if deallocation.value_flow_basis.as_deref()
                    != Some("rust_mir_result_no_redefinition_all_paths_v1")
                {
                    return Err("conditional_reallocations_v2 result deallocation lacks no-redefinition value-flow proof".into());
                }
                let argument = deallocation.argument_variable.as_deref().ok_or_else(|| {
                    "conditional_reallocations_v2 result deallocation lacks observed free argument variable".to_string()
                })?;
                if !variables.contains_key(argument) {
                    return Err(format!(
                        "conditional_reallocations_v2 references undeclared free argument variable '{argument}'"
                    ));
                }
                match deallocation.argument_correlation_basis.as_deref() {
                    Some("rust_mir_direct_result_operand_v1")
                        if argument == record.result_variable.as_str() => {}
                    Some("rust_mir_single_local_copy_result_operand_v1")
                        if argument != record.result_variable.as_str() => {}
                    _ => {
                        return Err("conditional_reallocations_v2 result deallocation lacks a closed MIR result-to-free operand proof".into());
                    }
                }
                argument
            } else {
                record.result_variable.as_str()
            };
            let node = nodes.get(&deallocation.node).ok_or_else(|| {
                format!("conditional_reallocations_v1 result deallocation references unknown node '{}'", deallocation.node)
            })?;
            if !node.semantic_labels.iter().any(|l| l == "term:call")
                || !node.labels.iter().any(|label| {
                    label.predicate == EventKind::Drop
                        && event_label_matches_canonical_variable(label, deallocation_argument)
                })
            {
                return Err("conditional_reallocations_v1 result deallocation lacks matching raw drop/call evidence".into());
            }
            if hardened_v2
                && deallocation.argument_correlation_basis.as_deref()
                    == Some("rust_mir_single_local_copy_result_operand_v1")
                && !(node.semantic_labels.iter().any(|l| l == "stmt:assign")
                    && node.semantic_labels.iter().any(|l| l == "rvalue:use"))
            {
                return Err("conditional_reallocations_v2 single-copy free proof lacks matching MIR assignment labels".into());
            }
            if !node_reaches(nodes, &record.success_successor, &deallocation.node) {
                return Err("conditional_reallocations_v1 result deallocation is not reachable from the success branch".into());
            }
            if !dealloc_seen.insert(deallocation.node.clone()) {
                return Err("conditional_reallocations_v1 contains duplicate result-deallocation records".into());
            }
        }
        if !seen.insert((record.reallocation_node.clone(), record.source_allocation.clone())) {
            return Err("conditional_reallocations_v1 contains a duplicate conditional-reallocation record".into());
        }
    }
    Ok(())
}

fn is_raw_pointer_is_null_def_path(path: &str) -> bool {
    let raw_pointer_impl = path.contains("::ptr::mut_ptr::<impl *mut ")
        || path.contains("::ptr::const_ptr::<impl *const ");
    raw_pointer_impl && path.ends_with(">::is_null")
}

fn validate_allocation_existence_guards(
    records: &[AllocationExistenceGuardRecord],
    variables: &BTreeMap<String, ProgramVariable>,
    allocations: &BTreeMap<String, AbstractAllocation>,
    nodes: &BTreeMap<String, AnnotatedNode>,
) -> Result<(), String> {
    if records.is_empty() {
        return Err("allocation_existence_guards_v1 payload must contain at least one record".into());
    }
    let mut seen = BTreeSet::new();
    for record in records {
        if record.basis != "rust_raw_pointer_is_null_switch_v1" {
            return Err(format!(
                "allocation_existence_guards_v1 has unsupported basis '{}'",
                record.basis
            ));
        }
        if !is_raw_pointer_is_null_def_path(&record.callee_def_path) {
            return Err(format!(
                "allocation_existence_guards_v1 has unsupported is_null callee_def_path '{}'",
                record.callee_def_path
            ));
        }
        if !matches!(
            record.allocation_return_basis.as_str(),
            "rust_foreign_decl_c_malloc_contract_v1"
                | "svf_single_source_c_allocator_return_v1"
        ) {
            return Err(format!(
                "allocation_existence_guards_v1 has unsupported allocation_return_basis '{}'",
                record.allocation_return_basis
            ));
        }
        let allocation_record = allocations.get(&record.allocation).ok_or_else(|| {
            format!(
                "allocation_existence_guards_v1 references undeclared allocation '{}'",
                record.allocation
            )
        })?;
        let site = allocation_record.site.as_ref().ok_or_else(|| {
            "allocation_existence_guards_v1 requires a serialized allocation site".to_string()
        })?;
        let site_kind = site.get("kind").and_then(serde_json::Value::as_str);
        let site_allocator = site.get("allocator").and_then(serde_json::Value::as_str);
        let site_node = site.get("node_id").and_then(serde_json::Value::as_str);
        let producer_canonical_node = record.producer_call_canonical_node
            .as_deref().unwrap_or(&record.producer_call_node);
        let return_basis_matches_site = site_node.is_some_and(|node| {
            allocation_return_basis_matches_site(
                &record.allocation_return_basis,
                node,
                &record.producer_call_node,
                producer_canonical_node,
            )
        });
        if site_kind != Some("c_call")
            || !matches!(site_allocator, Some("malloc") | Some("calloc") | Some("realloc"))
            || !return_basis_matches_site
        {
            return Err(format!(
                "allocation_existence_guards_v1 allocation '{}' is not a malloc/calloc/RN1-realloc site tied to producer execution call '{}' (canonical '{}') by basis '{}'",
                record.allocation, record.producer_call_node, producer_canonical_node, record.allocation_return_basis
            ));
        }
        for variable in [&record.tested_variable, &record.predicate_result_variable] {
            if !variables.contains_key(variable) {
                return Err(format!(
                    "allocation_existence_guards_v1 references undeclared variable '{variable}'"
                ));
            }
        }
        let producer = nodes.get(&record.producer_call_node).ok_or_else(|| {
            format!(
                "allocation_existence_guards_v1 references unknown producer_call_node '{}'",
                record.producer_call_node
            )
        })?;
        if !producer.semantic_labels.iter().any(|label| label == "term:call") {
            return Err("allocation_existence_guards_v1 producer call lacks term:call evidence".into());
        }
        let call = nodes.get(&record.predicate_call_node).ok_or_else(|| {
            format!(
                "allocation_existence_guards_v1 references unknown predicate_call_node '{}'",
                record.predicate_call_node
            )
        })?;
        let switch = nodes.get(&record.switch_node).ok_or_else(|| {
            format!(
                "allocation_existence_guards_v1 references unknown switch_node '{}'",
                record.switch_node
            )
        })?;
        if !nodes.contains_key(&record.null_successor) || !nodes.contains_key(&record.non_null_successor) {
            return Err("allocation_existence_guards_v1 references unknown branch successor".into());
        }
        if record.null_successor == record.non_null_successor {
            return Err("allocation_existence_guards_v1 null/non-null successors must be distinct".into());
        }
        if !call.semantic_labels.iter().any(|label| label == "term:call")
            || !switch.semantic_labels.iter().any(|label| label == "term:switch_int")
        {
            return Err("allocation_existence_guards_v1 requires producer structural call/switch labels".into());
        }
        if !call.successors.contains(&record.switch_node) {
            return Err(format!(
                "allocation_existence_guards_v1 predicate call '{}' does not reach certified switch '{}'",
                record.predicate_call_node, record.switch_node
            ));
        }
        let switch_successors: BTreeSet<_> = switch.successors.iter().cloned().collect();
        let expected = BTreeSet::from([
            record.null_successor.clone(),
            record.non_null_successor.clone(),
        ]);
        if switch_successors != expected {
            return Err(format!(
                "allocation_existence_guards_v1 switch '{}' successor set does not match certified null/non-null branches",
                record.switch_node
            ));
        }
        let singleton_ok = call.identity.as_ref().is_some_and(|identity| {
            identity.points_to.iter().any(|relation| {
                relation.variable == record.tested_variable
                    && relation.allocations == vec![record.allocation.clone()]
            })
        });
        if !singleton_ok {
            return Err(format!(
                "allocation_existence_guards_v1 tested variable '{}' is not singleton-bound to allocation '{}' at '{}'",
                record.tested_variable, record.allocation, record.predicate_call_node
            ));
        }
        let key = (
            record.allocation.clone(),
            record.producer_call_node.clone(),
            record.predicate_call_node.clone(),
            record.switch_node.clone(),
        );
        if !seen.insert(key) {
            return Err("allocation_existence_guards_v1 contains a duplicate guard record".into());
        }
    }
    Ok(())
}

/// One implementation-level AbstractMemory component. All variables in
/// `aliases` denote the same abstract allocation at this program point and
/// therefore share one CellValue.
#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
pub struct AbstractCell {
    pub aliases: Vec<String>,
    pub value: CellValue,
}

#[derive(Debug, Clone, Default, PartialEq, Eq, Serialize, Deserialize)]
pub struct AbstractMemoryAnnotation {
    #[serde(default)]
    pub cells: Vec<AbstractCell>,
}

impl AbstractMemoryAnnotation {
    pub fn value_of(&self, var: &str) -> CellValue {
        self.value_of_with_default(var, CellValue::Bottom)
    }

    fn value_of_with_default(&self, var: &str, default: CellValue) -> CellValue {
        self.cells
            .iter()
            .find(|cell| cell.aliases.iter().any(|v| v == var))
            .map(|cell| cell.value)
            .unwrap_or(default)
    }

    pub fn aliases_of(&self, var: &str) -> BTreeSet<String> {
        self.cells
            .iter()
            .find(|cell| cell.aliases.iter().any(|v| v == var))
            .map(|cell| cell.aliases.iter().cloned().collect())
            .unwrap_or_else(|| BTreeSet::from([var.to_string()]))
    }
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
pub struct AbstractAllocationCell {
    pub allocation: String,
    pub value: CellValue,
}

#[derive(Debug, Clone, Default, PartialEq, Eq, Serialize, Deserialize)]
pub struct AbstractAllocationMemoryAnnotation {
    #[serde(default)]
    pub cells: Vec<AbstractAllocationCell>,
}

impl AbstractAllocationMemoryAnnotation {
    pub fn value_of(&self, allocation: &str) -> CellValue {
        self.cells
            .iter()
            .find(|cell| cell.allocation == allocation)
            .map(|cell| cell.value)
            .unwrap_or(CellValue::Bottom)
    }
}

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct AnnotatedNode {
    pub id: String,
    #[serde(default)]
    pub successors: Vec<String>,
    #[serde(default)]
    pub labels: Vec<EventLabel>,
    /// v6P block-level structural MIR labels (stmt:/rvalue:/term:).
    #[serde(default)]
    pub semantic_labels: Vec<String>,
    #[serde(default)]
    pub allocation_labels: Vec<AllocationEventLabel>,
    #[serde(default)]
    pub allocation_disposition: Vec<AllocationDispositionRecord>,
    #[serde(default)]
    pub identity: Option<NodeIdentityAnnotation>,
    #[serde(default)]
    pub event_identity: Option<NodeIdentityAnnotation>,
    #[serde(default)]
    pub allocation_post: Option<AbstractAllocationMemoryAnnotation>,
    #[serde(default)]
    pub pre: AbstractMemoryAnnotation,
    #[serde(default)]
    pub post: AbstractMemoryAnnotation,
}

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct AnnotatedIcfg {
    #[serde(default)]
    pub external_negative_evidence: Vec<ExternalNegativeEvidenceRecord>,
    #[serde(default)]
    pub external_return_relations: Vec<ExternalReturnRelationRecord>,
    #[serde(default)]
    pub external_return_call_bindings: Vec<ExternalReturnCallBinding>,
    pub schema_version: u32,
    pub entry: String,
    #[serde(default)]
    pub capabilities: Vec<String>,
    /// Legacy/program-variable quantifier domain. It intentionally includes Rust and C variables.
    pub variables: Vec<ProgramVariable>,
    /// Canonical abstract-allocation quantifier domain introduced by schema v2.
    #[serde(default)]
    pub allocations: Vec<AbstractAllocation>,
    /// Bcontract-ND1 external-call deallocation-effect evidence. Absence is
    /// never interpreted as a negative certificate.
    #[serde(default)]
    pub external_deallocation_effects: Vec<ExternalDeallocationEffectRecord>,
    /// Versioned EFM1/EFM2 proof-carrying declaration-only formal memory effects.
    #[serde(default)]
    pub external_formal_memory_effects: Vec<ExternalFormalMemoryEffectRecord>,
    #[serde(default)]
    pub llvm_memory_effects: Option<LlvmMemoryEffectsEvidenceV1>,
    #[serde(default)]
    pub svf_solved_points_to: Option<SvfSolvedPointsToEvidenceV1>,
    #[serde(default)]
    pub ffi_argument_identity: Vec<FfiArgumentIdentityRecord>,
    pub nodes: Vec<AnnotatedNode>,
}

#[derive(Debug, Clone)]
pub struct Kripke {
    pub schema_version: u32,
    pub entry: String,
    pub capabilities: BTreeSet<String>,
    pub variables: BTreeMap<String, ProgramVariable>,
    pub allocations: BTreeMap<String, AbstractAllocation>,
    pub nodes: BTreeMap<String, AnnotatedNode>,
    /// W1 read-only source provenance, capability-gated and never consulted by
    /// the temporal semantics or truth evaluation.
    pub source_provenance: SourceProvenanceOverlay,
    /// Diagnostic-only producer-certified call/return pairing; never copied into CqplTruthModel.
    pub rust_call_return_relations: RustCallReturnRelationOverlay,
    /// Diagnostic-only producer-certified metadata; never copied into CqplTruthModel.
    pub rust_call_unwind_relations: RustCallUnwindRelationOverlay,
    pub rust_unwind_edge_scopes: RustUnwindEdgeScopeOverlay,
    pub rust_return_to_unwind: BTreeMap<usize,usize>,
    pub rust_unwind_scope_index: BTreeMap<(String,String),usize>,
    /// AGE1 diagnostic-only existence guards. Never copied into CqplTruthModel.
    pub allocation_existence_guards: AllocationExistenceGuardOverlay,
    /// Reallocation-boundary overlay. Legacy RBF1 records remain diagnostic /
    /// CR1 evidence; the RBF2 family-consumer subset is copied read-only into
    /// CqplTruthModel solely for `allocator_mismatch_l` and is never interpreted
    /// as a deallocation.
    pub reallocation_boundaries: ReallocationBoundaryOverlay,
    /// CR1 proof-carrying conditional realloc relation. This overlay remains
    /// separate from the producer node domain; CqplTruthModel consumes it by
    /// inserting a checker-local success-outcome state.
    pub conditional_reallocations: ConditionalReallocationOverlay,
    /// A/R2 exact typed copy of the canonical CREMA edge relation. CQPL
    /// temporal semantics still traverse `AnnotatedNode::successors` in R2.
    pub typed_edges: Vec<TypedEdgeRecord>,
    pub external_deallocation_effects: BTreeMap<String, ExternalDeallocationEffectRecord>,
    pub external_formal_memory_effects: Vec<ExternalFormalMemoryEffectRecord>,
    pub ffi_argument_identity: BTreeMap<(String, usize), FfiArgumentIdentityRecord>,
    pub llvm_memory_effects: Option<LlvmMemoryEffectsEvidenceV1>,
    pub svf_solved_points_to: Option<SvfSolvedPointsToEvidenceV1>,
    pub panic_lifecycle: PanicLifecycleOverlay,
    /// Nodes at which an opaque producer summary may perform any heap event.
    pub opaque_memory_effect_nodes: BTreeSet<String>,
    /// Forward closure of opaque event nodes. State predicates are UNKNOWN on
    /// this set because the summary may have changed arbitrary heap state.
    pub opaque_memory_state_taint_nodes: BTreeSet<String>,
    projected_store_uncertainty: BTreeMap<String, ProjectedStoreUncertainty>,
}

/// CQPL-only transition system used for state/path truth evaluation.
///
/// This type is deliberately separate from `Kripke`: it has no typed-edge,
/// source-provenance, or external-effect evidence, because its completion
/// edges are semantic stuttering edges rather than producer ICFG edges.
/// Keeping the types separate prevents synthetic completion edges from ever
/// being mistaken for `typed_edge_flow_v1` evidence.
#[derive(Debug, Clone)]
pub(crate) struct CqplTruthModel {
    pub(crate) capabilities: BTreeSet<String>,
    pub(crate) allocations: BTreeMap<String, AbstractAllocation>,
    pub(crate) nodes: BTreeMap<String, AnnotatedNode>,
    /// RBF2 family-consumer records are truth-relevant only for the MAY
    /// `allocator_mismatch_l` atom. They do not create CFG edges, drops, or
    /// allocation-state transitions.
    pub(crate) reallocation_boundaries: ReallocationBoundaryOverlay,
    pub(crate) panic_lifecycle: PanicLifecycleOverlay,
    pub(crate) opaque_memory_effect_nodes: BTreeSet<String>,
    pub(crate) opaque_memory_state_taint_nodes: BTreeSet<String>,
    projected_store_uncertainty: BTreeMap<String, ProjectedStoreUncertainty>,
}

fn rust_function_scope(node_id: &str) -> Option<&str> {
    if let Some((scope, bb)) = node_id.rsplit_once("::bb") {
        if scope.starts_with("rust::") && !bb.is_empty() && bb.chars().all(|c| c.is_ascii_digit()) {
            return Some(scope);
        }
    }
    // v6K.4 explicit unwind-terminal nodes are part of the same Rust
    // function's intra projection and represent a maximal path endpoint.
    if let Some(scope) = node_id.strip_suffix("::terminate") {
        if scope.starts_with("rust::") {
            return Some(scope);
        }
    }
    None
}

fn valid_structural_label(label: &str) -> bool {
    let Some((kind, name)) = label.split_once(':') else { return false; };
    if !matches!(kind, "stmt" | "rvalue" | "term") || name.is_empty() {
        return false;
    }
    name.chars().all(|c| c == '_' || c.is_ascii_lowercase() || c.is_ascii_digit())
}

fn validate_allocation_disposition_record(
    record: &AllocationDispositionRecord,
    allow_cstring_v2: bool,
) -> Result<(), String> {
    use AllocationDispositionKind as K;
    use AllocationObligationEffect as E;

    let expected = match record.kind {
        K::BoxIntoRaw => (E::PreserveManualObligation, "rustc_box_into_raw_v1", true),
        K::BoxFromRaw => (E::RestoreRaiiObligation, "rustc_box_from_raw_v1", true),
        K::BoxLeak => (E::PreservePersistentObligation, "rustc_box_leak_v1", true),
        K::CStringIntoRaw if allow_cstring_v2 => {
            (E::PreserveManualObligation, "rustc_cstring_into_raw_v1", true)
        }
        K::CStringFromRaw if allow_cstring_v2 => {
            (E::RestoreRaiiObligation, "rustc_cstring_from_raw_v1", true)
        }
        K::CStringIntoRaw | K::CStringFromRaw => {
            return Err(format!(
                "allocation disposition {:?} requires artifact capability allocation_disposition_v2",
                record.kind
            ));
        }
        K::MemForgetOwnedBox => (E::PreserveUnreclaimedObligation, "rustc_mem_forget_owned_box_v1", true),
        K::RawPointerDropNoop => (E::NoPointeeLifecycleEffect, "rustc_mem_drop_raw_pointer_v1", true),
        K::ReturnEscape => (E::MayEscapeToCaller, "rust_return_identity_v1", false),
        K::MayDeallocate => (E::MayDischarge, "allocation_drop_label_v1", false),
    };
    if record.obligation_effect != expected.0 || record.basis != expected.1 {
        return Err(format!(
            "allocation_disposition_v1 invalid tuple for {:?}: effect={:?} basis={}",
            record.kind, record.obligation_effect, record.basis
        ));
    }
    if expected.2 && record.callee_def_path.as_deref().map_or(true, str::is_empty) {
        return Err(format!(
            "allocation_disposition_v1 {:?} requires producer callee_def_path provenance",
            record.kind
        ));
    }
    if !expected.2 && record.callee_def_path.is_some() {
        return Err(format!(
            "allocation_disposition_v1 {:?} must not invent call provenance",
            record.kind
        ));
    }
    Ok(())
}

fn efx1_valid_access(access: &str) -> bool {
    matches!(access, "none" | "read" | "write" | "readwrite")
}

fn validate_embedded_memory(memory: &LlvmMemoryAccessEvidenceV1, where_: &str) -> Result<(), String> {
    if memory.encoded > 63 {
        return Err(format!("{where_}: invalid LLVM16 MemoryEffects encoding {}", memory.encoded));
    }
    for (location, access) in [
        ("argmem", memory.argmem.as_str()),
        ("inaccessiblemem", memory.inaccessiblemem.as_str()),
        ("other", memory.other.as_str()),
    ] {
        if !efx1_valid_access(access) {
            return Err(format!("{where_}: invalid {location} memory access '{access}'"));
        }
    }
    Ok(())
}

fn validate_embedded_snapshot(snapshot: &LlvmFunctionEffectsEvidenceV1, where_: &str) -> Result<(), String> {
    validate_embedded_memory(&snapshot.memory, &format!("{where_}.memory"))?;
    let valid_alloc_kinds = ["alloc", "realloc", "free", "uninitialized", "zeroed", "aligned"];
    let mut kinds = BTreeSet::new();
    for kind in &snapshot.alloc_kind {
        if !valid_alloc_kinds.contains(&kind.as_str()) || !kinds.insert(kind.as_str()) {
            return Err(format!("{where_}: invalid/duplicate alloc kind '{kind}'"));
        }
    }
    let mut returned = 0usize;
    for (expected, formal) in snapshot.formals.iter().enumerate() {
        if formal.index != expected {
            return Err(format!("{where_}: formal index {} != declaration position {expected}", formal.index));
        }
        if formal.returned { returned += 1; }
        if (formal.nofree || formal.nocapture || formal.readnone || formal.readonly || formal.writeonly || formal.allocptr)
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
        if alloc_size.num_elements_arg.is_some_and(|index| index >= snapshot.formals.len()) {
            return Err(format!("{where_}: alloc_size num_elements_arg out of range"));
        }
    }
    Ok(())
}

fn validate_embedded_llvm_effects(evidence: &LlvmMemoryEffectsEvidenceV1) -> Result<(), String> {
    if evidence.schema != "llvm_memory_effects_v1"
        || evidence.llvm_version != "16.0.4"
        || evidence.explicit_basis != "llvm16_explicit_input_ir_v1"
        || evidence.tli_basis != "llvm16_tli_libfunc_attrs_v1"
    {
        return Err("invalid embedded llvm_memory_effects_v1 header/provenance".into());
    }
    if evidence.modules.is_empty() {
        return Err("embedded llvm_memory_effects_v1 contains no modules".into());
    }
    for (mi, module) in evidence.modules.iter().enumerate() {
        if module.input.is_empty() || !module.input_ir_verified || !module.tli_clone_verified {
            return Err(format!("llvm_memory_effects modules[{mi}] missing input or LLVM verifier certificate"));
        }
        let mut names = BTreeSet::new();
        for (fi, function) in module.functions.iter().enumerate() {
            let where_ = format!("llvm_memory_effects modules[{mi}].functions[{fi}]({})", function.name);
            if function.name.is_empty() || !names.insert(function.name.as_str()) {
                return Err(format!("{where_}: missing/duplicate function"));
            }
            if function.origin_explicit != "explicit_input_ir" || function.origin_inferred != "llvm_tli_inferred" {
                return Err(format!("{where_}: invalid origin"));
            }
            if function.tli_recognized != function.tli_libfunc.as_ref().is_some_and(|name| !name.is_empty()) {
                return Err(format!("{where_}: tli_recognized/tli_libfunc mismatch"));
            }
            validate_embedded_snapshot(&function.explicit, &format!("{where_}.explicit"))?;
            validate_embedded_snapshot(&function.tli_inferred, &format!("{where_}.tli_inferred"))?;
            let delta = function.explicit != function.tli_inferred;
            if delta != function.tli_changed {
                return Err(format!("{where_}: tli_changed disagrees with structural delta"));
            }
            if function.tli_changed
                && (!function.tli_recognized || !function.is_declaration || function.explicit.nobuiltin || function.explicit.optnone)
            {
                return Err(format!("{where_}: inadmissible TLI mutation"));
            }
        }
        if module.callsites_explicit.len() != module.callsites_tli_inferred.len() {
            return Err(format!("llvm_memory_effects modules[{mi}]: TLI clone changed callsite cardinality"));
        }
        for (ci, (before, after)) in module.callsites_explicit.iter().zip(&module.callsites_tli_inferred).enumerate() {
            if before.caller != after.caller || before.ordinal != after.ordinal || before.direct != after.direct || before.callee != after.callee {
                return Err(format!("llvm_memory_effects modules[{mi}].callsites[{ci}]: identity changed under TLI clone"));
            }
            validate_embedded_memory(&before.effective_memory, &format!("llvm_memory_effects modules[{mi}].callsites[{ci}].explicit"))?;
            validate_embedded_memory(&after.effective_memory, &format!("llvm_memory_effects modules[{mi}].callsites[{ci}].inferred"))?;
        }
    }
    Ok(())
}

fn validate_embedded_svf_pts(evidence: &SvfSolvedPointsToEvidenceV1) -> Result<(), String> {
    if evidence.schema != "svf_solved_points_to_v1"
        || evidence.analysis != "AndersenWaveDiff"
        || evidence.semantics != "may"
        || evidence.formal_mapping_schema != "svf_formal_arg_index_v1"
    {
        return Err("invalid embedded svf_solved_points_to_v1 header".into());
    }
    let mut functions = BTreeSet::new();
    for function in &evidence.functions {
        if function.function.is_empty() || !functions.insert(function.function.as_str()) {
            return Err("embedded svf_solved_points_to_v1 has missing/duplicate function".into());
        }
        let mut vars = BTreeSet::new();
        for (expected, formal) in function.formals.iter().enumerate() {
            if formal.formal_index != expected {
                return Err(format!("{}: non-contiguous formal index", function.function));
            }
            if !vars.insert(formal.svf_var_id) {
                return Err(format!("{}: duplicate formal SVF VarID", function.function));
            }
            if !formal.points_to.windows(2).all(|w| w[0] < w[1]) {
                return Err(format!("{} formal {expected}: points-to set is not sorted unique", function.function));
            }
        }
    }
    Ok(())
}

impl CqplTruthModel {
    fn from_projected(k: &Kripke) -> Self {
        let mut model = Self {
            capabilities: k.capabilities.clone(),
            allocations: k.allocations.clone(),
            nodes: k.nodes.clone(),
            reallocation_boundaries: k
                .reallocation_boundaries
                .iter()
                .filter(|record| {
                    record.basis == "rust_foreign_decl_c_realloc_allocptr_family_v2"
                })
                .cloned()
                .collect(),
            panic_lifecycle: k.panic_lifecycle.clone(),
            opaque_memory_effect_nodes: k.opaque_memory_effect_nodes.clone(),
            opaque_memory_state_taint_nodes: k.opaque_memory_state_taint_nodes.clone(),
            projected_store_uncertainty: k.projected_store_uncertainty.clone(),
        };
        model.apply_conditional_reallocation_success_semantics(k);
        model
    }

    fn apply_conditional_reallocation_success_semantics(&mut self, k: &Kripke) {
        if !k.capabilities.contains("conditional_reallocations_v1") {
            return;
        }
        let mut groups: BTreeMap<(String, String), Vec<&ConditionalReallocationRecord>> = BTreeMap::new();
        for record in &k.conditional_reallocations {
            groups
                .entry((record.outcome_switch_node.clone(), record.success_successor.clone()))
                .or_default()
                .push(record);
        }
        let mut ordinal = 0usize;
        for ((switch_id, success_id), mut records) in groups {
            records.sort_by(|a, b| a.source_allocation.cmp(&b.source_allocation));
            let Some(switch_snapshot) = self.nodes.get(&switch_id).cloned() else { continue; };
            let synthetic_id = loop {
                let candidate = format!("__cqpl_realloc_success__::{ordinal}");
                ordinal += 1;
                if !self.nodes.contains_key(&candidate) {
                    break candidate;
                }
            };
            let Some(switch) = self.nodes.get_mut(&switch_id) else { continue; };
            let mut replaced = false;
            for successor in &mut switch.successors {
                if successor == &success_id {
                    *successor = synthetic_id.clone();
                    replaced = true;
                }
            }
            if !replaced {
                continue;
            }
            let mut allocation_labels = Vec::new();
            for record in records {
                allocation_labels.push(AllocationEventLabel {
                    predicate: EventKind::Drop,
                    allocation: record.source_allocation.clone(),
                    certainty: AllocationEventCertainty::MayAbstract,
                    deallocator_contract: Some(AllocationContract {
                        family: "c_malloc".into(),
                        operation: "realloc".into(),
                        language: "c".into(),
                        basis: Some("conditional_realloc_success_v1".into()),
                        owner_def_path: None,
                        allocator_def_path: None,
                        callee_def_path: Some(record.reallocation_callee_def_path.clone()),
                    }),
                });
            }
            allocation_labels.sort_by(|a, b| a.allocation.cmp(&b.allocation));
            self.nodes.insert(
                synthetic_id.clone(),
                AnnotatedNode {
                    id: synthetic_id.clone(),
                    successors: vec![success_id],
                    labels: vec![],
                    semantic_labels: vec![],
                    allocation_labels,
                    allocation_disposition: vec![],
                    identity: switch_snapshot.identity.clone(),
                    event_identity: None,
                    allocation_post: switch_snapshot.allocation_post.clone(),
                    pre: switch_snapshot.post.clone(),
                    post: switch_snapshot.post.clone(),
                },
            );
            if let Some(lifecycle) = k.panic_lifecycle.get(&switch_id) {
                self.panic_lifecycle.insert(synthetic_id.clone(), lifecycle.clone());
            }
            if let Some(coverage) = k.panic_lifecycle.coverage_at(&switch_id) {
                self.panic_lifecycle.set_coverage(synthetic_id.clone(), coverage);
            }
            if self.opaque_memory_state_taint_nodes.contains(&switch_id) {
                self.opaque_memory_state_taint_nodes.insert(synthetic_id.clone());
            }
            if let Some(record) = self.projected_store_uncertainty.get(&switch_id)
                .and_then(|record| record.state_only(&synthetic_id))
            {
                self.projected_store_uncertainty.insert(synthetic_id, record);
            }
        }
    }

    /// Totalize the already-projected producer model by adding one fresh,
    /// quiescent, state-preserving completion state per deadlock.
    pub(crate) fn totalized_from(k: &Kripke) -> Self {
        let mut total = Self::from_projected(k);
        let terminals = k
            .nodes
            .iter()
            .filter(|(_, node)| node.successors.is_empty())
            .map(|(id, _)| id.clone())
            .collect::<Vec<_>>();

        let mut ordinal = 0usize;
        for terminal_id in terminals {
            let terminal = k
                .nodes
                .get(&terminal_id)
                .expect("terminal collected from Kripke must exist")
                .clone();

            let completion_id = loop {
                let candidate = format!("__cqpl_completion__::{ordinal}");
                ordinal += 1;
                if !total.nodes.contains_key(&candidate) {
                    break candidate;
                }
            };

            total
                .nodes
                .get_mut(&terminal_id)
                .expect("terminal collected from Kripke must remain present")
                .successors = vec![completion_id.clone()];

            total.nodes.insert(
                completion_id.clone(),
                AnnotatedNode {
                    id: completion_id.clone(),
                    successors: vec![completion_id.clone()],
                    labels: vec![],
                    semantic_labels: vec![],
                    allocation_labels: vec![],
                    allocation_disposition: vec![],
                    // `identity` is state-like points-to metadata used to
                    // explain abstract component merges; freeze it together
                    // with the post-state. `event_identity` is event-local and
                    // must not be replayed after termination.
                    identity: terminal.identity.clone(),
                    event_identity: None,
                    allocation_post: terminal.allocation_post.clone(),
                    pre: terminal.post.clone(),
                    post: terminal.post.clone(),
                },
            );

            // `repeat_drop` is state-like MAY evidence backed by the lifecycle
            // overlay, so it stutters with the frozen abstract memory state.
            if let Some(records) = k.panic_lifecycle.get(&terminal_id) {
                total
                    .panic_lifecycle
                    .insert(completion_id.clone(), records.clone());
            }
            if let Some(coverage) = k.panic_lifecycle.coverage_at(&terminal_id) {
                total
                    .panic_lifecycle
                    .set_coverage(completion_id.clone(), coverage);
            }
            if k.opaque_memory_state_taint_nodes.contains(&terminal_id) {
                total.opaque_memory_state_taint_nodes.insert(completion_id.clone());
            }
            if let Some(record) = k.projected_store_uncertainty.get(&terminal_id)
                .and_then(|record| record.state_only(&completion_id))
            {
                total.projected_store_uncertainty.insert(completion_id, record);
            }
        }

        debug_assert!(total.nodes.values().all(|node| !node.successors.is_empty()));
        total
    }

    /// Compatibility model for `--intra`: preserve the pre-cqpl4 partial
    /// transition relation until intraprocedural scope boundaries are given a
    /// separate formal treatment.
    pub(crate) fn partial_from(k: &Kripke) -> Self {
        Self::from_projected(k)
    }

    pub(crate) fn structural_label_hold(&self, node_id: &str, kind: StructuralLabelKind, name: &str) -> Truth {
        let Some(node) = self.nodes.get(node_id) else { return Truth::False; };
        let prefix = match kind {
            StructuralLabelKind::Statement => "stmt",
            StructuralLabelKind::Rvalue => "rvalue",
            StructuralLabelKind::Terminator => "term",
        };
        let expected = format!("{prefix}:{name}");
        if node.semantic_labels.iter().any(|label| label == &expected) { Truth::True } else { Truth::False }
    }

    pub(crate) fn aliases_at(&self, node_id: &str, var: &str) -> BTreeSet<String> {
        let Some(node) = self.nodes.get(node_id) else {
            return BTreeSet::from([var.to_string()]);
        };
        let mut aliases = node.pre.aliases_of(var);
        aliases.extend(node.post.aliases_of(var));
        aliases.insert(var.to_string());
        aliases
    }

    pub(crate) fn may_hold(&self, node_id: &str, var: &str, p: MayPredicate) -> Truth {
        let Some(node) = self.nodes.get(node_id) else { return Truth::False; };
        let uncertainty = self.projected_store_uncertainty.get(node_id);
        let atom = match p {
            MayPredicate::Alloc => CellValue::Alloc,
            MayPredicate::Drop => CellValue::Freed,
            MayPredicate::OwnForg => CellValue::Mv,
            MayPredicate::RepeatDrop => {
                return if self.opaque_memory_state_taint_nodes.contains(node_id)
                    || uncertainty.is_some_and(|record| record.top_default || record.post_identity_incomplete)
                { Truth::Unknown } else { Truth::False };
            }
        };
        let default = if uncertainty.is_some_and(|record| record.top_default) { CellValue::Top } else { CellValue::Bottom };
        if atom.leq(node.post.value_of_with_default(var, default)) || self.opaque_memory_state_taint_nodes.contains(node_id) {
            Truth::Unknown
        } else { Truth::False }
    }

    pub(crate) fn label_hold(&self, node_id: &str, var: &str, p: LabelPredicate) -> Truth {
        let Some(node) = self.nodes.get(node_id) else { return Truth::False; };
        if self.capabilities.contains(PROJECTED_STORE_UNCERTAINTY_CAPABILITY) {
            return syntactic_variable_label(node, var, p);
        }
        let aliases = self.aliases_at(node_id, var);
        let holds = node.labels.iter().any(|label| {
            if !aliases.contains(&label.variable) { return false; }
            match p {
                LabelPredicate::Alloc => label.predicate == EventKind::Alloc,
                LabelPredicate::Drop => label.predicate == EventKind::Drop,
                LabelPredicate::Read => label.predicate == EventKind::Read,
                LabelPredicate::Write => label.predicate == EventKind::Write,
                LabelPredicate::Use => matches!(label.predicate, EventKind::Use | EventKind::Read | EventKind::Write),
                LabelPredicate::AllocatorMismatch => false,
            }
        });
        if holds { Truth::True }
        else if self.opaque_memory_effect_nodes.contains(node_id) { Truth::Unknown }
        else { Truth::False }
    }

    pub(crate) fn allocation_may_hold(&self, node_id: &str, allocation: &str, p: MayPredicate) -> Truth {
        let Some(node) = self.nodes.get(node_id) else { return Truth::False; };
        if self.allocations.contains_key(allocation) && self.projected_store_uncertainty.get(node_id)
            .is_some_and(|record| record.top_default || record.post_identity_incomplete)
        {
            return Truth::Unknown;
        }
        if p == MayPredicate::RepeatDrop {
            let has_may_witness = self.panic_lifecycle
                .get(node_id)
                .into_iter()
                .flatten()
                .any(|record| {
                    record.allocation == allocation
                        && record.certainty == AllocationEventCertainty::MayAbstract
                        && record.may_repeat_drop()
                });
            if has_may_witness {
                return Truth::Unknown;
            }
            if self.capabilities.contains("panic_lifecycle_state_v2")
                && self.panic_lifecycle.coverage_at(node_id) == Some(PanicLifecycleCoverage::Unresolved)
            {
                return Truth::Unknown;
            }
            return if self.opaque_memory_state_taint_nodes.contains(node_id) { Truth::Unknown } else { Truth::False };
        }
        let Some(post) = node.allocation_post.as_ref() else {
            return if self.opaque_memory_state_taint_nodes.contains(node_id) { Truth::Unknown } else { Truth::False };
        };
        let atom = match p {
            MayPredicate::Alloc => CellValue::Alloc,
            MayPredicate::Drop => CellValue::Freed,
            MayPredicate::OwnForg => CellValue::Mv,
            MayPredicate::RepeatDrop => unreachable!("handled above"),
        };
        if atom.leq(post.value_of(allocation)) || self.opaque_memory_state_taint_nodes.contains(node_id) {
            Truth::Unknown
        } else { Truth::False }
    }

    pub(crate) fn allocation_label_hold(&self, node_id: &str, allocation: &str, p: LabelPredicate) -> Truth {
        let Some(node) = self.nodes.get(node_id) else { return Truth::False; };
        let mut acc = Truth::False;
        for label in &node.allocation_labels {
            if label.allocation != allocation {
                continue;
            }
            let matches = match p {
                LabelPredicate::Alloc => label.predicate == EventKind::Alloc,
                LabelPredicate::Drop => label.predicate == EventKind::Drop,
                LabelPredicate::Read => label.predicate == EventKind::Read,
                LabelPredicate::Write => label.predicate == EventKind::Write,
                LabelPredicate::Use => matches!(label.predicate, EventKind::Use | EventKind::Read | EventKind::Write),
                LabelPredicate::AllocatorMismatch => {
                    if label.predicate != EventKind::Drop {
                        false
                    } else {
                        let allocator = self.allocations
                            .get(allocation)
                            .and_then(|a| a.allocator_contract.as_ref())
                            .map(|c| c.family.as_str())
                            .unwrap_or("unknown");
                        let deallocator = label.deallocator_contract.as_ref()
                            .map(|c| c.family.as_str())
                            .unwrap_or("unknown");
                        allocator == "unknown" || deallocator == "unknown" || allocator != deallocator
                    }
                },
            };
            if !matches {
                continue;
            }
            let value = match label.certainty {
                AllocationEventCertainty::MayAbstract => Truth::Unknown,
            };
            acc = acc.join(value);
        }
        if matches!(p, LabelPredicate::AllocatorMismatch) {
            let allocator = self.allocations
                .get(allocation)
                .and_then(|a| a.allocator_contract.as_ref())
                .map(|c| c.family.as_str())
                .unwrap_or("unknown");
            let realloc_consumer_mismatch = self.reallocation_boundaries.iter().any(|record| {
                record.node == node_id
                    && record.source_allocation == allocation
                    && record.basis == "rust_foreign_decl_c_realloc_allocptr_family_v2"
                    && record.operation == "realloc"
                    && record.family == "c_malloc"
                    && (allocator == "unknown" || allocator != record.family)
            });
            if realloc_consumer_mismatch {
                acc = acc.join(Truth::Unknown);
            }
        }
        if self.opaque_memory_effect_nodes.contains(node_id) || (self.allocations.contains_key(allocation)
            && self.projected_store_uncertainty.get(node_id)
                .is_some_and(|record| record.may_have_unbound_allocation_event(p)))
        { acc = acc.join(Truth::Unknown); }
        acc
    }
}

impl Kripke {
    pub fn from_annotated_icfg(input: AnnotatedIcfg) -> Result<Self, String> {
        Self::from_annotated_icfg_with_overlays(
            input,
            PanicLifecycleOverlay::new(),
            None,
        )
    }

    pub fn from_annotated_icfg_with_panic_lifecycle(
        input: AnnotatedIcfg,
        panic_lifecycle: PanicLifecycleOverlay,
    ) -> Result<Self, String> {
        Self::from_annotated_icfg_with_overlays(input, panic_lifecycle, None)
    }

    pub fn from_annotated_icfg_with_overlays(
        input: AnnotatedIcfg,
        panic_lifecycle: PanicLifecycleOverlay,
        typed_edges: Option<Vec<TypedEdgeRecord>>,
    ) -> Result<Self, String> {
        Self::from_annotated_icfg_with_all_overlays(
            input,
            panic_lifecycle,
            typed_edges,
            SourceProvenanceOverlay::new(),
        )
    }

    pub fn from_annotated_icfg_with_all_overlays(
        input: AnnotatedIcfg,
        panic_lifecycle: PanicLifecycleOverlay,
        typed_edges: Option<Vec<TypedEdgeRecord>>,
        source_provenance: SourceProvenanceOverlay,
    ) -> Result<Self, String> {
        Self::from_annotated_icfg_with_all_overlays_and_existence_guards(
            input,
            panic_lifecycle,
            typed_edges,
            source_provenance,
            None,
        )
    }

    pub fn from_annotated_icfg_with_all_overlays_and_existence_guards(
        input: AnnotatedIcfg,
        panic_lifecycle: PanicLifecycleOverlay,
        typed_edges: Option<Vec<TypedEdgeRecord>>,
        source_provenance: SourceProvenanceOverlay,
        allocation_existence_guards: Option<AllocationExistenceGuardOverlay>,
    ) -> Result<Self, String> {
        Self::from_annotated_icfg_with_all_diagnostic_overlays(
            input,
            panic_lifecycle,
            typed_edges,
            source_provenance,
            allocation_existence_guards,
            None,
            None,
        )
    }

    pub fn from_annotated_icfg_with_all_diagnostic_overlays(
        input: AnnotatedIcfg,
        panic_lifecycle: PanicLifecycleOverlay,
        typed_edges: Option<Vec<TypedEdgeRecord>>,
        source_provenance: SourceProvenanceOverlay,
        allocation_existence_guards: Option<AllocationExistenceGuardOverlay>,
        reallocation_boundaries: Option<ReallocationBoundaryOverlay>,
        conditional_reallocations: Option<ConditionalReallocationOverlay>,
    ) -> Result<Self, String> {
        Self::from_annotated_icfg_with_projected_stores(
            input, panic_lifecycle, typed_edges, source_provenance, allocation_existence_guards,
            reallocation_boundaries, conditional_reallocations, None,
        )
    }

    pub fn from_annotated_icfg_with_projected_stores(
        input: AnnotatedIcfg,
        panic_lifecycle: PanicLifecycleOverlay,
        typed_edges: Option<Vec<TypedEdgeRecord>>,
        source_provenance: SourceProvenanceOverlay,
        allocation_existence_guards: Option<AllocationExistenceGuardOverlay>,
        reallocation_boundaries: Option<ReallocationBoundaryOverlay>,
        conditional_reallocations: Option<ConditionalReallocationOverlay>,
        projected_stores: Option<Vec<ProjectedStoreUncertainty>>,
    ) -> Result<Self, String> {
        if !matches!(input.schema_version, 1 | 2 | 3) {
            return Err(format!(
                "unsupported annotated ICFG schema_version {}; expected 1, 2 or 3",
                input.schema_version
            ));
        }
        // Schema 3 has the allocation-aware schema 2 base plus the mandatory
        // uncertainty relation. Keep the existing base-capability checks.
        let schema_version = input.schema_version.min(2);
        let llvm_memory_effects = input.llvm_memory_effects.clone();
        let svf_solved_points_to = input.svf_solved_points_to.clone();
        let capabilities: BTreeSet<String> = input.capabilities.iter().cloned().collect();
        let projected_required = input.schema_version == 3;
        if projected_required != capabilities.contains(PROJECTED_STORE_UNCERTAINTY_CAPABILITY)
            || projected_required != projected_stores.is_some()
            || (projected_required && (!capabilities.contains("allocation_state_v1")
                || projected_stores.as_ref().is_some_and(Vec::is_empty)))
        {
            return Err("invalid or missing projected-store uncertainty capability/payload".into());
        }
        let has_allocation_contracts = capabilities.contains("allocation_contracts_v1");
        let has_allocation_contracts_v2 = capabilities.contains("allocation_contracts_v2");
        let has_allocation_contracts_v3 = capabilities.contains("allocation_contracts_v3");
        let has_allocation_contracts_v4 = capabilities.contains("allocation_contracts_v4");
        let has_allocation_state = capabilities.contains("allocation_state_v1");
        let has_allocation_disposition = capabilities.contains("allocation_disposition_v1");
        let has_allocation_disposition_v2 = capabilities.contains("allocation_disposition_v2");
        let has_external_deallocation_effects = capabilities.contains("external_deallocation_effects_v1");
        let has_external_formal_memory_effects_v1 = capabilities.contains("external_formal_memory_effects_v1");
        let has_external_formal_memory_effects_v2 = capabilities.contains("external_formal_memory_effects_v2");
        let has_ene1 = capabilities.contains("external_negative_evidence_v1");
        if has_ene1 != !input.external_negative_evidence.is_empty()
            || (has_ene1 && (schema_version != 2 || !capabilities.contains("mir_semantics_v2") || !capabilities.contains("llvm_memory_effects_v1"))) {
            return Err("ENE1 requires atomic nonempty payload, schema v2, MIR and LLVM evidence".into());
        }
        let has_err1 = capabilities.contains("external_return_relations_v1");
        if has_err1 != !input.external_return_relations.is_empty()
            || has_err1 != !input.external_return_call_bindings.is_empty() {
            return Err("ERR1 capability, relations and call bindings must appear together".into());
        }
        if has_err1 && (schema_version != 2 || !capabilities.contains("mir_semantics_v2")) {
            return Err("ERR1 requires schema v2 and mir_semantics_v2".into());
        }
        let has_llvm_memory_effects = capabilities.contains("llvm_memory_effects_v1");
        let has_svf_solved_points_to = capabilities.contains("svf_solved_points_to_v1");
        let has_ffi_argument_identity = capabilities.contains("ffi_argument_identity_v1");
        let has_typed_edge_flow = capabilities.contains("typed_edge_flow_v1");
        let has_source_provenance = capabilities.contains("source_provenance_v1");
        let has_allocation_existence_guards = capabilities.contains("allocation_existence_guards_v1");
        if has_allocation_existence_guards != allocation_existence_guards.is_some() {
            return Err("allocation_existence_guards_v1 capability and allocation_existence_guards payload must appear together".into());
        }
        if has_allocation_existence_guards && schema_version != 2 {
            return Err("allocation_existence_guards_v1 requires annotated ICFG schema v2".into());
        }
        if has_allocation_existence_guards
            && (!has_allocation_state || !capabilities.contains("mir_semantic_labels_v1"))
        {
            return Err("allocation_existence_guards_v1 requires allocation_state_v1 and mir_semantic_labels_v1".into());
        }
        let has_reallocation_boundaries = capabilities.contains("reallocation_boundaries_v1");
        let has_reallocation_boundaries_v2 = capabilities.contains("reallocation_boundaries_v2");
        if has_reallocation_boundaries_v2 && !has_reallocation_boundaries {
            return Err("reallocation_boundaries_v2 extends reallocation_boundaries_v1; both capabilities are required".into());
        }
        if has_reallocation_boundaries != reallocation_boundaries.is_some() {
            return Err("reallocation_boundaries_v1 capability and reallocation_boundaries payload must appear together".into());
        }
        if has_reallocation_boundaries && (schema_version != 2 || !has_allocation_state) {
            return Err("reallocation_boundaries_v1 requires schema v2 and allocation_state_v1".into());
        }
        if has_reallocation_boundaries_v2
            && (!has_allocation_contracts || !capabilities.contains("mir_semantics_v2"))
        {
            return Err("reallocation_boundaries_v2 requires allocation_contracts_v1 and mir_semantics_v2".into());
        }
        let has_conditional_reallocations = capabilities.contains("conditional_reallocations_v1");
        let has_conditional_reallocations_v2 = capabilities.contains("conditional_reallocations_v2");
        if has_conditional_reallocations != conditional_reallocations.is_some() {
            return Err("conditional_reallocations_v1 capability and conditional_reallocations payload must appear together".into());
        }
        if has_conditional_reallocations_v2 && !has_conditional_reallocations {
            return Err("conditional_reallocations_v2 strengthens conditional_reallocations_v1; both capabilities are required".into());
        }
        if has_conditional_reallocations
            && (schema_version != 2
                || !has_allocation_state
                || !has_reallocation_boundaries
                || !has_allocation_existence_guards
                || !capabilities.contains("mir_semantic_labels_v1")
                || !capabilities.contains("typed_edge_flow_v1"))
        {
            return Err("conditional_reallocations_v1 requires schema v2, allocation_state_v1, reallocation_boundaries_v1, allocation_existence_guards_v1, mir_semantic_labels_v1, and typed_edge_flow_v1".into());
        }
        if has_typed_edge_flow != typed_edges.is_some() {
            return Err("typed_edge_flow_v1 capability and typed_edges payload must appear together".into());
        }
        if has_typed_edge_flow && schema_version != 2 {
            return Err("typed_edge_flow_v1 requires annotated ICFG schema v2".into());
        }
        if has_source_provenance && schema_version != 2 {
            return Err("source_provenance_v1 requires annotated ICFG schema v2".into());
        }
        if has_source_provenance != !source_provenance.is_empty() {
            return Err("source_provenance_v1 capability and node provenance overlay must appear together".into());
        }
        if has_ffi_argument_identity != !input.ffi_argument_identity.is_empty() {
            return Err("ffi_argument_identity_v1 capability and evidence records must appear together".into());
        }
        if has_llvm_memory_effects != input.llvm_memory_effects.is_some() {
            return Err("llvm_memory_effects_v1 capability and embedded evidence must appear together".into());
        }
        if has_svf_solved_points_to != input.svf_solved_points_to.is_some() {
            return Err("svf_solved_points_to_v1 capability and embedded evidence must appear together".into());
        }
        if let Some(evidence) = input.llvm_memory_effects.as_ref() {
            validate_embedded_llvm_effects(evidence)?;
        }
        if let Some(evidence) = input.svf_solved_points_to.as_ref() {
            validate_embedded_svf_pts(evidence)?;
        }
        if has_allocation_contracts && schema_version != 2 {
            return Err("allocation_contracts_v1 requires annotated ICFG schema v2".into());
        }
        if has_allocation_contracts_v2 && schema_version != 2 {
            return Err("allocation_contracts_v2 requires annotated ICFG schema v2".into());
        }
        if has_allocation_contracts_v2 && !has_allocation_contracts {
            return Err("allocation_contracts_v2 is a refinement of allocation_contracts_v1 and requires both artifact capabilities".into());
        }
        if has_allocation_contracts_v3 && schema_version != 2 {
            return Err("allocation_contracts_v3 requires annotated ICFG schema v2".into());
        }
        if has_allocation_contracts_v3 && (!has_allocation_contracts || !has_allocation_contracts_v2) {
            return Err("allocation_contracts_v3 refines allocation_contracts_v2 and requires allocation_contracts_v1 + allocation_contracts_v2 + allocation_contracts_v3".into());
        }
        if has_allocation_contracts_v4 && schema_version != 2 {
            return Err("allocation_contracts_v4 requires annotated ICFG schema v2".into());
        }
        if has_allocation_contracts_v4 && (!has_allocation_contracts || !has_allocation_contracts_v2) {
            return Err("allocation_contracts_v4 refines allocation_contracts_v2 and requires allocation_contracts_v1 + allocation_contracts_v2 + allocation_contracts_v4".into());
        }
        if has_allocation_state && schema_version != 2 {
            return Err("allocation_state_v1 requires annotated ICFG schema v2".into());
        }
        if has_allocation_disposition && schema_version != 2 {
            return Err("allocation_disposition_v1 requires annotated ICFG schema v2".into());
        }
        if has_allocation_disposition_v2 && schema_version != 2 {
            return Err("allocation_disposition_v2 requires annotated ICFG schema v2".into());
        }
        if has_allocation_disposition_v2 && !has_allocation_disposition {
            return Err(
                "allocation_disposition_v2 refines allocation_disposition_v1 and requires both artifact capabilities"
                    .into(),
            );
        }
        if has_external_deallocation_effects && schema_version != 2 {
            return Err("external_deallocation_effects_v1 requires annotated ICFG schema v2".into());
        }
        if has_external_formal_memory_effects_v1 && has_external_formal_memory_effects_v2 {
            return Err("external_formal_memory_effects_v1 and external_formal_memory_effects_v2 are mutually exclusive".into());
        }
        let has_external_formal_memory_effects =
            has_external_formal_memory_effects_v1 || has_external_formal_memory_effects_v2;
        if has_external_formal_memory_effects != !input.external_formal_memory_effects.is_empty() {
            return Err("exactly one external_formal_memory_effects_v1/v2 capability and evidence records must appear together".into());
        }
        if has_external_formal_memory_effects
            && (schema_version != 2 || !capabilities.contains("mir_semantics_v2"))
        {
            return Err("external_formal_memory_effects_v1/v2 requires annotated ICFG schema v2 and mir_semantics_v2".into());
        }
        if has_llvm_memory_effects && schema_version != 2 {
            return Err("llvm_memory_effects_v1 requires annotated ICFG schema v2".into());
        }
        if has_svf_solved_points_to && schema_version != 2 {
            return Err("svf_solved_points_to_v1 requires annotated ICFG schema v2".into());
        }
        if has_ffi_argument_identity && schema_version != 2 {
            return Err("ffi_argument_identity_v1 requires annotated ICFG schema v2".into());
        }
        let has_mir_semantic_labels = capabilities.contains("mir_semantic_labels_v1");
        if has_mir_semantic_labels && schema_version != 2 {
            return Err("mir_semantic_labels_v1 requires annotated ICFG schema v2".into());
        }
        let has_mir_semantics_v2 = capabilities.contains("mir_semantics_v2");
        if has_mir_semantics_v2 && !has_mir_semantic_labels {
            return Err("mir_semantics_v2 requires mir_semantic_labels_v1 so the active transfer profile is auditable".into());
        }
        if capabilities.contains("panic_unwind_lifecycle_v1")
            && (schema_version != 2 || !has_mir_semantics_v2)
        {
            return Err("panic_unwind_lifecycle_v1 requires schema v2 and mir_semantics_v2".into());
        }
        let has_panic_lifecycle_state = capabilities.contains("panic_lifecycle_state_v1");
        let has_panic_lifecycle_state_v2 = capabilities.contains("panic_lifecycle_state_v2");
        if has_panic_lifecycle_state
            && (schema_version != 2 || !capabilities.contains("panic_unwind_lifecycle_v1"))
        {
            return Err("panic_lifecycle_state_v1 requires schema v2 and panic_unwind_lifecycle_v1".into());
        }
        if has_panic_lifecycle_state_v2 && !has_panic_lifecycle_state {
            return Err("panic_lifecycle_state_v2 refines panic_lifecycle_state_v1; the artifact must declare both capabilities".into());
        }

        let mut variables = BTreeMap::new();
        for v in input.variables {
            if variables.insert(v.id.clone(), v).is_some() {
                return Err("duplicate program-variable id in annotated ICFG".into());
            }
        }
        if variables.is_empty() {
            return Err("annotated ICFG contains no program variables".into());
        }

        let mut allocations = BTreeMap::new();
        for allocation in input.allocations {
            if has_allocation_contracts && allocation.allocator_contract.is_none() {
                return Err(format!(
                    "artifact declares allocation_contracts_v1 but allocation '{}' is missing allocator_contract",
                    allocation.id
                ));
            }
            if let Some(contract) = allocation.allocator_contract.as_ref() {
                validate_contract(contract, "allocator_contract")?;
            }
            if allocation.id.is_empty() {
                return Err("empty abstract-allocation id in annotated ICFG".into());
            }
            if allocations.insert(allocation.id.clone(), allocation).is_some() {
                return Err("duplicate abstract-allocation id in annotated ICFG".into());
            }
        }
        let mut nodes = BTreeMap::new();
        for n in input.nodes {
            if !has_mir_semantic_labels && !n.semantic_labels.is_empty() {
                return Err(format!("node '{}' contains structural MIR labels without capability mir_semantic_labels_v1", n.id));
            }
            for label in &n.semantic_labels {
                if !valid_structural_label(label) {
                    return Err(format!("node '{}' contains invalid structural MIR label '{}'", n.id, label));
                }
            }
            validate_memory(&n.id, "pre", &n.pre, &variables)?;
            validate_memory(&n.id, "post", &n.post, &variables)?;
            if has_allocation_state {
                let allocation_post = n.allocation_post.as_ref().ok_or_else(|| {
                    format!(
                        "artifact declares allocation_state_v1 but node '{}' is missing allocation_post",
                        n.id
                    )
                })?;
                validate_allocation_memory(&n.id, allocation_post, &allocations)?;
            } else if let Some(allocation_post) = n.allocation_post.as_ref() {
                validate_allocation_memory(&n.id, allocation_post, &allocations)?;
            }
            if nodes.insert(n.id.clone(), n).is_some() {
                return Err("duplicate node id in annotated ICFG".into());
            }
        }
        if !nodes.contains_key(&input.entry) {
            return Err(format!("entry node '{}' is not present", input.entry));
        }

        for node in nodes.values() {
            for succ in &node.successors {
                if !nodes.contains_key(succ) {
                    return Err(format!("node '{}' references missing successor '{}'", node.id, succ));
                }
            }
            for label in &node.labels {
                if !variables.contains_key(&label.variable) {
                    return Err(format!("node '{}' label references undeclared variable '{}'", node.id, label.variable));
                }
            }
            for label in &node.allocation_labels {
                if !allocations.contains_key(&label.allocation) {
                    return Err(format!(
                        "node '{}' allocation label references undeclared allocation '{}'",
                        node.id, label.allocation
                    ));
                }
                if has_allocation_contracts && label.predicate == EventKind::Drop
                    && label.deallocator_contract.is_none()
                {
                    return Err(format!(
                        "artifact declares allocation_contracts_v1 but node '{}' drop label for '{}' is missing deallocator_contract",
                        node.id, label.allocation
                    ));
                }
                if let Some(contract) = label.deallocator_contract.as_ref() {
                    validate_contract(contract, "deallocator_contract")?;
                    if has_allocation_contracts_v2 && label.predicate == EventKind::Drop {
                        validate_v2_deallocator_contract(
                            contract,
                            "deallocator_contract",
                            has_allocation_contracts_v3,
                            has_allocation_contracts_v4,
                        )?;
                    }
                }
            }
            if !has_allocation_disposition && !node.allocation_disposition.is_empty() {
                return Err(format!(
                    "node '{}' contains allocation disposition records without capability allocation_disposition_v1",
                    node.id
                ));
            }
            for record in &node.allocation_disposition {
                if !allocations.contains_key(&record.allocation) {
                    return Err(format!(
                        "node '{}' disposition record references undeclared allocation '{}'",
                        node.id, record.allocation
                    ));
                }
                validate_allocation_disposition_record(record, has_allocation_disposition_v2)?;
                for variable in [record.source_variable.as_ref(), record.target_variable.as_ref()]
                    .into_iter()
                    .flatten()
                {
                    if !variables.contains_key(variable) {
                        return Err(format!(
                            "node '{}' disposition record references undeclared variable '{}'",
                            node.id, variable
                        ));
                    }
                }
            }

            for (kind, identity) in [
                ("identity", node.identity.as_ref()),
                ("event_identity", node.event_identity.as_ref()),
            ] {
                if let Some(identity) = identity {
                    for relation in identity.points_to.iter().chain(&identity.access_bases) {
                        if !variables.contains_key(&relation.variable) {
                            return Err(format!(
                                "node '{}' {kind} relation references undeclared variable '{}'",
                                node.id, relation.variable
                            ));
                        }
                        for allocation in &relation.allocations {
                            if !allocations.contains_key(allocation) {
                                return Err(format!(
                                    "node '{}' {kind} relation references undeclared allocation '{}'",
                                    node.id, allocation
                                ));
                            }
                        }
                    }
                }
            }
        }

        if has_source_provenance {
            validate_source_provenance_overlay(&source_provenance, &nodes, &allocations)?;
        } else if !source_provenance.is_empty() {
            return Err("source provenance records require capability source_provenance_v1".into());
        }
        validate_external_negative_evidence(&input.external_negative_evidence, input.llvm_memory_effects.as_ref(), &variables, &nodes)?;
        validate_external_return_relations(
            &input.external_return_relations, &input.external_return_call_bindings,
            &variables, &nodes, &allocations,
        )?;

        let allocation_existence_guards = allocation_existence_guards.unwrap_or_default();
        if has_allocation_existence_guards {
            validate_allocation_existence_guards(
                &allocation_existence_guards,
                &variables,
                &allocations,
                &nodes,
            )?;
        } else if !allocation_existence_guards.is_empty() {
            return Err("allocation existence-guard records require capability allocation_existence_guards_v1".into());
        }

        if !has_external_deallocation_effects && !input.external_deallocation_effects.is_empty() {
            return Err("external deallocation-effect records require capability external_deallocation_effects_v1".into());
        }
        let typed_edges = typed_edges.unwrap_or_default();
        if has_typed_edge_flow {
            validate_typed_edge_relation(&typed_edges, &nodes)?;
        }

        let mut external_deallocation_effects = BTreeMap::new();
        for record in input.external_deallocation_effects {
            if !nodes.contains_key(&record.node) {
                return Err(format!("external deallocation-effect record references unknown node '{}'", record.node));
            }
            if !record.node.starts_with("dummyCall::") {
                return Err(format!("external deallocation-effect record must reference a dummyCall node, got '{}'", record.node));
            }
            if record.callee.is_empty() {
                return Err("external deallocation-effect record has empty callee".into());
            }
            validate_external_deallocation_effect(&record, has_llvm_memory_effects)?;
            if external_deallocation_effects.insert(record.node.clone(), record).is_some() {
                return Err("duplicate external deallocation-effect record for node".into());
            }
        }

        let mut external_formal_memory_effects = Vec::new();
        let mut seen_external_formal_memory_effects = BTreeSet::new();
        let external_formal_memory_effects_version = if has_external_formal_memory_effects_v2 {
            ExternalFormalMemoryEffectsVersion::V2
        } else {
            ExternalFormalMemoryEffectsVersion::V1
        };
        for record in input.external_formal_memory_effects {
            validate_external_formal_memory_effect(
                &record,
                external_formal_memory_effects_version,
                &variables,
                &nodes,
            )?;
            let key = (
                record.node.clone(),
                record.callee.clone(),
                record.formal_index,
                record.access.clone(),
            );
            if !seen_external_formal_memory_effects.insert(key) {
                return Err("duplicate external formal memory-effect record".into());
            }
            external_formal_memory_effects.push(record);
        }

        let mut ffi_argument_identity = BTreeMap::new();
        for record in input.ffi_argument_identity {
            if !nodes.contains_key(&record.node) {
                return Err(format!("ffi argument-identity record references unknown node '{}'", record.node));
            }
            if !record.node.starts_with("dummyCall::") {
                return Err(format!("ffi argument-identity record must reference a dummyCall node, got '{}'", record.node));
            }
            if record.callee.is_empty() || record.callsite.is_empty() {
                return Err("ffi argument-identity record requires non-empty callee/callsite".into());
            }
            if !variables.contains_key(&record.actual_variable) {
                return Err(format!("ffi argument-identity actual variable is undeclared: '{}'", record.actual_variable));
            }
            if !variables.contains_key(&record.formal_variable) {
                return Err(format!("ffi argument-identity formal variable is undeclared: '{}'", record.formal_variable));
            }
            if record.certainty != "may_abstract"
                || record.basis != "crema_bmulti_actual_formal_identity_v1"
                || record.formal_mapping_basis != "svf_formal_arg_index_v1"
            {
                return Err(format!(
                    "ffi argument-identity invalid proof tuple at '{}' arg {}",
                    record.node, record.arg_index
                ));
            }
            if record.allocations.is_empty() {
                return Err(format!(
                    "ffi argument-identity record must carry at least one MAY allocation at '{}' arg {}",
                    record.node, record.arg_index
                ));
            }
            let mut seen_allocations = BTreeSet::new();
            for allocation in &record.allocations {
                if !allocations.contains_key(allocation) {
                    return Err(format!("ffi argument-identity record references undeclared allocation '{}'", allocation));
                }
                if !seen_allocations.insert(allocation.clone()) {
                    return Err(format!("ffi argument-identity record has duplicate allocation '{}'", allocation));
                }
            }
            let mut pts = record.svf_may_points_to.clone();
            pts.sort_unstable();
            pts.dedup();
            if pts != record.svf_may_points_to {
                return Err(format!("ffi argument-identity SVF MAY set must be sorted/unique at '{}' arg {}", record.node, record.arg_index));
            }
            if !record.svf_may_points_to.is_empty()
                && record.svf_points_to_basis.as_deref() != Some("svf_andersen_wave_diff_may_v1")
            {
                return Err(format!("ffi argument-identity nonempty SVF MAY set lacks Andersen basis at '{}' arg {}", record.node, record.arg_index));
            }
            if record.svf_points_to_basis.as_deref().is_some_and(|b| b != "svf_andersen_wave_diff_may_v1") {
                return Err(format!("ffi argument-identity has unsupported SVF points-to basis at '{}' arg {}", record.node, record.arg_index));
            }
            let key = (record.node.clone(), record.arg_index);
            if ffi_argument_identity.insert(key, record).is_some() {
                return Err("duplicate ffi argument-identity record for node/arg_index".into());
            }
        }

        if has_panic_lifecycle_state {
            for node_id in nodes.keys() {
                if !panic_lifecycle.contains_key(node_id) {
                    return Err(format!(
                        "artifact declares panic_lifecycle_state_v1 but node '{node_id}' is missing panic_lifecycle"
                    ));
                }
            }
        } else if !panic_lifecycle.is_empty() {
            return Err("panic lifecycle records require capability panic_lifecycle_state_v1".into());
        }
        if has_panic_lifecycle_state_v2 {
            for node_id in nodes.keys() {
                if panic_lifecycle.coverage_at(node_id).is_none() {
                    return Err(format!(
                        "artifact declares panic_lifecycle_state_v2 but node '{node_id}' is missing panic_lifecycle_coverage"
                    ));
                }
            }
        } else if !panic_lifecycle.coverage_is_empty() {
            return Err("panic lifecycle coverage requires capability panic_lifecycle_state_v2".into());
        }
        for (node_id, records) in &panic_lifecycle {
            if !nodes.contains_key(node_id) {
                return Err(format!("panic lifecycle overlay references unknown node '{node_id}'"));
            }
            let mut seen = BTreeSet::new();
            for record in records {
                if !allocations.contains_key(&record.allocation) {
                    return Err(format!(
                        "node '{node_id}' panic lifecycle record references undeclared allocation '{}'",
                        record.allocation
                    ));
                }
                if !seen.insert(record.allocation.clone()) {
                    return Err(format!(
                        "node '{node_id}' has duplicate panic lifecycle record for allocation '{}'",
                        record.allocation
                    ));
                }
            }
        }

        if let Some(records) = reallocation_boundaries.as_deref() {
            validate_reallocation_boundaries(
                records,
                &variables,
                &allocations,
                &nodes,
                &allocation_existence_guards,
                has_reallocation_boundaries_v2,
            )?;
        }
        let reallocation_boundaries = reallocation_boundaries.unwrap_or_default();
        if let Some(records) = conditional_reallocations.as_deref() {
            validate_conditional_reallocations(
                records,
                &variables,
                &allocations,
                &nodes,
                &reallocation_boundaries,
                &allocation_existence_guards,
                has_conditional_reallocations_v2,
            )?;
        }
        let conditional_reallocations = conditional_reallocations.unwrap_or_default();

        let mut projected_store_uncertainty = BTreeMap::new();
        for record in projected_stores.unwrap_or_default() {
            let Some(node) = nodes.get(&record.node) else {
                return Err("projected-store uncertainty references an unknown node".into());
            };
            if !record.valid()
                || (record.post_identity_incomplete && !record.event_identity_incomplete)
                || (record.post_identity_incomplete && node.identity.is_none())
                || (record.event_identity_incomplete && node.event_identity.is_none())
                || node.labels.iter().any(|label| !record.event_kinds.contains(&label.predicate))
                || (record.event_kinds.contains(&EventKind::Alloc)
                    && !node.allocation_labels.iter().any(|label| label.predicate == EventKind::Alloc))
                || (!record.allocation_drop_possible
                    && node.allocation_labels.iter().any(|label| label.predicate == EventKind::Drop))
                || projected_store_uncertainty.insert(record.node.clone(), record).is_some()
            {
                return Err("invalid or duplicate projected-store uncertainty record".into());
            }
        }
        for (node_id, record) in &projected_store_uncertainty {
            for successor in &nodes[node_id].successors {
                let next = projected_store_uncertainty.get(successor);
                if (record.top_default && !next.is_some_and(|next| next.top_default))
                    || (record.post_identity_incomplete && !next.is_some_and(|next| next.post_identity_incomplete))
                {
                    return Err(format!("projected-store uncertainty is lost on {node_id} -> {successor}"));
                }
            }
        }
        for record in &conditional_reallocations {
            if [&record.reallocation_node, &record.outcome_switch_node].iter().any(|node| {
                projected_store_uncertainty.get(*node).is_some_and(|state| state.event_identity_incomplete)
            }) {
                return Err("conditional realloc requires allocation provenance that is incomplete after a projected store".into());
            }
        }

        Ok(Self {
            schema_version, entry: input.entry, capabilities, variables, allocations, nodes,
            source_provenance, allocation_existence_guards, reallocation_boundaries, conditional_reallocations, typed_edges, external_deallocation_effects, external_formal_memory_effects, ffi_argument_identity,
            llvm_memory_effects, svf_solved_points_to, panic_lifecycle,
            rust_call_return_relations: Vec::new(),
            rust_call_unwind_relations:vec![],rust_unwind_edge_scopes:vec![],rust_return_to_unwind:BTreeMap::new(),rust_unwind_scope_index:BTreeMap::new(),
            opaque_memory_effect_nodes: BTreeSet::new(),
            opaque_memory_state_taint_nodes: BTreeSet::new(),
            projected_store_uncertainty,
        })
    }

    /// Diagnostic-only producer-certified unwind overlays; truth ignores them.
    pub fn with_rust_unwind_overlays(mut self,
        relations:Option<RustCallUnwindRelationOverlay>, scopes:Option<RustUnwindEdgeScopeOverlay>,
    ) -> Result<Self,String> {
        let has=self.capabilities.contains("rust_call_unwind_relation_v1");
        let scope_has=self.capabilities.contains("rust_unwind_edge_scope_v1");
        if has!=relations.is_some() || scope_has!=scopes.is_some() {return Err("unwind capability and payload must appear together".into())}
        if (has || scope_has) && (self.schema_version!=2 || !self.capabilities.contains("typed_edge_flow_v1")
            || !self.capabilities.contains("rust_call_return_relation_v1")) {return Err("unwind overlay requires schema v2, typed edges and return relations".into())}
        if scope_has && !has {return Err("unwind scope requires unwind relations".into())}
        let relations=relations.unwrap_or_default();let scopes=scopes.unwrap_or_default();
        // Reuse the strict wire validators for typed builders as well.
        rust_call_unwind_relation_overlay_from_json(&serde_json::json!({"rust_call_unwind_relations":relations}))?;
        rust_unwind_edge_scope_overlay_from_json(&serde_json::json!({"rust_unwind_edge_scopes":scopes}))?;
        let mut claimed=BTreeMap::<(String,String),BTreeSet<RustUnwindActivation>>::new();
        let mut mapping=BTreeMap::new();
        for (uid,u) in relations.iter().enumerate() {
            let matched:Vec<_>=self.rust_call_return_relations.iter().enumerate().filter(|(_,r)|
                r.unwind_activation()==u.activation() && r.callee_entry_node==u.callee_entry_node).collect();
            if matched.len()!=1 {return Err("unwind activation lacks unique matching F3 relation".into())}
            mapping.insert(matched[0].0,uid);
            for node in [&u.call_node,&u.dummy_call_node,&u.callee_entry_node] {
                if !self.nodes.contains_key(node) {return Err("unwind activation references missing node".into())}
            }
            for e in &u.unwind_edges {
                if !self.nodes.contains_key(&e.source_node) || !self.nodes.contains_key(&e.destination_node) {return Err("unwind edge references missing node".into())}
                if !self.typed_edges.iter().any(|t|t.source==e.source_node && t.destination==e.destination_node && t.flow==TypedEdgeFlow::Unwind) {return Err("unwind edge lacks typed Unwind flow".into())}
                claimed.entry((e.source_node.clone(),e.destination_node.clone())).or_default().insert(u.activation());
            }
        }
        if has && mapping.len()!=self.rust_call_return_relations.len() {return Err("incomplete unwind activation classification".into())}
        let pairs:BTreeSet<_>=self.typed_edges.iter().filter(|e|e.flow==TypedEdgeFlow::Unwind).map(|e|(e.source.clone(),e.destination.clone())).collect();
        let mut scope_index=BTreeMap::new();
        for (id,s) in scopes.iter().enumerate() {
            let pair=(s.source_node.clone(),s.destination_node.clone());
            if !pairs.contains(&pair) || scope_index.insert(pair.clone(),id).is_some() {return Err("foreign or duplicate unwind scope edge".into())}
            if s.scope==RustUnwindEdgeScope::RustActivationBoundary {
                let listed:BTreeSet<_>=s.activation.as_ref().unwrap().iter().cloned().collect();
                if claimed.get(&pair)!=Some(&listed) {return Err("unwind scope activation membership mismatch".into())}
            } else if claimed.contains_key(&pair) {return Err("certified unwind edge is not a Rust boundary".into())}
        }
        if scope_has && scope_index.keys().cloned().collect::<BTreeSet<_>>()!=pairs {return Err("incomplete unwind scope coverage".into())}
        self.rust_call_unwind_relations=relations;self.rust_unwind_edge_scopes=scopes;
        self.rust_return_to_unwind=mapping;self.rust_unwind_scope_index=scope_index;
        Ok(self)
    }

    /// Install evidence only after validation against the original producer graph.
    /// Read post-state only. Event summaries and unrelated caller locals are
    /// deliberately insufficient to establish the returned value identity.
    pub(crate) fn exact_identity_at(&self, node: &str, variable: &str, fields: &[usize], allocation: &str) -> bool {
        let Some(identity) = self.nodes.get(node).and_then(|n| n.identity.as_ref()) else { return false; };
        if fields.is_empty() {
            return identity.points_to.iter().any(|p| p.variable == variable && p.allocations.iter().any(|a| a == allocation));
        }
        let Some((scope, local)) = variable.strip_prefix("rust::").and_then(|v| v.rsplit_once("::Local(_")) else {return false;};
        let Some(local) = local.strip_suffix(')').and_then(|v| v.parse::<u64>().ok()) else {return false;};
        identity.place_points_to.iter().any(|p| {
            let place=&p["place"];
            place["base"]["kind"] == "rust" && place["base"]["function"] == scope && place["base"]["local"] == local
                && place["projection"].as_array().is_some_and(|ps| ps.len()==fields.len() && ps.iter().zip(fields).all(|(p,i)| p["kind"]=="field" && p["index"].as_u64()==Some(*i as u64)))
                && p["allocations"].as_array().is_some_and(|a| a.iter().any(|a| a.as_str()==Some(allocation)))
        })
    }

    pub fn with_rust_call_return_relations(
        mut self,
        relations: Option<RustCallReturnRelationOverlay>,
    ) -> Result<Self, String> {
        let has_capability = self.capabilities.contains("rust_call_return_relation_v1");
        if has_capability != relations.is_some() {
            return Err("rust_call_return_relation_v1 capability and rust_call_return_relations payload must appear together".into());
        }
        if has_capability && (self.schema_version != 2
            || !self.capabilities.contains("typed_edge_flow_v1")
            || !self.capabilities.contains("mir_semantics_v2")) {
            return Err("rust_call_return_relation_v1 requires schema v2, typed_edge_flow_v1 and mir_semantics_v2".into());
        }
        let records = relations.unwrap_or_default();
        validate_rust_call_return_relation_shape(&records)?;
        let normal_edges: BTreeSet<_> = self.typed_edges.iter()
            .filter(|edge| edge.flow == TypedEdgeFlow::Normal)
            .map(|edge| (edge.source.as_str(), edge.destination.as_str())).collect();
        let mut calls = BTreeSet::new();
        let mut returns = BTreeSet::new();
        let mut pairs = BTreeSet::new();
        for r in &records {
            for node in [&r.call_node, &r.dummy_call_node, &r.callee_entry_node,
                &r.dummy_ret_node, &r.continuation_node].into_iter().chain(r.callee_return_nodes.iter()) {
                if !self.nodes.contains_key(node) {
                    return Err(format!("rust_call_return_relations references missing producer node '{node}'"));
                }
            }
            if !pairs.insert((&r.call_node, &r.dummy_call_node, &r.dummy_ret_node, &r.continuation_node)) {
                return Err("rust_call_return_relations has a duplicate call/return pair".into());
            }
            if !calls.insert(&r.dummy_call_node) {
                return Err("rust_call_return_relations has a duplicate dummyCall".into());
            }
            if !returns.insert(&r.dummy_ret_node) {
                return Err("rust_call_return_relations has a duplicate dummyRet".into());
            }
            let required = [(&r.call_node, &r.dummy_call_node), (&r.dummy_call_node, &r.callee_entry_node),
                (&r.dummy_ret_node, &r.continuation_node)];
            for (source, destination) in required.into_iter()
                .chain(r.callee_return_nodes.iter().map(|ret| (ret, &r.dummy_ret_node))) {
                if !normal_edges.contains(&(source.as_str(), destination.as_str())) {
                    return Err(format!("rust_call_return_relations missing typed Normal edge '{source}' -> '{destination}'"));
                }
            }
        }
        for r in &records {
            for proof in &r.resource_returns {
                if !r.callee_return_nodes.contains(&proof.return_node)
                    || r.return_destination.as_ref() != Some(&proof.destination_variable)
                    || !proof.destination_variable.starts_with(&format!("rust::{}::Local(_", r.caller_function))
                    || !self.allocations.contains_key(&proof.allocation)
                    || !self.exact_identity_at(&proof.return_node, &format!("rust::{}::Local(_0)", r.callee_function), &proof.fields, &proof.allocation)
                    || !self.exact_identity_at(&r.dummy_ret_node, &proof.destination_variable, &proof.fields, &proof.allocation) {
                    return Err("invalid exact resource return certificate".into());
                }
            }
        }
        self.rust_call_return_relations = records;
        Ok(self)
    }

    pub fn with_opaque_memory_effects(
        mut self,
        overlay: Option<OpaqueMemoryEffectOverlay>,
    ) -> Result<Self, String> {
        let has_capability = self.capabilities.contains("opaque_memory_effect_v1");
        if has_capability != overlay.is_some() {
            return Err("opaque_memory_effect_v1 capability and payload must appear together".into());
        }
        let Some(records) = overlay else { return Ok(self); };
        let mut event_nodes = BTreeSet::new();
        for record in records {
            if record.effect != "may_read_write_allocate_deallocate"
                || !supported_opaque_memory_effect_basis(&record.basis)
                || !self.nodes.contains_key(&record.node)
                || !event_nodes.insert(record.node.clone())
            {
                return Err(format!("invalid opaque memory-effect record at '{}'", record.node));
            }
        }
        let mut taint = event_nodes.clone();
        let mut worklist: std::collections::VecDeque<String> = event_nodes.iter().cloned().collect();
        while let Some(node_id) = worklist.pop_front() {
            if let Some(node) = self.nodes.get(&node_id) {
                for successor in &node.successors {
                    if taint.insert(successor.clone()) { worklist.push_back(successor.clone()); }
                }
            }
        }
        self.opaque_memory_effect_nodes = event_nodes;
        self.opaque_memory_state_taint_nodes = taint;
        Ok(self)
    }

    /// Build the total transition system used by CQPL truth evaluation.
    ///
    /// The producer ICFG and its abstract fixed point are left untouched. For
    /// every deadlock in the already-projected producer model, the CQPL truth
    /// model adds one fresh quiescent completion state. The original terminal
    /// block transitions once to that state and the completion state stutters
    /// on itself forever. Abstract state is frozen; action and structural
    /// labels are empty, so the terminating block's actions are not replayed.
    ///
    /// The returned type intentionally contains no producer typed-edge or
    /// provenance overlays. Synthetic completion edges are CQPL-semantic edges
    /// only and can never become diagnostic `typed_edge_flow_v1` evidence.
    pub(crate) fn totalized_for_cqpl_truth(&self) -> CqplTruthModel {
        CqplTruthModel::totalized_from(self)
    }

    /// Resolve a node id or Rust function name to exactly one Kripke entry.
    /// Ambiguous suffixes are rejected rather than resolved by map order.
    pub fn resolve_entry(&self, requested: &str) -> Result<String, String> {
        if self.nodes.contains_key(requested) {
            return Ok(requested.to_string());
        }

        let normalized = requested
            .strip_prefix("rust::")
            .unwrap_or(requested)
            .trim_end_matches("::bb0");
        let mut candidates = BTreeSet::new();
        for id in self.nodes.keys() {
            let Some(scope) = rust_function_scope(id) else { continue; };
            if !id.ends_with("::bb0") {
                continue;
            }
            let bare_scope = scope.strip_prefix("rust::").unwrap_or(scope);
            if bare_scope == normalized || bare_scope.ends_with(&format!("::{normalized}")) {
                candidates.insert(id.clone());
            }
        }

        match candidates.len() {
            0 => Err(format!("no Kripke node/function matches entry '{requested}'")),
            1 => Ok(candidates.into_iter().next().unwrap()),
            _ => Err(format!(
                "ambiguous Kripke entry '{requested}'; candidates: {}",
                candidates.into_iter().collect::<Vec<_>>().join(", ")
            )),
        }
    }

    /// Return a deterministic entry-scoped Kripke projection.
    ///
    /// Whole-program mode retains every node reachable from the requested
    /// entry.  `intra=true` additionally restricts traversal to MIR basic
    /// blocks of the entry's Rust function; an interprocedural edge is a hard
    /// boundary and no synthetic call bypass is introduced.  This is an
    /// explicit *scoped* model-checking mode, not a replacement for the v6I
    /// whole-program no-refutation theorem.
    pub fn project_from_entry(&self, requested: &str, intra: bool) -> Result<Self, String> {
        let entry = self.resolve_entry(requested)?;
        let intra_scope = if intra {
            Some(
                rust_function_scope(&entry)
                    .ok_or_else(|| format!("--intra requires a Rust MIR entry, got '{entry}'"))?
                    .to_string(),
            )
        } else {
            None
        };

        let mut retained = BTreeSet::new();
        let mut worklist = std::collections::VecDeque::new();
        retained.insert(entry.clone());
        worklist.push_back(entry.clone());

        while let Some(id) = worklist.pop_front() {
            let Some(node) = self.nodes.get(&id) else { continue; };
            let mut successors = node.successors.clone();
            successors.sort();
            successors.dedup();
            for succ in successors {
                if let Some(scope) = intra_scope.as_deref() {
                    if rust_function_scope(&succ) != Some(scope) {
                        continue;
                    }
                }
                if retained.insert(succ.clone()) {
                    worklist.push_back(succ);
                }
            }
        }

        let mut nodes = BTreeMap::new();
        for id in &retained {
            let mut node = self.nodes.get(id).unwrap().clone();
            node.successors.retain(|succ| retained.contains(succ));
            node.successors.sort();
            node.successors.dedup();
            nodes.insert(id.clone(), node);
        }

        let mut used_variables = BTreeSet::new();
        let mut used_allocations = BTreeSet::new();
        for node in nodes.values() {
            used_variables.extend(node.labels.iter().map(|l| l.variable.clone()));
            used_allocations.extend(node.allocation_labels.iter().map(|l| l.allocation.clone()));
            for memory in [&node.pre, &node.post] {
                for cell in &memory.cells {
                    used_variables.extend(cell.aliases.iter().cloned());
                }
            }
            for identity in [node.identity.as_ref(), node.event_identity.as_ref()].into_iter().flatten() {
                for relation in identity.points_to.iter().chain(&identity.access_bases) {
                    used_variables.insert(relation.variable.clone());
                    used_allocations.extend(relation.allocations.iter().cloned());
                }
            }
        }

        // OME1 synthetic allocation sites represent allocations that an opaque
        // dynamic destructor may create.  They are producer-declared MAY sites,
        // not checker-invented witnesses, and must remain in the quantified
        // allocation domain whenever their opaque event node is retained.
        if retained.iter().any(|node| self.projected_store_uncertainty.contains_key(node)) {
            // A missing binding cannot be used to shrink the finite domain
            // of subjects over which the uncertainty relation quantifies.
            used_allocations.extend(self.allocations.keys().cloned());
            used_variables.extend(self.variables.keys().cloned());
        }
        for (id, allocation) in &self.allocations {
            let is_opaque_synthetic = allocation.site.as_ref().is_some_and(|site| {
                site.get("kind").and_then(serde_json::Value::as_str) == Some("synthetic")
                    && site.get("label").and_then(serde_json::Value::as_str)
                        .is_some_and(supported_opaque_synthetic_allocation_label)
                    && site.get("scope").and_then(serde_json::Value::as_str)
                        .is_some_and(|scope| retained.contains(scope)
                            && self.opaque_memory_effect_nodes.contains(scope))
            });
            if is_opaque_synthetic { used_allocations.insert(id.clone()); }
        }

        // Diagnostic overlays participate in projection catalog closure even
        // though they never enter CQPL truth semantics.  A retained proof
        // record must not become internally dangling after entry projection.
        for record in &self.allocation_existence_guards {
            if retained.contains(&record.producer_call_node)
                && retained.contains(&record.predicate_call_node)
                && retained.contains(&record.switch_node)
                && retained.contains(&record.null_successor)
                && retained.contains(&record.non_null_successor)
            {
                used_allocations.insert(record.allocation.clone());
                used_variables.insert(record.tested_variable.clone());
                used_variables.insert(record.predicate_result_variable.clone());
            }
        }
        for record in &self.reallocation_boundaries {
            if retained.contains(&record.node) {
                used_allocations.insert(record.source_allocation.clone());
                used_variables.insert(record.source_variable.clone());
                used_variables.insert(record.result_variable.clone());
            }
        }
        for record in &self.conditional_reallocations {
            let complete = retained.contains(&record.reallocation_node)
                && retained.contains(&record.source_existence_predicate_call_node)
                && retained.contains(&record.outcome_predicate_call_node)
                && retained.contains(&record.outcome_switch_node)
                && retained.contains(&record.failure_successor)
                && retained.contains(&record.success_successor)
                && record.result_deallocations.iter().all(|d| retained.contains(&d.node));
            if complete {
                used_allocations.insert(record.source_allocation.clone());
                used_variables.insert(record.source_variable.clone());
                used_variables.insert(record.result_variable.clone());
                used_variables.insert(record.outcome_predicate_result_variable.clone());
            }
        }

        let mut panic_lifecycle = PanicLifecycleOverlay::new();
        for id in &retained {
            if let Some(records) = self.panic_lifecycle.get(id) {
                used_allocations.extend(records.iter().map(|record| record.allocation.clone()));
                panic_lifecycle.insert(id.clone(), records.clone());
            }
            if let Some(coverage) = self.panic_lifecycle.coverage_at(id) {
                panic_lifecycle.set_coverage(id.clone(), coverage);
            }
        }

        let variables = self
            .variables
            .iter()
            .filter(|(id, _)| used_variables.contains(*id))
            .map(|(id, value)| (id.clone(), value.clone()))
            .collect();
        let allocations = self
            .allocations
            .iter()
            .filter(|(id, _)| used_allocations.contains(*id))
            .map(|(id, value)| (id.clone(), value.clone()))
            .collect();

        let source_provenance = self
            .source_provenance
            .iter()
            .filter(|(node, _)| retained.contains(*node))
            .map(|(node, record)| (node.clone(), record.clone()))
            .collect();

        let allocation_existence_guards = self
            .allocation_existence_guards
            .iter()
            .filter(|record| {
                retained.contains(&record.producer_call_node)
                    && retained.contains(&record.predicate_call_node)
                    && retained.contains(&record.switch_node)
                    && retained.contains(&record.null_successor)
                    && retained.contains(&record.non_null_successor)
            })
            .cloned()
            .collect();

        let reallocation_boundaries = self
            .reallocation_boundaries
            .iter()
            .filter(|record| retained.contains(&record.node))
            .cloned()
            .collect();

        let conditional_reallocations = self
            .conditional_reallocations
            .iter()
            .filter(|record| {
                retained.contains(&record.reallocation_node)
                    && retained.contains(&record.source_existence_predicate_call_node)
                    && retained.contains(&record.outcome_predicate_call_node)
                    && retained.contains(&record.outcome_switch_node)
                    && retained.contains(&record.failure_successor)
                    && retained.contains(&record.success_successor)
                    && record.result_deallocations.iter().all(|d| retained.contains(&d.node))
            })
            .cloned()
            .collect();

        let external_deallocation_effects = self
            .external_deallocation_effects
            .iter()
            .filter(|(node, _)| retained.contains(*node))
            .map(|(node, record)| (node.clone(), record.clone()))
            .collect();

        let external_formal_memory_effects = self
            .external_formal_memory_effects
            .iter()
            .filter(|record| retained.contains(&record.node))
            .cloned()
            .collect();

        let rust_call_return_relations:RustCallReturnRelationOverlay = self.rust_call_return_relations.iter()
            .filter(|r| [&r.call_node, &r.dummy_call_node, &r.callee_entry_node,
                &r.dummy_ret_node, &r.continuation_node].into_iter()
                .chain(r.callee_return_nodes.iter()).all(|node| retained.contains(node)))
            .cloned().collect();

        let rust_call_unwind_relations:RustCallUnwindRelationOverlay=self.rust_call_unwind_relations.iter().filter(|u|
            rust_call_return_relations.iter().any(|r|r.unwind_activation()==u.activation() && r.callee_entry_node==u.callee_entry_node)
            && u.unwind_edges.iter().all(|e|retained.contains(&e.source_node) && retained.contains(&e.destination_node))).cloned().collect();
        // Retain canonical producer activation lists even when an activation becomes unusable.
        let rust_unwind_edge_scopes:RustUnwindEdgeScopeOverlay=self.rust_unwind_edge_scopes.iter().filter(|s|
            retained.contains(&s.source_node) && retained.contains(&s.destination_node)).cloned().collect();
        let rust_return_to_unwind=rust_call_return_relations.iter().enumerate().filter_map(|(rid,r)|
            rust_call_unwind_relations.iter().position(|u|u.activation()==r.unwind_activation() && u.callee_entry_node==r.callee_entry_node).map(|uid|(rid,uid))).collect();
        let rust_unwind_scope_index=rust_unwind_edge_scopes.iter().enumerate().map(|(i,s)|((s.source_node.clone(),s.destination_node.clone()),i)).collect();
        Ok(Self {
            schema_version: self.schema_version,
            entry,
            capabilities: self.capabilities.clone(),
            variables,
            allocations,
            nodes,
            source_provenance,
            rust_call_return_relations, rust_call_unwind_relations,rust_unwind_edge_scopes,rust_return_to_unwind,rust_unwind_scope_index,
            allocation_existence_guards,
            reallocation_boundaries,
            conditional_reallocations,
            typed_edges: self
                .typed_edges
                .iter()
                .filter(|edge| retained.contains(&edge.source) && retained.contains(&edge.destination))
                .cloned()
                .collect(),
            external_deallocation_effects,
            external_formal_memory_effects,
            ffi_argument_identity: self
                .ffi_argument_identity
                .iter()
                .filter(|((node, _), _)| retained.contains(node))
                .map(|(key, record)| (key.clone(), record.clone()))
                .collect(),
            llvm_memory_effects: self.llvm_memory_effects.clone(),
            svf_solved_points_to: self.svf_solved_points_to.clone(),
            panic_lifecycle,
            opaque_memory_effect_nodes: self.opaque_memory_effect_nodes.intersection(&retained).cloned().collect(),
            opaque_memory_state_taint_nodes: self.opaque_memory_state_taint_nodes.intersection(&retained).cloned().collect(),
            projected_store_uncertainty: self.projected_store_uncertainty.iter()
                .filter(|(node, _)| retained.contains(*node))
                .map(|(node, record)| (node.clone(), record.clone()))
                .collect(),
        })
    }

    pub fn variable_ids(&self) -> impl Iterator<Item = &String> { self.variables.keys() }
    pub fn allocation_ids(&self) -> impl Iterator<Item = &String> { self.allocations.keys() }

    /// Proof checks for disposition must distinguish an open obligation from
    /// a possible discharge or escape with an unresolved subject.
    pub(crate) fn projected_obligation_incomplete(&self, node: &str) -> bool {
        self.projected_store_uncertainty.get(node).is_some_and(|record| {
            // A syntactic destructor without an owning-deallocation
            // certificate remains outside drop_l's scope. It cannot certify
            // the absence of an obligation effect either.
            record.event_identity_incomplete && (record.event_kinds.contains(&EventKind::Drop)
                || record.event_kinds.contains(&EventKind::Write))
        })
    }

    pub(crate) fn projected_subject_incomplete(&self, node: &str) -> bool {
        self.projected_store_uncertainty.get(node).is_some_and(|record| record.event_identity_incomplete)
    }

    pub(crate) fn projected_allocation_state_incomplete(&self, node: &str) -> bool {
        self.projected_store_uncertainty.get(node)
            .is_some_and(|record| record.top_default || record.post_identity_incomplete)
    }

    pub fn source_provenance_at(&self, node_id: &str) -> Option<&NodeSourceProvenance> {
        self.source_provenance.get(node_id)
    }

    pub fn allocation_event_source_anchors(
        &self,
        node_id: &str,
        allocation: &str,
        predicate: EventKind,
    ) -> Vec<SourceAnchor> {
        let Some(provenance) = self.source_provenance.get(node_id) else {
            return Vec::new();
        };
        let mut anchors = provenance
            .allocation_events
            .iter()
            .filter(|record| record.allocation == allocation && record.predicate == predicate)
            .flat_map(|record| record.anchors.iter().cloned())
            .collect::<Vec<_>>();
        anchors.sort();
        anchors.dedup();
        anchors
    }

    /// Canonical producer allocation-site node, derived only from the
    /// serialized AllocationSiteId object.  This is intentionally distinct
    /// from an explanation algorithm's witness-entry/origin node.
    pub fn allocation_site_node(&self, allocation: &str) -> Option<&str> {
        self.allocations
            .get(allocation)?
            .site
            .as_ref()?
            .get("node_id")?
            .as_str()
    }

    pub fn allocation_site_kind(&self, allocation: &str) -> Option<&str> {
        self.allocations
            .get(allocation)?
            .site
            .as_ref()?
            .get("kind")?
            .as_str()
    }

    pub fn allocation_existence_guards_for<'a>(
        &'a self,
        allocation: &'a str,
    ) -> impl Iterator<Item = &'a AllocationExistenceGuardRecord> + 'a {
        self.allocation_existence_guards
            .iter()
            .filter(move |record| record.allocation == allocation)
    }

    pub fn has_unmodeled_reallocation_boundary(&self, node_id: &str, allocation: &str) -> bool {
        self.reallocation_boundaries.iter().any(|record| {
            record.node == node_id
                && record.source_allocation == allocation
                && record.status == "conditional_unmodeled"
        })
    }

    pub fn reallocation_boundaries_for<'a>(
        &'a self,
        allocation: &'a str,
    ) -> impl Iterator<Item = &'a ReallocationBoundaryRecord> + 'a {
        self.reallocation_boundaries
            .iter()
            .filter(move |record| record.source_allocation == allocation)
    }

    pub fn conditional_reallocations_for<'a>(
        &'a self,
        allocation: &'a str,
    ) -> impl Iterator<Item = &'a ConditionalReallocationRecord> + 'a {
        self.conditional_reallocations
            .iter()
            .filter(move |record| record.source_allocation == allocation)
    }

    pub fn external_deallocation_effect_at(
        &self,
        node_id: &str,
    ) -> Option<&ExternalDeallocationEffectRecord> {
        self.external_deallocation_effects.get(node_id)
    }

    pub fn ffi_argument_identity_at(
        &self,
        node_id: &str,
    ) -> impl Iterator<Item = &FfiArgumentIdentityRecord> {
        self.ffi_argument_identity
            .range((node_id.to_string(), 0)..=(node_id.to_string(), usize::MAX))
            .map(|(_, record)| record)
    }

    /// Alias component at this concrete program point in the abstract Kripke.
    /// Labels are associated with execution of the block, so both pre and post
    /// alias evidence is conservatively visible to label matching.
    pub fn structural_label_hold(&self, node_id: &str, kind: StructuralLabelKind, name: &str) -> Truth {
        let Some(node) = self.nodes.get(node_id) else { return Truth::False; };
        let prefix = match kind {
            StructuralLabelKind::Statement => "stmt",
            StructuralLabelKind::Rvalue => "rvalue",
            StructuralLabelKind::Terminator => "term",
        };
        let expected = format!("{prefix}:{name}");
        if node.semantic_labels.iter().any(|label| label == &expected) { Truth::True } else { Truth::False }
    }

    pub fn aliases_at(&self, node_id: &str, var: &str) -> BTreeSet<String> {
        let Some(node) = self.nodes.get(node_id) else {
            return BTreeSet::from([var.to_string()]);
        };
        let mut aliases = node.pre.aliases_of(var);
        aliases.extend(node.post.aliases_of(var));
        aliases.insert(var.to_string());
        aliases
    }

    /// TaintMayHold from the theory. The implementation-level alias grouping is
    /// already encoded inside Pi#_post; no extra global alias closure is added.
    pub fn may_hold(&self, node_id: &str, var: &str, p: MayPredicate) -> Truth {
        let Some(node) = self.nodes.get(node_id) else { return Truth::False; };
        let uncertainty = self.projected_store_uncertainty.get(node_id);
        let atom = match p {
            MayPredicate::Alloc => CellValue::Alloc,
            MayPredicate::Drop => CellValue::Freed,
            MayPredicate::OwnForg => CellValue::Mv,
            MayPredicate::RepeatDrop => return if self.opaque_memory_state_taint_nodes.contains(node_id)
                || uncertainty.is_some_and(|record| record.top_default || record.post_identity_incomplete)
            { Truth::Unknown } else { Truth::False },
        };
        let default = if uncertainty.is_some_and(|record| record.top_default) { CellValue::Top } else { CellValue::Bottom };
        if atom.leq(node.post.value_of_with_default(var, default)) || self.opaque_memory_state_taint_nodes.contains(node_id) { Truth::Unknown } else { Truth::False }
    }

    /// Schema v3 uses bivalent syntactic membership. Legacy schemas retain
    /// their alias-lift and explicitly opaque compatibility behavior.
    pub fn label_hold(&self, node_id: &str, var: &str, p: LabelPredicate) -> Truth {
        let Some(node) = self.nodes.get(node_id) else { return Truth::False; };
        if self.capabilities.contains(PROJECTED_STORE_UNCERTAINTY_CAPABILITY) {
            return syntactic_variable_label(node, var, p);
        }
        let aliases = self.aliases_at(node_id, var);
        let holds = node.labels.iter().any(|label| {
            if !aliases.contains(&label.variable) { return false; }
            match p {
                LabelPredicate::Alloc => label.predicate == EventKind::Alloc,
                LabelPredicate::Drop => label.predicate == EventKind::Drop,
                LabelPredicate::Read => label.predicate == EventKind::Read,
                LabelPredicate::Write => label.predicate == EventKind::Write,
                LabelPredicate::Use => matches!(label.predicate, EventKind::Use | EventKind::Read | EventKind::Write),
                LabelPredicate::AllocatorMismatch => false,
            }
        });
        if holds { Truth::True }
        else if self.opaque_memory_effect_nodes.contains(node_id) { Truth::Unknown }
        else { Truth::False }
    }

    /// Allocation-centric MAY state predicate provided by allocation_state_v1.
    /// Positive MAY membership yields `unk`, exactly like ProgramVar state
    /// predicates; exclusion yields `ff`.
    pub fn allocation_may_hold(&self, node_id: &str, allocation: &str, p: MayPredicate) -> Truth {
        let Some(node) = self.nodes.get(node_id) else { return Truth::False; };
        if self.allocations.contains_key(allocation) && self.projected_store_uncertainty.get(node_id)
            .is_some_and(|record| record.top_default || record.post_identity_incomplete)
        {
            return Truth::Unknown;
        }
        if p == MayPredicate::RepeatDrop {
            let has_may_witness = self.panic_lifecycle
                .get(node_id)
                .into_iter()
                .flatten()
                .any(|record| {
                    record.allocation == allocation
                        && record.certainty == AllocationEventCertainty::MayAbstract
                        && record.may_repeat_drop()
                });
            if has_may_witness {
                return Truth::Unknown;
            }
            if self.capabilities.contains("panic_lifecycle_state_v2")
                && self.panic_lifecycle.coverage_at(node_id) == Some(PanicLifecycleCoverage::Unresolved)
            {
                return Truth::Unknown;
            }
            return if self.opaque_memory_state_taint_nodes.contains(node_id) { Truth::Unknown } else { Truth::False };
        }
        let Some(post) = node.allocation_post.as_ref() else {
            return if self.opaque_memory_state_taint_nodes.contains(node_id) { Truth::Unknown } else { Truth::False };
        };
        let atom = match p {
            MayPredicate::Alloc => CellValue::Alloc,
            MayPredicate::Drop => CellValue::Freed,
            MayPredicate::OwnForg => CellValue::Mv,
            MayPredicate::RepeatDrop => unreachable!("handled above"),
        };
        if atom.leq(post.value_of(allocation)) || self.opaque_memory_state_taint_nodes.contains(node_id) { Truth::Unknown } else { Truth::False }
    }

    /// Allocation-centric event predicate introduced by schema v2.
    ///
    /// Schema v2 contains only `may_abstract` labels.  Matching a positive
    /// allocation-event atom therefore yields `unk`; absence yields `ff`.
    /// `tt` is intentionally unavailable until an explicit MUST relation and
    /// its concretization theorem are implemented in a later schema version.
    pub fn allocation_label_hold(&self, node_id: &str, allocation: &str, p: LabelPredicate) -> Truth {
        let Some(node) = self.nodes.get(node_id) else { return Truth::False; };
        let mut acc = Truth::False;
        for label in &node.allocation_labels {
            if label.allocation != allocation {
                continue;
            }
            let matches = match p {
                LabelPredicate::Alloc => label.predicate == EventKind::Alloc,
                LabelPredicate::Drop => label.predicate == EventKind::Drop,
                LabelPredicate::Read => label.predicate == EventKind::Read,
                LabelPredicate::Write => label.predicate == EventKind::Write,
                LabelPredicate::Use => matches!(label.predicate, EventKind::Use | EventKind::Read | EventKind::Write),
                LabelPredicate::AllocatorMismatch => {
                    if label.predicate != EventKind::Drop {
                        false
                    } else {
                        let allocator = self.allocations
                            .get(allocation)
                            .and_then(|a| a.allocator_contract.as_ref())
                            .map(|c| c.family.as_str())
                            .unwrap_or("unknown");
                        let deallocator = label.deallocator_contract.as_ref()
                            .map(|c| c.family.as_str())
                            .unwrap_or("unknown");
                        allocator == "unknown" || deallocator == "unknown" || allocator != deallocator
                    }
                },
            };
            if !matches {
                continue;
            }
            let value = match label.certainty {
                AllocationEventCertainty::MayAbstract => Truth::Unknown,
            };
            acc = acc.join(value);
        }
        if matches!(p, LabelPredicate::AllocatorMismatch) {
            let allocator = self.allocations
                .get(allocation)
                .and_then(|a| a.allocator_contract.as_ref())
                .map(|c| c.family.as_str())
                .unwrap_or("unknown");
            let realloc_consumer_mismatch = self.reallocation_boundaries.iter().any(|record| {
                record.node == node_id
                    && record.source_allocation == allocation
                    && record.basis == "rust_foreign_decl_c_realloc_allocptr_family_v2"
                    && record.operation == "realloc"
                    && record.family == "c_malloc"
                    && (allocator == "unknown" || allocator != record.family)
            });
            if realloc_consumer_mismatch {
                acc = acc.join(Truth::Unknown);
            }
        }
        if self.opaque_memory_effect_nodes.contains(node_id) || (self.allocations.contains_key(allocation)
            && self.projected_store_uncertainty.get(node_id)
                .is_some_and(|record| record.may_have_unbound_allocation_event(p)))
        { acc = acc.join(Truth::Unknown); }
        acc
    }
}

fn validate_external_deallocation_effect(
    record: &ExternalDeallocationEffectRecord,
    has_llvm_memory_effects: bool,
) -> Result<(), String> {
    let llvm_basis = matches!(
        record.basis.as_str(),
        "llvm16_explicit_nofree_v1"
            | "llvm16_tli_nofree_v1"
            | "llvm16_explicit_nonmodifying_memory_v1"
            | "llvm16_tli_nonmodifying_memory_v1"
            | "llvm16_explicit_allockind_deallocation_v1"
            | "llvm16_tli_allockind_deallocation_v1"
            | "llvm16_explicit_direct_callee_allockind_deallocation_v1"
            | "llvm16_tli_direct_callee_allockind_deallocation_v1"
    );
    if llvm_basis && !has_llvm_memory_effects {
        return Err(format!(
            "external deallocation-effect basis '{}' requires artifact capability llvm_memory_effects_v1",
            record.basis
        ));
    }

    let ok = match record.status {
        ExternalDeallocationEffectStatus::CertifiedAbsent => matches!(
            record.basis.as_str(),
            "svf_leaf_no_call_deallocation_v1"
                | "llvm16_explicit_nofree_v1"
                | "llvm16_tli_nofree_v1"
                | "llvm16_explicit_nonmodifying_memory_v1"
                | "llvm16_tli_nonmodifying_memory_v1"
            ),
        ExternalDeallocationEffectStatus::ObservedMayDeallocate => matches!(
            record.basis.as_str(),
            "structural_c_free_v1"
                | "llvm16_explicit_allockind_deallocation_v1"
                | "llvm16_tli_allockind_deallocation_v1"
                | "llvm16_explicit_direct_callee_allockind_deallocation_v1"
                | "llvm16_tli_direct_callee_allockind_deallocation_v1"
            ),
        ExternalDeallocationEffectStatus::Unresolved => matches!(
            record.basis.as_str(),
            "svf_call_effect_unresolved_v1" | "svf_body_unavailable_v1"
        ),
    };
    if !ok {
        return Err(format!(
            "invalid external deallocation-effect tuple: status={:?} basis={}",
            record.status, record.basis
        ));
    }

    let mut previous: Option<&str> = None;
    let mut seen = BTreeSet::new();
    for corroborating in &record.corroborating_bases {
        if corroborating == &record.basis {
            return Err("external deallocation-effect corroborating basis duplicates primary basis".into());
        }
        if !seen.insert(corroborating.as_str()) {
            return Err("external deallocation-effect has duplicate corroborating basis".into());
        }
        if previous.is_some_and(|p| p >= corroborating.as_str()) {
            return Err("external deallocation-effect corroborating bases must be sorted unique".into());
        }
        previous = Some(corroborating.as_str());

        let llvm_corroborating = matches!(
            corroborating.as_str(),
            "llvm16_explicit_nofree_v1"
                | "llvm16_tli_nofree_v1"
                | "llvm16_explicit_nonmodifying_memory_v1"
                | "llvm16_tli_nonmodifying_memory_v1"
                | "llvm16_explicit_allockind_deallocation_v1"
                | "llvm16_tli_allockind_deallocation_v1"
                | "llvm16_explicit_direct_callee_allockind_deallocation_v1"
                | "llvm16_tli_direct_callee_allockind_deallocation_v1"
        );
        if !llvm_corroborating {
            return Err(format!(
                "unsupported external deallocation-effect corroborating basis '{}'",
                corroborating
            ));
        }
        if !has_llvm_memory_effects {
            return Err(format!(
                "external deallocation-effect corroborating basis '{}' requires artifact capability llvm_memory_effects_v1",
                corroborating
            ));
        }
        let compatible = match record.status {
            ExternalDeallocationEffectStatus::CertifiedAbsent => matches!(
                corroborating.as_str(),
                "llvm16_explicit_nofree_v1"
                    | "llvm16_tli_nofree_v1"
                    | "llvm16_explicit_nonmodifying_memory_v1"
                    | "llvm16_tli_nonmodifying_memory_v1"
            ),
            ExternalDeallocationEffectStatus::ObservedMayDeallocate => matches!(
                corroborating.as_str(),
                "llvm16_explicit_allockind_deallocation_v1"
                    | "llvm16_tli_allockind_deallocation_v1"
                    | "llvm16_explicit_direct_callee_allockind_deallocation_v1"
                    | "llvm16_tli_direct_callee_allockind_deallocation_v1"
            ),
            ExternalDeallocationEffectStatus::Unresolved => false,
        };
        if !compatible {
            return Err(format!(
                "external deallocation-effect corroborating basis '{}' is incompatible with status {:?}",
                corroborating, record.status
            ));
        }
    }
    Ok(())
}


#[derive(Debug, Clone, Copy, PartialEq, Eq)]
enum ExternalFormalMemoryEffectsVersion {
    V1,
    V2,
}

fn validate_external_formal_memory_effect(
    record: &ExternalFormalMemoryEffectRecord,
    version: ExternalFormalMemoryEffectsVersion,
    variables: &BTreeMap<String, ProgramVariable>,
    nodes: &BTreeMap<String, AnnotatedNode>,
) -> Result<(), String> {
    let capability = match version {
        ExternalFormalMemoryEffectsVersion::V1 => "external_formal_memory_effects_v1",
        ExternalFormalMemoryEffectsVersion::V2 => "external_formal_memory_effects_v2",
    };
    let Some(node) = nodes.get(&record.node) else {
        return Err(format!(
            "{capability} references unknown node '{}'",
            record.node
        ));
    };
    if !record.node.starts_with("rust::") {
        return Err(format!("{capability} must reference the real Rust MIR call node"));
    }
    if !node.semantic_labels.iter().any(|label| label == "term:call") {
        return Err(format!("{capability} must reference a MIR term:call node"));
    }
    let Some(actual) = variables.get(&record.actual_variable) else {
        return Err(format!(
            "{capability} references undeclared actual variable '{}'",
            record.actual_variable
        ));
    };
    let Some(scope) = rust_function_scope(&record.node) else {
        return Err(format!("{capability} cannot recover Rust function scope"));
    };
    let expected_prefix = format!("{}::", scope);
    if actual.language != ProgramLanguage::Rust
        || !record.actual_variable.starts_with(&expected_prefix)
    {
        return Err(format!(
            "{capability} actual variable '{}' is outside node scope '{}'",
            record.actual_variable, scope
        ));
    }
    if !matches!(record.access.as_str(), "read" | "write") {
        return Err(format!("{capability} access must be read or write"));
    }
    let variables_match = match version {
        // Preserve the frozen EFM1 acceptance rule exactly.
        ExternalFormalMemoryEffectsVersion::V1 => record
            .actual_variable
            .ends_with(&format!("::{}", record.event_variable)),
        // EFM2 requires the exact same scoped MIR local, not merely a suffix.
        ExternalFormalMemoryEffectsVersion::V2 => {
            record.actual_variable == format!("{scope}::{}", record.event_variable)
        }
    };
    if !variables_match {
        return Err(format!(
            "{capability} actual/event variable mismatch: '{}' vs '{}'",
            record.actual_variable, record.event_variable
        ));
    }
    let expected_event_kind = match record.access.as_str() {
        "read" => EventKind::Read,
        "write" => EventKind::Write,
        _ => unreachable!("validated closed access vocabulary"),
    };
    if !node.labels.iter().any(|label| {
        label.predicate == expected_event_kind && label.variable == record.event_variable
    }) {
        return Err(format!(
            "{capability} record at '{}' lacks matching node event {}({})",
            record.node, record.access, record.event_variable
        ));
    }

    match version {
        ExternalFormalMemoryEffectsVersion::V1 => {
            validate_external_formal_memory_effect_v1_tuple(record)
        }
        ExternalFormalMemoryEffectsVersion::V2 => {
            validate_external_formal_memory_effect_v2_tuple(record)
        }
    }
}

fn validate_external_formal_memory_effect_v1_tuple(
    record: &ExternalFormalMemoryEffectRecord,
) -> Result<(), String> {
    let expected: (&str, usize, &str, Option<usize>, &str, &[&str]) =
        match (record.callee.as_str(), record.formal_index, record.access.as_str()) {
            ("strlen", 0, "read") => (
                "strlen_read_c_string_v1", 0, "read", None,
                "crema_efm1_closed_contract_v1", &["svf_absextapi_strlen_semantics_v1", "llvm16_tli_strlen_argmem_read_semantics_v1"],
            ),
            ("memset", 0, "write") => (
                "memset_v1", 0, "write", Some(2),
                "crema_efm1_closed_contract_v1", &["svf_extapi_memset_semantics_v1", "llvm16_tli_memset_arg0_writeonly_semantics_v1"],
            ),
            ("memcpy", 0, "write") => (
                "memcpy_v1", 0, "write", Some(2),
                "crema_efm1_closed_contract_v1", &["svf_extapi_memcpy_semantics_v1", "llvm16_tli_memcpy_arg0_writeonly_semantics_v1"],
            ),
            ("memcpy", 1, "read") => (
                "memcpy_v1", 1, "read", Some(2),
                "crema_efm1_closed_contract_v1", &["svf_extapi_memcpy_semantics_v1", "llvm16_tli_memcpy_arg1_readonly_semantics_v1"],
            ),
            ("memcmp", 0, "read") => (
                "memcmp_v1", 0, "read", Some(2),
                "crema_efm1_closed_contract_v1", &["llvm16_tli_memcmp_argmem_read_semantics_v1", "llvm16_memorylocation_memcmp_formal_semantics_v1"],
            ),
            ("memcmp", 1, "read") => (
                "memcmp_v1", 1, "read", Some(2),
                "crema_efm1_closed_contract_v1", &["llvm16_tli_memcmp_argmem_read_semantics_v1", "llvm16_memorylocation_memcmp_formal_semantics_v1"],
            ),
            ("write", 1, "read") => (
                "posix_write_v1", 1, "read", Some(2),
                "crema_efm1_closed_contract_v1", &["posix_write_buffer_semantics_v1", "llvm16_tli_write_arg1_readonly_semantics_v1"],
            ),
            _ => {
                return Err(format!(
                    "external_formal_memory_effects_v1 unsupported closed tuple: callee={} formal={} access={}",
                    record.callee, record.formal_index, record.access
                ))
            }
        };

    if record.semantic_class != expected.0
        || record.formal_index != expected.1
        || record.access != expected.2
        || record.size_argument_index != expected.3
        || record.extent_kind.is_some()
        || record.extent_argument_index.is_some()
        || record.basis != expected.4
    {
        return Err(format!(
            "external_formal_memory_effects_v1 invalid proof tuple at '{}' for '{}'/arg{}",
            record.node, record.callee, record.formal_index
        ));
    }
    let expected_sources = expected.5.iter().map(|s| s.to_string()).collect::<Vec<_>>();
    if record.semantic_sources != expected_sources {
        return Err(format!(
            "external_formal_memory_effects_v1 invalid semantic source set at '{}' for '{}'/arg{}",
            record.node, record.callee, record.formal_index
        ));
    }
    Ok(())
}

#[derive(Debug, Clone, Serialize, Deserialize)]
#[serde(deny_unknown_fields)]
pub struct ExternalReturnRelationRecord {
    pub node: String,
    pub callee: String,
    pub arity: usize,
    pub semantic_class: String,
    pub relation_kind: String,
    pub result_variable: String,
    #[serde(default)]
    pub source_formal_index: Option<usize>,
    #[serde(default)]
    pub source_actual_variable: Option<String>,
    pub nullability: String,
    pub ownership: String,
    pub basis: String,
    pub semantic_sources: Vec<String>,
}

#[derive(Debug, Clone, Serialize, Deserialize)]
#[serde(deny_unknown_fields)]
pub struct ExternalReturnCallBinding {
    pub node: String,
    pub callee: String,
    pub arguments: Vec<Option<String>>,
    pub result_variable: String,
    pub body_status: String,
    pub basis: String,
}

/// Proof-carrying negative facts; never translated to ordinary semantic events.
#[derive(Debug, Clone, Serialize, Deserialize)]
#[serde(deny_unknown_fields)]
pub struct ExternalNegativeEvidenceRecord {
    pub node: String,
    pub callee: String,
    pub evidence_kind: String,
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub formal_index: Option<usize>,
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub actual_variable: Option<String>,
    pub evidence_source: String,
    pub basis: String,
    pub evidence_module: usize,
    pub evidence_function: usize,
    pub attribute_origin: String,
    pub call_arguments: Vec<Option<String>>,
    pub body_status: String,
    pub binding_basis: String,
}

fn validate_external_negative_evidence(
    records: &[ExternalNegativeEvidenceRecord], effects: Option<&LlvmMemoryEffectsEvidenceV1>,
    variables: &BTreeMap<String, ProgramVariable>, nodes: &BTreeMap<String, AnnotatedNode>,
) -> Result<(), String> {
    if records.is_empty() { return Ok(()); }
    let effects = effects.ok_or("ENE1 missing LLVM evidence")?;
    validate_embedded_llvm_effects(effects)?;
    let mut seen = BTreeSet::new();
    let mut bindings = BTreeMap::new();
    for record in records {
        let node = nodes.get(&record.node).ok_or("ENE1 unknown call node")?;
        let scope = rust_function_scope(&record.node).ok_or("ENE1 non-Rust node")?;
        if !record.node.starts_with("rust::") || !node.semantic_labels.iter().any(|l| l == "term:call")
            || record.body_status != "bodyless" || record.binding_basis != "rustc_mir_call_binding_v1"
            || record.attribute_origin != "callee_declaration"
            || nodes.keys().any(|id| id.starts_with(&format!("llvm::{}::",record.callee))) {
            return Err("ENE1 requires genuine bodyless Rust call".into());
        }
        let module = effects.modules.get(record.evidence_module).ok_or("ENE1 wrong evidence module")?;
        let function = module.functions.get(record.evidence_function).ok_or("ENE1 wrong evidence function")?;
        if function.name != record.callee || !function.is_declaration
            || effects.modules.iter().flat_map(|m| &m.functions).filter(|f| f.name == record.callee).count() != 1
            || record.call_arguments.len() != function.explicit.formals.len() {
            return Err("ENE1 callee/arity/declaration evidence mismatch".into());
        }
        let binding = (&record.callee, &record.call_arguments);
        if bindings.insert(&record.node, binding).is_some_and(|before| before != binding) {
            return Err("ENE1 inconsistent MIR bindings".into());
        }
        let valid_actual = |id: &str| variables.get(id).is_some_and(|v| v.language == ProgramLanguage::Rust)
            && id.strip_prefix(&format!("{scope}::Local(_")).and_then(|s| s.strip_suffix(')'))
                .is_some_and(|s| !s.is_empty() && s.bytes().all(|b| b.is_ascii_digit()));
        if record.call_arguments.iter().flatten().any(|id| !valid_actual(id)) {
            return Err("ENE1 wrong actual scope".into());
        }
        let formal = record.formal_index.and_then(|i| function.explicit.formals.get(i));
        let proved = match (record.evidence_kind.as_str(),record.evidence_source.as_str(),record.basis.as_str()) {
            ("no_free_function","llvm16_explicit_ir","llvm16_explicit_function_nofree_v1") => function.explicit.nofree,
            ("no_free_function","llvm16_verified_tli","llvm16_tli_verified_function_nofree_v1") =>
                !function.explicit.nofree && function.tli_changed && function.tli_recognized && function.tli_inferred.nofree,
            ("no_free_formal","llvm16_explicit_ir","llvm16_explicit_formal_nofree_v1") => formal.is_some_and(|f| f.pointer_typed && f.nofree),
            ("no_capture_formal","llvm16_explicit_ir","llvm16_explicit_formal_nocapture_v1") => formal.is_some_and(|f| f.pointer_typed && f.nocapture),
            _ => false,
        };
        if !proved { return Err("ENE1 unsupported/unproved source/basis/kind tuple".into()); }
        let function_level = record.evidence_kind == "no_free_function";
        if function_level {
            if record.formal_index.is_some() || record.actual_variable.is_some() { return Err("ENE1 function fact must omit formal/actual".into()); }
        } else {
            let i = record.formal_index.ok_or("ENE1 missing formal index")?;
            let actual = record.actual_variable.as_ref().ok_or("ENE1 missing actual")?;
            if record.call_arguments.get(i).and_then(|a| a.as_ref()) != Some(actual) || !valid_actual(actual) {
                return Err("ENE1 formal/actual binding mismatch".into());
            }
        }
        if !seen.insert((&record.node,&record.callee,&record.evidence_kind,record.formal_index)) {
            return Err("ENE1 duplicate logical record".into());
        }
        // Allockind + allocptr is the existing precise FreeArg/ReallocArg proof
        // surface. Never resolve a contradiction by erasing the positive fact.
        if record.evidence_kind != "no_capture_formal" {
            for snapshot in [&function.explicit, &function.tli_inferred] {
                if snapshot.alloc_kind.iter().any(|k| k == "free" || k == "realloc")
                    && snapshot.formals.iter().any(|f| f.allocptr && f.pointer_typed
                        && (function_level || Some(f.index) == record.formal_index)
                        && record.call_arguments.get(f.index).is_some_and(Option::is_some)) {
                    return Err("ENE1 contradictory positive FreeArg/ReallocArg proof".into());
                }
            }
            if function_level && node.allocation_labels.iter().any(|l| l.predicate == EventKind::Drop) {
                return Err("ENE1 contradictory positive pre-existing deallocation event".into());
            }
            if !function_level && node.labels.iter().any(|l| l.predicate == EventKind::Drop
                && record.actual_variable.as_ref().is_some_and(|id| l.variable == *id
                    || id.strip_prefix(&format!("{scope}::")) == Some(l.variable.as_str()))) {
                return Err("ENE1 contradictory formal deallocation event".into());
            }
        }
    }
    Ok(())
}

/// Call-contract proof only. Validation must not create a drop or allocation.
#[derive(Debug, Clone, Serialize, Deserialize)]
#[serde(deny_unknown_fields)]
pub struct ExternalDeallocationCallProvenanceV1 {
    pub node: String,
    pub callee: String,
    pub arity: usize,
    pub formal_index: usize,
    pub actual_variable: Option<String>,
    pub family: String,
    pub operation: String,
    pub language: String,
    pub body_status: String,
    pub certainty: String,
    pub basis: String,
}

fn validate_external_deallocation_call_provenance(
    records: &[ExternalDeallocationCallProvenanceV1],
    variables: &BTreeMap<String, ProgramVariable>,
    nodes: &BTreeMap<String, AnnotatedNode>,
) -> Result<(), String> {
    let mut seen = BTreeSet::new();
    for record in records {
        if record.callee != "free" || record.arity != 1 || record.formal_index != 0
            || record.family != "c_malloc" || record.operation != "free"
            || record.language != "c" || record.body_status != "bodyless"
            || record.certainty != "may_effect"
            || record.basis != "rust_mir_exact_external_free_call_v1" {
            return Err("DCP1 invalid closed free-call tuple".into());
        }
        let node = nodes.get(&record.node).ok_or("DCP1 unknown call node")?;
        let scope = rust_function_scope(&record.node).ok_or("DCP1 non-Rust call node")?;
        if !node.semantic_labels.iter().any(|label| label == "term:call") {
            return Err("DCP1 requires Rust term:call node".into());
        }
        if nodes.keys().any(|id| id.starts_with("llvm::free::")) {
            return Err("DCP1 cannot summarize represented free body".into());
        }
        if let Some(actual) = &record.actual_variable {
            let valid_scope = actual.strip_prefix(&format!("{scope}::"))
                .and_then(|local| local.strip_prefix("Local(_"))
                .and_then(|digits| digits.strip_suffix(')'))
                .is_some_and(|digits| !digits.is_empty() && digits.bytes().all(|b| b.is_ascii_digit()));
            if !valid_scope || !variables.get(actual).is_some_and(|var| var.language == ProgramLanguage::Rust) {
                return Err("DCP1 actual must be declared same-scope Rust local".into());
            }
        }
        if !seen.insert((&record.node, &record.callee, record.formal_index)) {
            return Err("DCP1 duplicate call provenance".into());
        }
    }
    Ok(())
}

impl Kripke {
    pub fn validate_external_deallocation_call_provenance_json(
        &self, payload: Option<&serde_json::Value>,
    ) -> Result<(), String> {
        let has_cap = self.capabilities.contains("external_deallocation_call_provenance_v1");
        if has_cap != payload.is_some() {
            return Err("DCP1 capability/payload must appear together".into());
        }
        let Some(payload) = payload else { return Ok(()); };
        if self.schema_version != 2 {
            return Err("DCP1 requires schema v2".into());
        }
        let records: Vec<ExternalDeallocationCallProvenanceV1> =
            serde_json::from_value(payload.clone()).map_err(|e| format!("DCP1 invalid payload: {e}"))?;
        if records.is_empty() {
            return Err("DCP1 requires nonempty payload".into());
        }
        validate_external_deallocation_call_provenance(&records, &self.variables, &self.nodes)
    }
}

fn validate_external_return_relations(
    records: &[ExternalReturnRelationRecord], bindings: &[ExternalReturnCallBinding],
    variables: &BTreeMap<String, ProgramVariable>, nodes: &BTreeMap<String, AnnotatedNode>,
    allocations: &BTreeMap<String, AbstractAllocation>,
) -> Result<(), String> {
    let mut calls = BTreeMap::new();
    for binding in bindings {
        if binding.body_status != "bodyless" || binding.basis != "rustc_mir_call_binding_v1"
            || calls.insert(binding.node.as_str(), binding).is_some() {
            return Err("ERR1 invalid/duplicate bodyless call binding".into());
        }
    }
    if calls.len() != records.len() { return Err("ERR1 binding/record closure mismatch".into()); }
    let mut seen = BTreeSet::new();
    for record in records {
        let expected = match (record.callee.as_str(), record.arity) {
            ("memcpy", 3) => ("memcpy_return_dst_v1", "exact_argument_alias", "posix_memcpy_returns_destination_v1"),
            ("memmove", 3) => ("memmove_return_dst_v1", "exact_argument_alias", "posix_memmove_returns_destination_v1"),
            ("memset", 3) => ("memset_return_dst_v1", "exact_argument_alias", "posix_memset_returns_destination_v1"),
            ("memchr", 3) => ("memchr_return_derived_v1", "nullable_derived_alias", "posix_memchr_nullable_derived_return_v1"),
            ("strchr", 2) => ("strchr_return_derived_v1", "nullable_derived_alias", "posix_strchr_nullable_derived_return_v1"),
            ("getenv", 1) => ("getenv_borrowed_environment_v1", "nullable_borrowed_external", "posix_getenv_nullable_borrowed_environment_v1"),
            _ => return Err("ERR1 unsupported callee/arity".into()),
        };
        let borrowed = record.callee == "getenv";
        if record.semantic_class != expected.0 || record.relation_kind != expected.1
            || record.nullability != if expected.1 == "exact_argument_alias" { "same_as_source" } else { "nullable" }
            || record.ownership != if borrowed { "borrowed_external" } else { "alias_existing" }
            || record.basis != "crema_err1_closed_contract_v1"
            || record.semantic_sources != vec![expected.2.to_string()]
            || record.source_formal_index != if borrowed { None } else { Some(0) }
            || record.source_actual_variable.is_some() == borrowed {
            return Err("ERR1 invalid closed tuple".into());
        }
        let node = nodes.get(&record.node).ok_or("ERR1 unknown call node")?;
        if nodes.keys().any(|id| id.starts_with(&format!("llvm::{}::", record.callee))) {
            return Err("ERR1 cannot summarize represented body".into());
        }
        let scope = rust_function_scope(&record.node).ok_or("ERR1 non-Rust call scope")?;
        if !record.node.starts_with("rust::") || !node.semantic_labels.iter().any(|label| label == "term:call") {
            return Err("ERR1 requires real Rust call node".into());
        }
        let same_scope = |id: &str| {
            variables.get(id).is_some_and(|var| var.language == ProgramLanguage::Rust)
                && id.strip_prefix(&format!("{scope}::")).is_some_and(|local| {
                    local.strip_prefix("Local(_").and_then(|s| s.strip_suffix(')'))
                        .is_some_and(|digits| !digits.is_empty() && digits.bytes().all(|b| b.is_ascii_digit()))
                })
        };
        if !same_scope(&record.result_variable) || record.source_actual_variable.as_ref().is_some_and(|id| !same_scope(id)) {
            return Err("ERR1 result/source must be declared same-scope Rust locals".into());
        }
        let call = calls.get(record.node.as_str()).ok_or("ERR1 missing call binding")?;
        if call.callee != record.callee || call.arguments.len() != record.arity
            || call.result_variable != record.result_variable
            || (!borrowed && call.arguments.first().and_then(|a| a.as_ref()) != record.source_actual_variable.as_ref()) {
            return Err("ERR1 result/source does not match MIR call binding".into());
        }
        if !seen.insert((&record.node, &record.callee, &record.result_variable, &record.relation_kind)) {
            return Err("ERR1 duplicate relation".into());
        }
        if allocations.values().any(|allocation| allocation.site.as_ref().and_then(|site| site.get("node_id")).and_then(serde_json::Value::as_str) == Some(record.node.as_str()))
            || node.allocation_labels.iter().any(|label| label.predicate == EventKind::Alloc) {
            return Err("ERR1 cannot create fresh allocation".into());
        }
        let result_bases: BTreeSet<_> = node.identity.as_ref().into_iter().flat_map(|identity| &identity.points_to)
            .filter(|relation| relation.variable == record.result_variable).flat_map(|relation| &relation.allocations).collect();
        if borrowed || record.relation_kind == "nullable_derived_alias" {
            if !result_bases.is_empty() { return Err("ERR1 derived/borrowed result cannot certify base free".into()); }
            if node.identity.as_ref().into_iter().flat_map(|identity| &identity.stack_refs)
                .any(|reference| reference.get("variable").and_then(serde_json::Value::as_str) == Some(record.result_variable.as_str())) {
                return Err("ERR1 derived/borrowed result cannot certify base free through stack reference".into());
            }
        }
        if borrowed && node.identity.as_ref().into_iter().flat_map(|identity| &identity.access_bases)
            .any(|relation| relation.variable == record.result_variable && !relation.allocations.is_empty()) {
            return Err("ERR1 borrowed result cannot acquire caller allocation".into());
        }
    }
    Ok(())
}

fn validate_external_formal_memory_effect_v2_tuple(
    record: &ExternalFormalMemoryEffectRecord,
) -> Result<(), String> {
    let expected: (
        &str,
        usize,
        &str,
        ExternalMemoryExtentKind,
        Option<usize>,
        &str,
        &[&str],
    ) = match (record.callee.as_str(), record.formal_index, record.access.as_str()) {
        ("strlen", 0, "read") => (
            "strlen_read_c_string_v1", 0, "read",
            ExternalMemoryExtentKind::CStringUntilNul, None,
            "crema_efm2_closed_contract_v1",
            &["svf_absextapi_strlen_semantics_v1", "llvm16_tli_strlen_argmem_read_semantics_v1"],
        ),
        ("memset", 0, "write") => (
            "memset_v1", 0, "write",
            ExternalMemoryExtentKind::BytesFromFormal, Some(2),
            "crema_efm2_closed_contract_v1",
            &["svf_extapi_memset_semantics_v1", "llvm16_tli_memset_arg0_writeonly_semantics_v1"],
        ),
        ("memcpy", 0, "write") => (
            "memcpy_v1", 0, "write",
            ExternalMemoryExtentKind::BytesFromFormal, Some(2),
            "crema_efm2_closed_contract_v1",
            &["svf_extapi_memcpy_semantics_v1", "llvm16_tli_memcpy_arg0_writeonly_semantics_v1"],
        ),
        ("memcpy", 1, "read") => (
            "memcpy_v1", 1, "read",
            ExternalMemoryExtentKind::BytesFromFormal, Some(2),
            "crema_efm2_closed_contract_v1",
            &["svf_extapi_memcpy_semantics_v1", "llvm16_tli_memcpy_arg1_readonly_semantics_v1"],
        ),
        ("memcmp", 0, "read") => (
            "memcmp_v1", 0, "read",
            ExternalMemoryExtentKind::BytesFromFormal, Some(2),
            "crema_efm2_closed_contract_v1",
            &["llvm16_tli_memcmp_argmem_read_semantics_v1", "llvm16_memorylocation_memcmp_formal_semantics_v1"],
        ),
        ("memcmp", 1, "read") => (
            "memcmp_v1", 1, "read",
            ExternalMemoryExtentKind::BytesFromFormal, Some(2),
            "crema_efm2_closed_contract_v1",
            &["llvm16_tli_memcmp_argmem_read_semantics_v1", "llvm16_memorylocation_memcmp_formal_semantics_v1"],
        ),
        ("write", 1, "read") => (
            "posix_write_v1", 1, "read",
            ExternalMemoryExtentKind::BytesFromFormal, Some(2),
            "crema_efm2_closed_contract_v1",
            &["posix_write_buffer_semantics_v1", "llvm16_tli_write_arg1_readonly_semantics_v1"],
        ),
        ("memmove", 0, "write") => (
            "memmove_v1", 0, "write",
            ExternalMemoryExtentKind::BytesFromFormal, Some(2),
            "crema_efm2_closed_contract_v1",
            &["posix_memmove_n_byte_copy_semantics_v1", "llvm16_memmove_formal_semantics_v1", "llvm16_tli_memmove_recognition_v1"],
        ),
        ("memmove", 1, "read") => (
            "memmove_v1", 1, "read",
            ExternalMemoryExtentKind::BytesFromFormal, Some(2),
            "crema_efm2_closed_contract_v1",
            &["posix_memmove_n_byte_copy_semantics_v1", "llvm16_memmove_formal_semantics_v1", "llvm16_tli_memmove_recognition_v1"],
        ),
        ("memchr", 0, "read") => (
            "memchr_bounded_read_v1", 0, "read",
            ExternalMemoryExtentKind::BytesFromFormal, Some(2),
            "crema_efm2_closed_contract_v1",
            &["posix_memchr_bounded_read_semantics_v1", "llvm16_tli_memchr_recognition_v1"],
        ),
        ("strchr", 0, "read") => (
            "strchr_read_c_string_v1", 0, "read",
            ExternalMemoryExtentKind::CStringUntilNul, None,
            "crema_efm2_closed_contract_v1",
            &["posix_strchr_c_string_read_semantics_v1"],
        ),
        _ => {
            return Err(format!(
                "external_formal_memory_effects_v2 unsupported closed tuple: callee={} formal={} access={}",
                record.callee, record.formal_index, record.access
            ));
        }
    };

    if record.semantic_class != expected.0
        || record.formal_index != expected.1
        || record.access != expected.2
        || record.size_argument_index.is_some()
        || record.extent_kind != Some(expected.3)
        || record.extent_argument_index != expected.4
        || record.basis != expected.5
    {
        return Err(format!(
            "external_formal_memory_effects_v2 invalid proof tuple at '{}' for '{}'/arg{}",
            record.node, record.callee, record.formal_index
        ));
    }
    let expected_sources = expected.6.iter().map(|source| source.to_string()).collect::<Vec<_>>();
    if record.semantic_sources != expected_sources {
        return Err(format!(
            "external_formal_memory_effects_v2 invalid semantic source set at '{}' for '{}'/arg{}",
            record.node, record.callee, record.formal_index
        ));
    }
    Ok(())
}

fn validate_allocation_memory(
    node_id: &str,
    memory: &AbstractAllocationMemoryAnnotation,
    allocations: &BTreeMap<String, AbstractAllocation>,
) -> Result<(), String> {
    let mut seen = BTreeSet::new();
    for cell in &memory.cells {
        if !allocations.contains_key(&cell.allocation) {
            return Err(format!(
                "node '{}' allocation_post references undeclared allocation '{}'",
                node_id, cell.allocation
            ));
        }
        if !seen.insert(cell.allocation.clone()) {
            return Err(format!(
                "node '{}' allocation_post contains duplicate allocation '{}'",
                node_id, cell.allocation
            ));
        }
    }
    Ok(())
}

fn validate_contract(contract: &AllocationContract, field: &str) -> Result<(), String> {
    if !matches!(contract.family.as_str(), "rust_global" | "c_malloc" | "unknown") {
        return Err(format!("{field} has unsupported family '{}'", contract.family));
    }
    if contract.operation.is_empty() {
        return Err(format!("{field} has empty operation"));
    }
    if !matches!(contract.language.as_str(), "rust" | "c" | "unknown") {
        return Err(format!("{field} has unsupported language '{}'", contract.language));
    }
    Ok(())
}


/// allocation_contracts_v2 closed producer-evidence basis vocabulary.
///
/// The producer is solely responsible for proving the basis.  The checker only
/// validates that a claimed basis is compatible with the serialized family and
/// operation; it never parses owner/allocator DefPath strings to infer a family.
fn validate_v2_deallocator_contract(
    contract: &AllocationContract,
    field: &str,
    allow_v3: bool,
    allow_v4: bool,
) -> Result<(), String> {
    let basis = contract.basis.as_deref().ok_or_else(|| {
        format!("{field} requires proof field 'basis' under allocation_contracts_v2")
    })?;

    match basis {
        "rust_box_global_drop" | "rust_vec_global_drop" | "rust_cstring_global_drop" => {
            if contract.family != "rust_global" || contract.operation != "drop" || contract.language != "rust" {
                return Err(format!(
                    "{field} basis '{basis}' requires family=rust_global operation=drop language=rust"
                ));
            }
            if contract.owner_def_path.as_deref().map_or(true, str::is_empty)
                || contract.allocator_def_path.as_deref().map_or(true, str::is_empty)
            {
                return Err(format!(
                    "{field} basis '{basis}' requires diagnostic owner_def_path and allocator_def_path"
                ));
            }
            if contract.callee_def_path.is_some() {
                return Err(format!(
                    "{field} basis '{basis}' does not accept explicit-call provenance"
                ));
            }
        }
        "rust_string_global_drop" => {
            if !allow_v4 {
                return Err(format!(
                    "{field} basis 'rust_string_global_drop' requires artifact capability allocation_contracts_v4"
                ));
            }
            if contract.family != "rust_global" || contract.operation != "drop" || contract.language != "rust" {
                return Err(format!(
                    "{field} basis 'rust_string_global_drop' requires family=rust_global operation=drop language=rust"
                ));
            }
            if contract.owner_def_path.as_deref().map_or(true, str::is_empty)
                || contract.allocator_def_path.as_deref().map_or(true, str::is_empty)
            {
                return Err(format!(
                    "{field} basis 'rust_string_global_drop' requires diagnostic owner_def_path and allocator_def_path"
                ));
            }
            if contract.callee_def_path.is_some() {
                return Err(format!(
                    "{field} basis 'rust_string_global_drop' does not accept explicit-call provenance"
                ));
            }
        }
        "rust_global_dealloc_api" => {
            if contract.family != "rust_global" || contract.operation != "dealloc" || contract.language != "rust" {
                return Err(format!(
                    "{field} basis '{basis}' requires family=rust_global operation=dealloc language=rust"
                ));
            }
            if contract.owner_def_path.is_some() || contract.allocator_def_path.is_some() {
                return Err(format!(
                    "{field} basis '{basis}' does not accept typed-drop provenance fields"
                ));
            }
            if contract.callee_def_path.as_deref().map_or(true, str::is_empty) {
                return Err(format!(
                    "{field} basis '{basis}' requires producer audit field callee_def_path"
                ));
            }
        }
        "rust_mem_drop_owned_box_global_v1" => {
            if !allow_v3 {
                return Err(format!(
                    "{field} basis 'rust_mem_drop_owned_box_global_v1' requires artifact capability allocation_contracts_v3"
                ));
            }
            if contract.family != "rust_global" || contract.operation != "drop" || contract.language != "rust" {
                return Err(format!(
                    "{field} basis 'rust_mem_drop_owned_box_global_v1' requires family=rust_global operation=drop language=rust"
                ));
            }
            if contract.owner_def_path.as_deref().map_or(true, str::is_empty)
                || contract.allocator_def_path.as_deref().map_or(true, str::is_empty)
                || contract.callee_def_path.as_deref().map_or(true, str::is_empty)
            {
                return Err(format!(
                    "{field} basis 'rust_mem_drop_owned_box_global_v1' requires producer audit fields owner_def_path, allocator_def_path, and callee_def_path"
                ));
            }
        }
        "structural_c_free_v1" => {
            if contract.family != "c_malloc" || contract.operation != "free" || contract.language != "c" {
                return Err(format!(
                    "{field} basis '{basis}' requires family=c_malloc operation=free language=c"
                ));
            }
            if contract.owner_def_path.is_some() || contract.allocator_def_path.is_some() || contract.callee_def_path.is_some() {
                return Err(format!(
                    "{field} basis '{basis}' does not accept Rust provenance fields"
                ));
            }
        }
        "unresolved" => {
            if contract.family != "unknown" {
                return Err(format!(
                    "{field} basis 'unresolved' must remain family=unknown"
                ));
            }
            if contract.owner_def_path.is_some() || contract.allocator_def_path.is_some() || contract.callee_def_path.is_some() {
                return Err(format!(
                    "{field} unresolved contracts must not carry provenance fields"
                ));
            }
        }
        other => return Err(format!("{field} has unsupported allocation_contracts_v2 basis '{other}'")),
    }
    Ok(())
}

fn validate_memory(
    node_id: &str,
    which: &str,
    mem: &AbstractMemoryAnnotation,
    variables: &BTreeMap<String, ProgramVariable>,
) -> Result<(), String> {
    let mut seen = BTreeSet::new();
    for cell in &mem.cells {
        if cell.aliases.is_empty() {
            return Err(format!("node '{node_id}' {which} contains an empty alias component"));
        }
        for v in &cell.aliases {
            if !variables.contains_key(v) {
                return Err(format!("node '{node_id}' {which} references undeclared variable '{v}'"));
            }
            if !seen.insert(v.clone()) {
                return Err(format!("node '{node_id}' {which}: variable '{v}' appears in more than one abstract allocation"));
            }
        }
    }
    Ok(())
}

#[cfg(test)]
mod tests {
    #[test]
    fn context_explicit_rust_allocator_guard_matches_execution_site_not_canonical_site() {
        let exec = "rust::exec-v1::opaque::bb5";
        let canonical = "rust::main::bb5";
        assert!(super::allocation_return_basis_matches_site(
            "rust_foreign_decl_c_malloc_contract_v1",
            exec,
            exec,
            canonical,
        ));
        assert!(!super::allocation_return_basis_matches_site(
            "rust_foreign_decl_c_malloc_contract_v1",
            exec,
            canonical,
            canonical,
        ));
    }

    #[test]
    fn svf_allocator_guard_keeps_canonical_suffix_contract() {
        assert!(super::allocation_return_basis_matches_site(
            "svf_single_source_c_allocator_return_v1",
            "llvm::malloc::node12::rust::main::bb5",
            "rust::exec-v1::opaque::bb5",
            "rust::main::bb5",
        ));
    }
    use super::*;

    #[test]
    fn dcp1_closed_call_contract_adversarial() {
        let mut input = base();
        input.schema_version = 2;
        input.entry = "rust::main::bb0".into();
        input.capabilities.push("external_deallocation_call_provenance_v1".into());
        input.capabilities.push("mir_semantic_labels_v1".into());
        input.capabilities.push("mir_semantics_v2".into());
        input.nodes[0].id = input.entry.clone();
        input.nodes[0].semantic_labels.push("term:call".into());
        input.variables.push(ProgramVariable {
            id: "rust::main::Local(_1)".into(), language: ProgramLanguage::Rust,
            display: None, function: None,
        });
        let k = Kripke::from_annotated_icfg(input).unwrap();
        let valid = serde_json::json!({"external_deallocation_call_provenance": [{
            "node":"rust::main::bb0", "callee":"free", "arity":1,
            "formal_index":0, "actual_variable":"rust::main::Local(_1)",
            "family":"c_malloc", "operation":"free", "language":"c",
            "body_status":"bodyless", "certainty":"may_effect",
            "basis":"rust_mir_exact_external_free_call_v1"
        }]});
        assert!(k.validate_external_deallocation_call_provenance_json(valid.get("external_deallocation_call_provenance")).is_ok());
        let mut nullable = valid.clone();
        nullable["external_deallocation_call_provenance"][0]["actual_variable"] = serde_json::Value::Null;
        assert!(k.validate_external_deallocation_call_provenance_json(nullable.get("external_deallocation_call_provenance")).is_ok());
        for (field, value) in [
            ("callee", serde_json::json!("my_free")), ("arity", serde_json::json!(2)),
            ("formal_index", serde_json::json!(1)), ("family", serde_json::json!("rust_global")),
            ("operation", serde_json::json!("drop")), ("language", serde_json::json!("rust")),
            ("body_status", serde_json::json!("represented")),
            ("certainty", serde_json::json!("must_effect")),
            ("basis", serde_json::json!("text_free_match")),
            ("node", serde_json::json!("rust::main::bb99")),
            ("actual_variable", serde_json::json!("rust::other::Local(_1)")),
            ("actual_variable", serde_json::json!("rust::main::Local(_99)")),
        ] {
            let mut attacked = valid.clone();
            attacked["external_deallocation_call_provenance"][0][field] = value;
            assert!(k.validate_external_deallocation_call_provenance_json(attacked.get("external_deallocation_call_provenance")).is_err(), "{field}");
        }
        let mut duplicate = valid.clone();
        let record = duplicate["external_deallocation_call_provenance"][0].clone();
        duplicate["external_deallocation_call_provenance"].as_array_mut().unwrap().push(record);
        assert!(k.validate_external_deallocation_call_provenance_json(duplicate.get("external_deallocation_call_provenance")).is_err());
        let mut extra = valid.clone();
        extra["external_deallocation_call_provenance"][0]["extra"] = serde_json::json!(1);
        assert!(k.validate_external_deallocation_call_provenance_json(extra.get("external_deallocation_call_provenance")).is_err());
        let mut no_cap = k.clone();
        no_cap.capabilities.remove("external_deallocation_call_provenance_v1");
        assert!(no_cap.validate_external_deallocation_call_provenance_json(valid.get("external_deallocation_call_provenance")).is_err());
        assert!(k.validate_external_deallocation_call_provenance_json(None).is_err());
        let mut noncall = k.clone();
        noncall.nodes.get_mut("rust::main::bb0").unwrap().semantic_labels.clear();
        assert!(noncall.validate_external_deallocation_call_provenance_json(valid.get("external_deallocation_call_provenance")).is_err());
        let mut represented = k.clone();
        let mut body = represented.nodes["rust::main::bb0"].clone();
        body.id = "llvm::free::node1".into();
        represented.nodes.insert(body.id.clone(), body);
        assert!(represented.validate_external_deallocation_call_provenance_json(valid.get("external_deallocation_call_provenance")).is_err());
    }

    fn mem(aliases: &[&str], value: CellValue) -> AbstractMemoryAnnotation {
        AbstractMemoryAnnotation { cells: vec![AbstractCell {
            aliases: aliases.iter().map(|x| x.to_string()).collect(), value
        }] }
    }

    fn valid_efx1_memory(readwrite: bool) -> LlvmMemoryAccessEvidenceV1 {
        LlvmMemoryAccessEvidenceV1 {
            argmem: if readwrite { "readwrite" } else { "none" }.into(),
            inaccessiblemem: if readwrite { "readwrite" } else { "none" }.into(),
            other: "none".into(),
            encoded: 0,
        }
    }

    fn valid_efx1_evidence() -> LlvmMemoryEffectsEvidenceV1 {
        let explicit = LlvmFunctionEffectsEvidenceV1 {
            memory: valid_efx1_memory(true),
            formals: vec![LlvmFormalEffectsEvidenceV1 {
                index: 0,
                pointer_typed: true,
                ..Default::default()
            }],
            ..Default::default()
        };
        let inferred = LlvmFunctionEffectsEvidenceV1 {
            willreturn: true,
            memory_explicit: true,
            memory: valid_efx1_memory(true),
            alloc_kind: vec!["free".into()],
            alloc_family: Some("malloc".into()),
            formals: vec![LlvmFormalEffectsEvidenceV1 {
                index: 0,
                pointer_typed: true,
                nocapture: true,
                allocptr: true,
                ..Default::default()
            }],
            ..Default::default()
        };
        LlvmMemoryEffectsEvidenceV1 {
            schema: "llvm_memory_effects_v1".into(),
            llvm_version: "16.0.4".into(),
            explicit_basis: "llvm16_explicit_input_ir_v1".into(),
            tli_basis: "llvm16_tli_libfunc_attrs_v1".into(),
            modules: vec![LlvmEffectsModuleEvidenceV1 {
                input: "fixture.ll".into(),
                target_triple: "x86_64-pc-linux-gnu".into(),
                input_ir_verified: true,
                tli_clone_verified: true,
                functions: vec![LlvmFunctionEffectsRecordEvidenceV1 {
                    name: "free".into(),
                    is_declaration: true,
                    origin_explicit: "explicit_input_ir".into(),
                    explicit,
                    tli_recognized: true,
                    tli_libfunc: Some("free".into()),
                    origin_inferred: "llvm_tli_inferred".into(),
                    tli_inferred: inferred,
                    tli_changed: true,
                }],
                callsites_explicit: vec![],
                callsites_tli_inferred: vec![],
            }],
        }
    }

    fn valid_pts_evidence() -> SvfSolvedPointsToEvidenceV1 {
        SvfSolvedPointsToEvidenceV1 {
            schema: "svf_solved_points_to_v1".into(),
            analysis: "AndersenWaveDiff".into(),
            semantics: "may".into(),
            formal_mapping_schema: "svf_formal_arg_index_v1".into(),
            functions: vec![],
        }
    }

    fn base() -> AnnotatedIcfg {
        AnnotatedIcfg {
            external_negative_evidence: vec![],
            external_return_relations: vec![],
            external_return_call_bindings: vec![],
            schema_version: 1,
            capabilities: vec![],
            llvm_memory_effects: None,
            svf_solved_points_to: None,
            ffi_argument_identity: vec![],
            entry: "b0".into(),
            variables: vec![
                ProgramVariable { id: "rust::x".into(), language: ProgramLanguage::Rust, display: None, function: None },
                ProgramVariable { id: "c::p".into(), language: ProgramLanguage::C, display: None, function: None },
            ],
            allocations: vec![],
            external_deallocation_effects: vec![],
            external_formal_memory_effects: vec![],
            nodes: vec![AnnotatedNode {
                id: "b0".into(), successors: vec![],
                labels: vec![EventLabel { predicate: EventKind::Drop, variable: "c::p".into() }],
                semantic_labels: vec![],
                allocation_labels: vec![],
                allocation_disposition: vec![],
                identity: None,
                event_identity: None,
                    allocation_post: None,
                pre: mem(&["rust::x", "c::p"], CellValue::Alloc),
                post: mem(&["rust::x", "c::p"], CellValue::Top),
            }],
        }
    }

    #[test]
    fn ene1_closed_provenance_identity_and_contradictions() {
        let mut input = base();
        input.entry = "rust::main::bb0".into();
        input.nodes[0].id = input.entry.clone(); input.nodes[0].labels.clear();
        input.nodes[0].semantic_labels = vec!["term:call".into()];
        input.variables = vec![ProgramVariable { id: "rust::main::Local(_1)".into(), language: ProgramLanguage::Rust, display: None, function: None }];
        let mut effects = valid_efx1_evidence();
        let f = &mut effects.modules[0].functions[0];
        f.name = "observe".into(); f.explicit.formals[0].pointer_typed = true;
        f.explicit.formals[0].nofree = true; f.explicit.nofree = true;
        f.explicit.formals[0].nocapture = true; f.explicit.alloc_kind.clear();
        f.tli_inferred = f.explicit.clone(); f.tli_changed = false;
        let records: Vec<ExternalNegativeEvidenceRecord> = serde_json::from_value(serde_json::json!([
            {"node":"rust::main::bb0", "callee":"observe", "evidence_kind":"no_free_formal", "formal_index":0,
             "actual_variable":"rust::main::Local(_1)", "evidence_source":"llvm16_explicit_ir", "basis":"llvm16_explicit_formal_nofree_v1",
             "evidence_module":0,"evidence_function":0,"attribute_origin":"callee_declaration",
             "call_arguments":["rust::main::Local(_1)"],"body_status":"bodyless","binding_basis":"rustc_mir_call_binding_v1"}
        ])).unwrap();
        let vars = input.variables.iter().cloned().map(|v| (v.id.clone(),v)).collect();
        let nodes = input.nodes.iter().cloned().map(|n| (n.id.clone(),n)).collect();
        let validate = |rs: &[ExternalNegativeEvidenceRecord], ef: &LlvmMemoryEffectsEvidenceV1| validate_external_negative_evidence(rs, Some(ef), &vars, &nodes);
        validate(&records, &effects).unwrap();
        // A1-A10/A13: closed kinds, provenance, indices and exact actuals.
        for (field, value) in [
            ("evidence_kind", serde_json::json!("capture")), ("basis",serde_json::json!("wrong")),
            ("evidence_source",serde_json::json!("llvm16_verified_tli")), ("formal_index",serde_json::json!(1)),
            ("actual_variable",serde_json::json!("rust::other::Local(_1)")),
            ("body_status",serde_json::json!("represented")), ("evidence_function",serde_json::json!(99)),
        ] {
            let mut raw = serde_json::to_value(&records).unwrap(); raw[0][field] = value;
            let attacked: Vec<ExternalNegativeEvidenceRecord> = serde_json::from_value(raw).unwrap(); assert!(validate(&attacked,&effects).is_err(), "{field}");
        }
        for field in ["formal_index", "actual_variable"] {
            let mut raw = serde_json::to_value(&records).unwrap(); raw[0].as_object_mut().unwrap().remove(field);
            let attacked: Vec<ExternalNegativeEvidenceRecord> = serde_json::from_value(raw).unwrap(); assert!(validate(&attacked,&effects).is_err());
        }
        assert!(validate(&[records[0].clone(), records[0].clone()],&effects).is_err());
        let mut function = records[0].clone(); function.evidence_kind = "no_free_function".into();
        function.basis = "llvm16_explicit_function_nofree_v1".into();
        assert!(validate(&[function.clone()],&effects).is_err());
        function.formal_index = None; function.actual_variable = None;
        validate(&[function.clone()],&effects).unwrap();
        // A14-A16: positive FreeArg/ReallocArg proof must not be erased.
        for operation in ["free", "realloc"] {
            let mut conflicting = effects.clone(); let f = &mut conflicting.modules[0].functions[0];
            f.explicit.alloc_kind = vec![operation.into()]; f.explicit.formals[0].allocptr = true;
            f.tli_inferred = f.explicit.clone();
            assert!(validate(&records,&conflicting).unwrap_err().contains("contradictory"));
            assert!(validate(&[function.clone()],&conflicting).unwrap_err().contains("contradictory"));
        }
        // Conjunction is stored, with zero ordinary event or state mutation.
        let mut capture = records[0].clone(); capture.evidence_kind = "no_capture_formal".into();
        capture.basis = "llvm16_explicit_formal_nocapture_v1".into();
        let before = serde_json::to_value(&input).unwrap();
        validate(&[function, capture],&effects).unwrap();
        assert_eq!(serde_json::to_value(&input).unwrap(), before);
    }

    fn efm1_valid_strlen_input() -> AnnotatedIcfg {
        let mut input = base();
        input.schema_version = 2;
        input.capabilities = vec![
            "mir_semantic_labels_v1".into(),
            "mir_semantics_v2".into(),
            "external_formal_memory_effects_v1".into(),
        ];
        input.entry = "rust::main::bb0".into();
        input.variables.push(ProgramVariable {
            id: "Local(_1)".into(),
            language: ProgramLanguage::Rust,
            display: None,
            function: None,
        });
        input.variables.push(ProgramVariable {
            id: "rust::main::Local(_1)".into(),
            language: ProgramLanguage::Rust,
            display: None,
            function: None,
        });
        input.nodes[0].id = "rust::main::bb0".into();
        input.nodes[0].semantic_labels = vec!["term:call".into()];
        input.nodes[0].labels = vec![EventLabel {
            predicate: EventKind::Read,
            variable: "Local(_1)".into(),
        }];
        input.external_formal_memory_effects = vec![ExternalFormalMemoryEffectRecord {
            node: "rust::main::bb0".into(),
            callee: "strlen".into(),
            semantic_class: "strlen_read_c_string_v1".into(),
            formal_index: 0,
            access: "read".into(),
            event_variable: "Local(_1)".into(),
            actual_variable: "rust::main::Local(_1)".into(),
            size_argument_index: None,
            extent_kind: None,
            extent_argument_index: None,
            basis: "crema_efm1_closed_contract_v1".into(),
            semantic_sources: vec!["svf_absextapi_strlen_semantics_v1".into(), "llvm16_tli_strlen_argmem_read_semantics_v1".into()],
        }];
        input
    }

    fn err1_valid_input() -> AnnotatedIcfg {
        let mut input = base();
        input.schema_version = 2;
        input.entry = "rust::main::bb0".into();
        input.capabilities = vec!["mir_semantic_labels_v1".into(), "mir_semantics_v2".into(), "external_return_relations_v1".into()];
        input.nodes[0].id = input.entry.clone();
        input.nodes[0].semantic_labels = vec!["term:call".into()];
        input.nodes[0].labels.clear();
        input.nodes[0].pre = Default::default();
        input.nodes[0].post = Default::default();
        input.variables = ["rust::main::Local(_1)", "rust::main::Local(_2)", "rust::main::Local(_3)"]
            .into_iter().map(|id| ProgramVariable { id: id.into(), language: ProgramLanguage::Rust, display: None, function: None }).collect();
        input.external_return_relations = serde_json::from_value(serde_json::json!([{
            "node":"rust::main::bb0", "callee":"memmove", "arity":3,
            "semantic_class":"memmove_return_dst_v1", "relation_kind":"exact_argument_alias",
            "result_variable":"rust::main::Local(_3)", "source_formal_index":0,
            "source_actual_variable":"rust::main::Local(_1)", "nullability":"same_as_source",
            "ownership":"alias_existing", "basis":"crema_err1_closed_contract_v1",
            "semantic_sources":["posix_memmove_returns_destination_v1"]
        }])).unwrap();
        input.external_return_call_bindings = serde_json::from_value(serde_json::json!([{
            "node":"rust::main::bb0", "callee":"memmove", "arguments":["rust::main::Local(_1)","rust::main::Local(_2)",null],
            "result_variable":"rust::main::Local(_3)", "body_status":"bodyless", "basis":"rustc_mir_call_binding_v1"
        }])).unwrap();
        input
    }

    #[test]
    fn err1_accepts_and_rejects_closed_tuple_and_call_identity_attacks() {
        assert!(Kripke::from_annotated_icfg(err1_valid_input()).is_ok());
        let valid = serde_json::to_value(err1_valid_input()).unwrap();
        for (field, value) in [
            ("callee", serde_json::json!("my_memmove")), ("arity", serde_json::json!(2)),
            ("semantic_class", serde_json::json!("memcpy_return_dst_v1")),
            ("relation_kind", serde_json::json!("nullable_derived_alias")),
            ("source_formal_index", serde_json::json!(1)), ("source_actual_variable", serde_json::Value::Null),
            ("nullability", serde_json::json!("nullable")), ("ownership", serde_json::json!("borrowed_external")),
            ("basis", serde_json::json!("wrong")), ("semantic_sources", serde_json::json!([])),
            ("result_variable", serde_json::json!("rust::main::Local(_99)")),
            ("result_variable", serde_json::json!("rust::other::Local(_3)")),
            ("result_variable", serde_json::json!("rust::main::Local(_2)")),
            ("source_actual_variable", serde_json::json!("rust::other::Local(_1)")),
            ("source_actual_variable", serde_json::json!("rust::main::Local(_2)")),
        ] {
            let mut attacked = valid.clone(); attacked["external_return_relations"][0][field] = value;
            let input = serde_json::from_value(attacked).unwrap();
            assert!(Kripke::from_annotated_icfg(input).is_err(), "accepted malformed ERR1 {field}");
        }
        for mode in 0..5 {
            let mut input = err1_valid_input();
            match mode {
                0 => input.external_return_relations.push(input.external_return_relations[0].clone()),
                1 => input.capabilities.retain(|cap| cap != "external_return_relations_v1"),
                2 => input.external_return_relations.clear(),
                3 => input.external_return_call_bindings[0].body_status = "represented".into(),
                _ => input.nodes[0].allocation_labels.push(AllocationEventLabel {
                    predicate: EventKind::Alloc, allocation:"fabricated".into(), certainty:AllocationEventCertainty::MayAbstract, deallocator_contract:None,
                }),
            }
            assert!(Kripke::from_annotated_icfg(input).is_err());
        }
    }

    #[test]
    fn err1_derived_and_borrowed_do_not_certify_base_deallocation() {
        let mut input = err1_valid_input();
        let record = &mut input.external_return_relations[0];
        record.callee = "memchr".into(); record.semantic_class = "memchr_return_derived_v1".into();
        record.relation_kind = "nullable_derived_alias".into(); record.nullability = "nullable".into();
        record.semantic_sources = vec!["posix_memchr_nullable_derived_return_v1".into()];
        input.external_return_call_bindings[0].callee = "memchr".into();
        assert!(Kripke::from_annotated_icfg(input.clone()).is_ok());
        input.nodes[0].identity = Some(NodeIdentityAnnotation { points_to:vec![IdentityPointsToRecord {
            variable:"rust::main::Local(_3)".into(), allocations:vec!["A".into()],
        }], ..Default::default() });
        let node = &input.nodes[0];
        let variables = input.variables.iter().cloned().map(|v| (v.id.clone(),v)).collect();
        let nodes = BTreeMap::from([(node.id.clone(),node.clone())]);
        assert!(validate_external_return_relations(&input.external_return_relations,&input.external_return_call_bindings,&variables,&nodes,&BTreeMap::new()).unwrap_err().contains("base free"));
        input.nodes[0].identity = Some(NodeIdentityAnnotation { stack_refs:vec![serde_json::json!({
            "variable":"rust::main::Local(_3)", "places":[{"base":{"kind":"rust","function":"main","local":1},"projection":[]}]
        })], ..Default::default() });
        let nodes = BTreeMap::from([(input.nodes[0].id.clone(),input.nodes[0].clone())]);
        assert!(validate_external_return_relations(&input.external_return_relations,&input.external_return_call_bindings,&variables,&nodes,&BTreeMap::new()).unwrap_err().contains("stack reference"));

        let mut input = err1_valid_input();
        let record = &mut input.external_return_relations[0];
        record.callee = "getenv".into(); record.arity = 1; record.semantic_class = "getenv_borrowed_environment_v1".into();
        record.relation_kind = "nullable_borrowed_external".into(); record.nullability = "nullable".into(); record.ownership = "borrowed_external".into();
        record.source_formal_index = None; record.source_actual_variable = None;
        record.semantic_sources = vec!["posix_getenv_nullable_borrowed_environment_v1".into()];
        let call = &mut input.external_return_call_bindings[0]; call.callee = "getenv".into(); call.arguments.truncate(1);
        assert!(Kripke::from_annotated_icfg(input.clone()).is_ok());
        input.external_return_relations[0].source_actual_variable = Some("rust::main::Local(_1)".into());
        assert!(Kripke::from_annotated_icfg(input).is_err());
    }

    fn efm2_valid_memmove_input() -> AnnotatedIcfg {
        let mut input = base();
        input.schema_version = 2;
        input.capabilities = vec![
            "mir_semantic_labels_v1".into(),
            "mir_semantics_v2".into(),
            "external_formal_memory_effects_v2".into(),
        ];
        input.entry = "rust::main::bb0".into();
        for id in [
            "Local(_1)",
            "Local(_2)",
            "rust::main::Local(_1)",
            "rust::main::Local(_2)",
        ] {
            input.variables.push(ProgramVariable {
                id: id.into(),
                language: ProgramLanguage::Rust,
                display: None,
                function: None,
            });
        }
        input.nodes[0].id = "rust::main::bb0".into();
        input.nodes[0].semantic_labels = vec!["term:call".into()];
        input.nodes[0].labels = vec![
            EventLabel {
                predicate: EventKind::Write,
                variable: "Local(_1)".into(),
            },
            EventLabel {
                predicate: EventKind::Read,
                variable: "Local(_2)".into(),
            },
        ];
        let sources = vec![
            "posix_memmove_n_byte_copy_semantics_v1".into(),
            "llvm16_memmove_formal_semantics_v1".into(),
            "llvm16_tli_memmove_recognition_v1".into(),
        ];
        input.external_formal_memory_effects = vec![
            ExternalFormalMemoryEffectRecord {
                node: "rust::main::bb0".into(),
                callee: "memmove".into(),
                semantic_class: "memmove_v1".into(),
                formal_index: 0,
                access: "write".into(),
                event_variable: "Local(_1)".into(),
                actual_variable: "rust::main::Local(_1)".into(),
                size_argument_index: None,
                extent_kind: Some(ExternalMemoryExtentKind::BytesFromFormal),
                extent_argument_index: Some(2),
                basis: "crema_efm2_closed_contract_v1".into(),
                semantic_sources: sources.clone(),
            },
            ExternalFormalMemoryEffectRecord {
                node: "rust::main::bb0".into(),
                callee: "memmove".into(),
                semantic_class: "memmove_v1".into(),
                formal_index: 1,
                access: "read".into(),
                event_variable: "Local(_2)".into(),
                actual_variable: "rust::main::Local(_2)".into(),
                size_argument_index: None,
                extent_kind: Some(ExternalMemoryExtentKind::BytesFromFormal),
                extent_argument_index: Some(2),
                basis: "crema_efm2_closed_contract_v1".into(),
                semantic_sources: sources,
            },
        ];
        input
    }

    #[test]
    fn efm1_accepts_closed_formal_effect_with_matching_existing_event() {
        let input = efm1_valid_strlen_input();
        let k = Kripke::from_annotated_icfg(input).expect("valid EFM1 record");
        assert_eq!(k.external_formal_memory_effects.len(), 1);
        assert_eq!(k.external_formal_memory_effects[0].formal_index, 0);
    }

    #[test]
    fn efm2_accepts_closed_formal_effects_with_matching_existing_events() {
        let input = efm2_valid_memmove_input();
        let k = Kripke::from_annotated_icfg(input).expect("valid EFM2 records");
        assert_eq!(k.external_formal_memory_effects.len(), 2);
        assert_eq!(k.external_formal_memory_effects[0].extent_argument_index, Some(2));
    }

    #[test]
    fn efm2_rejects_wrong_callee_semantic_class_formal_access_extent_basis_and_sources() {
        let valid = efm2_valid_memmove_input();

        let mut wrong_callee = valid.clone();
        wrong_callee.external_formal_memory_effects[0].callee = "memmove_alias".into();
        assert!(Kripke::from_annotated_icfg(wrong_callee).unwrap_err().contains("unsupported closed tuple"));

        let mut wrong_class = valid.clone();
        wrong_class.external_formal_memory_effects[0].semantic_class = "memcpy_v1".into();
        assert!(Kripke::from_annotated_icfg(wrong_class).unwrap_err().contains("invalid proof tuple"));

        let mut wrong_formal = valid.clone();
        wrong_formal.external_formal_memory_effects[0].formal_index = 2;
        assert!(Kripke::from_annotated_icfg(wrong_formal).unwrap_err().contains("unsupported closed tuple"));

        let mut wrong_access = valid.clone();
        wrong_access.external_formal_memory_effects[0].access = "execute".into();
        assert!(Kripke::from_annotated_icfg(wrong_access).unwrap_err().contains("access must be read or write"));

        let mut wrong_extent_kind = valid.clone();
        wrong_extent_kind.external_formal_memory_effects[0].extent_kind =
            Some(ExternalMemoryExtentKind::CStringUntilNul);
        assert!(Kripke::from_annotated_icfg(wrong_extent_kind).unwrap_err().contains("invalid proof tuple"));

        let mut wrong_extent_index = valid.clone();
        wrong_extent_index.external_formal_memory_effects[0].extent_argument_index = Some(1);
        assert!(Kripke::from_annotated_icfg(wrong_extent_index).unwrap_err().contains("invalid proof tuple"));

        let mut wrong_basis = valid.clone();
        wrong_basis.external_formal_memory_effects[0].basis = "crema_efm1_closed_contract_v1".into();
        assert!(Kripke::from_annotated_icfg(wrong_basis).unwrap_err().contains("invalid proof tuple"));

        let mut wrong_sources = valid;
        wrong_sources.external_formal_memory_effects[0].semantic_sources.pop();
        assert!(Kripke::from_annotated_icfg(wrong_sources).unwrap_err().contains("invalid semantic source set"));
    }

    #[test]
    fn efm2_rejects_identity_event_node_and_duplicate_failures() {
        let valid = efm2_valid_memmove_input();

        let mut mismatched_actual = valid.clone();
        mismatched_actual.external_formal_memory_effects[0].actual_variable =
            "rust::main::Local(_2)".into();
        assert!(Kripke::from_annotated_icfg(mismatched_actual).unwrap_err().contains("actual/event variable mismatch"));

        let mut missing_event = valid.clone();
        missing_event.nodes[0].labels.retain(|label| label.predicate != EventKind::Write);
        assert!(Kripke::from_annotated_icfg(missing_event).unwrap_err().contains("lacks matching node event"));

        let mut cross_function = valid.clone();
        cross_function.variables.push(ProgramVariable {
            id: "rust::other::Local(_1)".into(),
            language: ProgramLanguage::Rust,
            display: None,
            function: None,
        });
        cross_function.external_formal_memory_effects[0].actual_variable =
            "rust::other::Local(_1)".into();
        assert!(Kripke::from_annotated_icfg(cross_function).unwrap_err().contains("outside node scope"));

        let mut duplicate = valid.clone();
        duplicate.external_formal_memory_effects.push(
            duplicate.external_formal_memory_effects[0].clone(),
        );
        assert!(Kripke::from_annotated_icfg(duplicate).unwrap_err().contains("duplicate external formal"));

        let mut unknown_node = valid.clone();
        unknown_node.external_formal_memory_effects[0].node = "rust::main::bb99".into();
        assert!(Kripke::from_annotated_icfg(unknown_node).unwrap_err().contains("unknown node"));

        let mut non_call = valid;
        non_call.nodes[0].semantic_labels.clear();
        assert!(Kripke::from_annotated_icfg(non_call).unwrap_err().contains("term:call"));
    }

    #[test]
    fn efm2_rejects_version_collision_and_legacy_extent_encoding() {
        let mut both = efm2_valid_memmove_input();
        both.capabilities.push("external_formal_memory_effects_v1".into());
        assert!(Kripke::from_annotated_icfg(both).unwrap_err().contains("mutually exclusive"));

        let mut legacy_extent = efm2_valid_memmove_input();
        legacy_extent.external_formal_memory_effects[0].size_argument_index = Some(2);
        legacy_extent.external_formal_memory_effects[0].extent_kind = None;
        legacy_extent.external_formal_memory_effects[0].extent_argument_index = None;
        assert!(Kripke::from_annotated_icfg(legacy_extent).unwrap_err().contains("invalid proof tuple"));
    }

    #[test]
    fn efm1_requires_mir_semantics_v2() {
        let mut input = efm1_valid_strlen_input();
        input.capabilities.retain(|cap| cap != "mir_semantics_v2");
        let err = Kripke::from_annotated_icfg(input).unwrap_err();
        assert!(err.contains("requires annotated ICFG schema v2 and mir_semantics_v2"));
    }

    #[test]
    fn efm1_capability_payload_are_atomic() {
        let mut missing = efm1_valid_strlen_input();
        missing.external_formal_memory_effects.clear();
        let err = Kripke::from_annotated_icfg(missing).unwrap_err();
        assert!(err.contains("capability and evidence records must appear together"));

        let mut naked = efm1_valid_strlen_input();
        naked.capabilities.clear();
        let err = Kripke::from_annotated_icfg(naked).unwrap_err();
        assert!(err.contains("capability and evidence records must appear together"));
    }

    #[test]
    fn efm1_rejects_wrong_formal_or_missing_matching_node_event() {
        let mut wrong = efm1_valid_strlen_input();
        wrong.external_formal_memory_effects[0].formal_index = 1;
        let err = Kripke::from_annotated_icfg(wrong).unwrap_err();
        assert!(err.contains("unsupported closed tuple") || err.contains("invalid proof tuple"));

        let mut missing_event = efm1_valid_strlen_input();
        missing_event.nodes[0].labels.clear();
        let err = Kripke::from_annotated_icfg(missing_event).unwrap_err();
        assert!(err.contains("lacks matching node event"));
    }

    #[test]
    fn efm1_rejects_non_call_node_and_cross_function_actual() {
        let mut non_call = efm1_valid_strlen_input();
        non_call.nodes[0].semantic_labels.clear();
        let err = Kripke::from_annotated_icfg(non_call).unwrap_err();
        assert!(err.contains("term:call"));

        let mut cross_scope = efm1_valid_strlen_input();
        cross_scope.variables.push(ProgramVariable {
            id: "rust::other::Local(_1)".into(),
            language: ProgramLanguage::Rust,
            display: None,
            function: None,
        });
        cross_scope.external_formal_memory_effects[0].actual_variable =
            "rust::other::Local(_1)".into();
        let err = Kripke::from_annotated_icfg(cross_scope).unwrap_err();
        assert!(err.contains("outside node scope"));
    }

    fn rbf2_family_consumer_fixture(source_family: &str) -> (AnnotatedIcfg, ReallocationBoundaryOverlay) {
        let mut input = base();
        input.schema_version = 2;
        input.capabilities = vec![
            "allocation_state_v1".into(),
            "allocation_contracts_v1".into(),
            "mir_semantic_labels_v1".into(),
            "mir_semantics_v2".into(),
            "reallocation_boundaries_v1".into(),
            "reallocation_boundaries_v2".into(),
        ];
        input.entry = "rust::main::bb0".into();
        input.variables = vec![
            ProgramVariable {
                id: "rust::main::Local(_1)".into(),
                language: ProgramLanguage::Rust,
                display: None,
                function: None,
            },
            ProgramVariable {
                id: "rust::main::Local(_2)".into(),
                language: ProgramLanguage::Rust,
                display: None,
                function: None,
            },
        ];
        input.allocations = vec![AbstractAllocation {
            id: "A".into(),
            display: None,
            site: Some(serde_json::json!({
                "kind": "rust_call",
                "node_id": "rust::main::bb0",
                "callee": "alloc::boxed::Box::<[u8;16]>::new"
            })),
            context: vec![],
            allocator_contract: Some(AllocationContract {
                family: source_family.into(),
                operation: if source_family == "c_malloc" { "strdup".into() } else { "box_new".into() },
                language: if source_family == "c_malloc" { "c".into() } else { "rust".into() },
                basis: None,
                owner_def_path: None,
                allocator_def_path: None,
                callee_def_path: None,
            }),
        }];
        input.nodes = vec![AnnotatedNode {
            id: "rust::main::bb0".into(),
            successors: vec![],
            labels: vec![],
            semantic_labels: vec!["term:call".into()],
            allocation_labels: vec![],
            allocation_disposition: vec![],
            identity: Some(NodeIdentityAnnotation {
                uncertain_resource_effects: vec![], place_points_to: vec![],
                access_bases: vec![],
                points_to: vec![IdentityPointsToRecord {
                    variable: "rust::main::Local(_1)".into(),
                    allocations: vec!["A".into()],
                }],
                stack_refs: vec![],
            }),
            event_identity: None,
            allocation_post: Some(AbstractAllocationMemoryAnnotation {
                cells: vec![AbstractAllocationCell {
                    allocation: "A".into(),
                    value: CellValue::Top,
                }],
            }),
            pre: AbstractMemoryAnnotation::default(),
            post: AbstractMemoryAnnotation::default(),
        }];
        let boundaries = vec![ReallocationBoundaryRecord {
            node: "rust::main::bb0".into(),
            source_allocation: "A".into(),
            source_variable: "rust::main::Local(_1)".into(),
            result_variable: "rust::main::Local(_2)".into(),
            family: "c_malloc".into(),
            operation: "realloc".into(),
            certainty: "may_abstract".into(),
            status: "conditional_unmodeled".into(),
            basis: "rust_foreign_decl_c_realloc_allocptr_family_v2".into(),
            size_semantics: "unknown".into(),
        }];
        (input, boundaries)
    }

    #[test]
    fn rbf2_allocator_consumer_mismatch_is_may_truth_without_synthetic_drop() {
        let (input, boundaries) = rbf2_family_consumer_fixture("rust_global");
        let k = Kripke::from_annotated_icfg_with_all_diagnostic_overlays(
            input,
            PanicLifecycleOverlay::new(),
            None,
            SourceProvenanceOverlay::new(),
            None,
            Some(boundaries),
            None,
        )
        .expect("valid RBF2 family-consumer record");
        assert_eq!(
            k.totalized_for_cqpl_truth().allocation_label_hold(
                "rust::main::bb0",
                "A",
                LabelPredicate::AllocatorMismatch,
            ),
            Truth::Unknown,
        );
        assert!(k.nodes["rust::main::bb0"].allocation_labels.is_empty());
    }

    #[test]
    fn rbf2_same_family_consumer_does_not_invent_allocator_mismatch() {
        let (input, boundaries) = rbf2_family_consumer_fixture("c_malloc");
        let k = Kripke::from_annotated_icfg_with_all_diagnostic_overlays(
            input,
            PanicLifecycleOverlay::new(),
            None,
            SourceProvenanceOverlay::new(),
            None,
            Some(boundaries),
            None,
        )
        .expect("valid same-family RBF2 record");
        assert_eq!(
            k.totalized_for_cqpl_truth().allocation_label_hold(
                "rust::main::bb0",
                "A",
                LabelPredicate::AllocatorMismatch,
            ),
            Truth::False,
        );
    }

    #[test]
    fn rbf2_requires_a_mir_call_anchor() {
        let (mut input, boundaries) = rbf2_family_consumer_fixture("rust_global");
        input.nodes[0].semantic_labels.clear();
        let err = Kripke::from_annotated_icfg_with_all_diagnostic_overlays(
            input,
            PanicLifecycleOverlay::new(),
            None,
            SourceProvenanceOverlay::new(),
            None,
            Some(boundaries),
            None,
        )
        .unwrap_err();
        assert!(err.contains("MIR call node"), "unexpected error: {err}");
    }

    #[test]
    fn cqpl_truth_totalization_adds_quiescent_completion_without_mutating_source() {
        let mut input = base();
        input.nodes[0].identity = Some(NodeIdentityAnnotation::default());
        input.nodes[0].event_identity = Some(NodeIdentityAnnotation::default());
        let k = Kripke::from_annotated_icfg(input).unwrap();
        assert!(k.nodes["b0"].successors.is_empty());
        assert_eq!(k.nodes["b0"].labels.len(), 1);

        let total = k.totalized_for_cqpl_truth();
        assert!(k.nodes["b0"].successors.is_empty(), "source Kripke must remain unchanged");
        assert_eq!(total.nodes["b0"].successors.len(), 1);
        let completion_id = &total.nodes["b0"].successors[0];
        let completion = &total.nodes[completion_id];

        assert_eq!(completion.successors, vec![completion_id.clone()]);
        assert!(completion.labels.is_empty());
        assert!(completion.semantic_labels.is_empty());
        assert!(completion.allocation_labels.is_empty());
        assert!(completion.allocation_disposition.is_empty());
        assert_eq!(completion.identity, k.nodes["b0"].identity);
        assert!(completion.event_identity.is_none());
        assert_eq!(&completion.pre, &k.nodes["b0"].post);
        assert_eq!(&completion.post, &k.nodes["b0"].post);
        assert!(total.nodes.values().all(|node| !node.successors.is_empty()));
    }

    #[test]
    fn cqpl_truth_totalization_adds_exactly_one_completion_per_deadlock() {
        let k = Kripke::from_annotated_icfg(base()).unwrap();
        let deadlocks = k.nodes.values().filter(|node| node.successors.is_empty()).count();
        let total = k.totalized_for_cqpl_truth();
        assert_eq!(total.nodes.len(), k.nodes.len() + deadlocks);
        assert!(total.nodes.values().all(|node| !node.successors.is_empty()));
    }

    #[test]
    fn cqpl_truth_totalization_preserves_producer_typed_edges_and_freezes_lifecycle_state() {
        let mut k = Kripke::from_annotated_icfg(base()).unwrap();
        k.typed_edges = vec![TypedEdgeRecord {
            source: "producer".into(),
            destination: "consumer".into(),
            flow: TypedEdgeFlow::Normal,
            label: Some("test producer edge".into()),
            source_label: None,
            destination_label: None,
        }];
        k.panic_lifecycle.insert(
            "b0".into(),
            vec![PanicLifecycleRecord {
                allocation: "A".into(),
                certainty: AllocationEventCertainty::MayAbstract,
                may_own: true,
                may_partial_drop: true,
                may_stale_owner: true,
                may_committed: false,
                may_complete: false,
            }],
        );
        k.panic_lifecycle
            .set_coverage("b0", PanicLifecycleCoverage::Unresolved);

        let before_edges = k.typed_edges.clone();
        let total = k.totalized_for_cqpl_truth();
        let completion_id = total.nodes["b0"].successors[0].clone();

        assert_eq!(k.typed_edges, before_edges, "truth totalization must not mutate producer typed edges");
        assert_eq!(total.panic_lifecycle.get(&completion_id).map(Vec::len), Some(1));
        assert_eq!(
            total.panic_lifecycle.coverage_at(&completion_id),
            Some(PanicLifecycleCoverage::Unresolved)
        );
    }

    #[test]
    fn w1_source_provenance_overlay_parses_structured_event_anchors() {
        let raw = serde_json::json!({
            "nodes": [{
                "id": "b0",
                "source_provenance": {
                    "language": "rust",
                    "anchors": [{
                        "kind": "mir_terminator",
                        "raw_span": "/tmp/project/src/main.rs:8:5: 8:14 (#1)",
                        "parsed_span": {
                            "file": "/tmp/project/src/main.rs",
                            "start_line": 8,
                            "start_column": 5,
                            "end_line": 8,
                            "end_column": 14
                        },
                        "basis": "rustc_mir_source_info_v1"
                    }],
                    "allocation_events": [{
                        "predicate": "drop",
                        "allocation": "A",
                        "certainty": "may_abstract",
                        "anchors": [{
                            "kind": "mir_terminator",
                            "raw_span": "/tmp/project/src/main.rs:8:5: 8:14 (#1)",
                            "parsed_span": {
                                "file": "/tmp/project/src/main.rs",
                                "start_line": 8,
                                "start_column": 5,
                                "end_line": 8,
                                "end_column": 14
                            },
                            "basis": "rustc_mir_source_info_v1"
                        }]
                    }]
                }
            }]
        });
        let overlay = source_provenance_overlay_from_json(&raw).unwrap();
        let provenance = overlay.get("b0").unwrap();
        assert_eq!(provenance.language, "rust");
        assert_eq!(provenance.anchors.len(), 1);
        assert_eq!(provenance.allocation_events.len(), 1);
        assert_eq!(provenance.allocation_events[0].predicate, EventKind::Drop);
        assert_eq!(provenance.allocation_events[0].certainty, AllocationEventCertainty::MayAbstract);
    }

    #[test]
    fn w1_source_provenance_is_additive_and_must_match_existing_allocation_events() {
        let mut input = base();
        input.schema_version = 2;
        input.capabilities = vec!["source_provenance_v1".into()];
        input.allocations = vec![AbstractAllocation {
            id: "A".into(),
            display: None,
            site: Some(serde_json::json!({
                "kind": "rust_call",
                "node_id": "b0",
                "callee": "alloc::boxed::Box::<i32>::new"
            })),
            context: vec![],
            allocator_contract: None,
        }];
        input.nodes[0].allocation_labels = vec![AllocationEventLabel {
            predicate: EventKind::Drop,
            allocation: "A".into(),
            certainty: AllocationEventCertainty::MayAbstract,
            deallocator_contract: None,
        }];
        let anchor = SourceAnchor {
            kind: "mir_terminator".into(),
            statement_index: None,
            raw_span: "/tmp/project/src/main.rs:8:5: 8:14 (#1)".into(),
            parsed_span: Some(ParsedSourceSpan {
                file: "/tmp/project/src/main.rs".into(),
                start_line: 8,
                start_column: 5,
                end_line: 8,
                end_column: 14,
            }),
            basis: "rustc_mir_source_info_v1".into(),
        };
        let mut overlay = SourceProvenanceOverlay::new();
        overlay.insert("b0".into(), NodeSourceProvenance {
            language: "rust".into(),
            anchors: vec![anchor.clone()],
            allocation_events: vec![AllocationEventSourceRecord {
                predicate: EventKind::Drop,
                allocation: "A".into(),
                certainty: AllocationEventCertainty::MayAbstract,
                anchors: vec![anchor.clone()],
            }],
        });

        let k = Kripke::from_annotated_icfg_with_all_overlays(
            input.clone(),
            PanicLifecycleOverlay::new(),
            None,
            overlay.clone(),
        ).unwrap();
        assert_eq!(
            k.allocation_event_source_anchors("b0", "A", EventKind::Drop),
            vec![anchor]
        );

        let mut bad = overlay;
        bad.get_mut("b0").unwrap().allocation_events[0].predicate = EventKind::Alloc;
        let err = Kripke::from_annotated_icfg_with_all_overlays(
            input,
            PanicLifecycleOverlay::new(),
            None,
            bad,
        ).unwrap_err();
        assert!(err.contains("has no matching allocation_label"), "unexpected error: {err}");
    }

    #[test]
    fn w1_source_anchor_wire_format_matches_producer_optional_field_policy() {
        let anchor = SourceAnchor {
            kind: "mir_terminator".into(),
            statement_index: None,
            raw_span: "/tmp/project/src/main.rs:8:5: 8:14 (#1)".into(),
            parsed_span: Some(ParsedSourceSpan {
                file: "/tmp/project/src/main.rs".into(),
                start_line: 8,
                start_column: 5,
                end_line: 8,
                end_column: 14,
            }),
            basis: "rustc_mir_source_info_v1".into(),
        };
        let value = serde_json::to_value(&anchor).unwrap();
        assert!(value.get("statement_index").is_none());
        assert!(value.get("parsed_span").is_some());

        let mut without_parsed = anchor;
        without_parsed.parsed_span = None;
        let value = serde_json::to_value(&without_parsed).unwrap();
        assert!(value.get("statement_index").is_none());
        assert!(value.get("parsed_span").is_none());
    }

    #[test]
    fn w1_source_provenance_capability_and_payload_are_atomic() {
        let mut input = base();
        input.schema_version = 2;
        input.capabilities = vec!["source_provenance_v1".into()];
        let err = Kripke::from_annotated_icfg_with_all_overlays(
            input,
            PanicLifecycleOverlay::new(),
            None,
            SourceProvenanceOverlay::new(),
        ).unwrap_err();
        assert!(err.contains("capability and node provenance overlay"), "unexpected error: {err}");
    }

    #[test]
    fn cross_language_alias_lifts_labels_and_post_state() {
        let k = Kripke::from_annotated_icfg(base()).unwrap();
        assert_eq!(k.label_hold("b0", "rust::x", LabelPredicate::Drop), Truth::True);
        assert_eq!(k.may_hold("b0", "rust::x", MayPredicate::Alloc), Truth::Unknown);
        assert_eq!(k.may_hold("b0", "rust::x", MayPredicate::Drop), Truth::Unknown);
    }

    #[test]
    fn rejects_overlapping_abstract_components_at_one_program_point() {
        let mut input = base();
        input.nodes[0].post.cells.push(AbstractCell { aliases: vec!["rust::x".into()], value: CellValue::Freed });
        assert!(Kripke::from_annotated_icfg(input).is_err());
    }

    #[test]
    fn schema_v2_rejects_reserved_exact_abstract_certainty() {
        let raw = r#"{"predicate":"drop","allocation":"A","certainty":"exact_abstract"}"#;
        assert!(serde_json::from_str::<AllocationEventLabel>(raw).is_err());
    }


    #[test]
    fn v6s_allocation_disposition_accepts_certified_raw_pointer_drop_noop() {
        let mut input = base();
        input.schema_version = 2;
        input.capabilities = vec!["allocation_disposition_v1".into()];
        input.allocations = vec![AbstractAllocation {
            id: "A".into(),
            display: None,
            site: None,
            context: vec![],
            allocator_contract: None,
        }];
        input.nodes[0].allocation_disposition = vec![AllocationDispositionRecord {
            allocation: "A".into(),
            kind: AllocationDispositionKind::RawPointerDropNoop,
            certainty: AllocationEventCertainty::MayAbstract,
            obligation_effect: AllocationObligationEffect::NoPointeeLifecycleEffect,
            basis: "rustc_mem_drop_raw_pointer_v1".into(),
            source_variable: Some("rust::x".into()),
            target_variable: None,
            callee_def_path: Some("core::mem::drop".into()),
        }];
        Kripke::from_annotated_icfg(input).unwrap();
    }

    #[test]
    fn b1_1_disposition_v2_wire_names_are_exact_and_closed() {
        assert_eq!(
            serde_json::to_string(&AllocationDispositionKind::CStringIntoRaw).unwrap(),
            "\"cstring_into_raw\""
        );
        assert_eq!(
            serde_json::to_string(&AllocationDispositionKind::CStringFromRaw).unwrap(),
            "\"cstring_from_raw\""
        );
        assert_eq!(
            serde_json::from_str::<AllocationDispositionKind>("\"cstring_into_raw\"").unwrap(),
            AllocationDispositionKind::CStringIntoRaw
        );
        assert_eq!(
            serde_json::from_str::<AllocationDispositionKind>("\"cstring_from_raw\"").unwrap(),
            AllocationDispositionKind::CStringFromRaw
        );
        assert!(serde_json::from_str::<AllocationDispositionKind>("\"c_string_into_raw\"").is_err());
        assert!(serde_json::from_str::<AllocationDispositionKind>("\"c_string_from_raw\"").is_err());
    }

    #[test]
    fn b1_1_r1_allocation_disposition_accepts_cstring_handoff_and_reclaim() {
        let mut input = base();
        // The disposition validator deliberately requires every source/target
        // variable to be declared in the annotated-ICFG variable universe.
        // Keep the fixture faithful to producer output instead of relying on
        // synthetic undeclared temporaries.
        input.variables.extend([
            ProgramVariable {
                id: "rust::ret".into(),
                language: ProgramLanguage::Rust,
                display: None,
                function: None,
            },
            ProgramVariable {
                id: "rust::owner".into(),
                language: ProgramLanguage::Rust,
                display: None,
                function: None,
            },
        ]);
        input.schema_version = 2;
        input.capabilities = vec!["allocation_disposition_v1".into()];
        input.allocations = vec![AbstractAllocation {
            id: "A".into(),
            display: None,
            site: None,
            context: vec![],
            allocator_contract: None,
        }];
        input.nodes[0].allocation_disposition = vec![
            AllocationDispositionRecord {
                allocation: "A".into(),
                kind: AllocationDispositionKind::CStringIntoRaw,
                certainty: AllocationEventCertainty::MayAbstract,
                obligation_effect: AllocationObligationEffect::PreserveManualObligation,
                basis: "rustc_cstring_into_raw_v1".into(),
                source_variable: Some("rust::x".into()),
                target_variable: Some("rust::ret".into()),
                callee_def_path: Some("alloc::ffi::c_str::CString::into_raw".into()),
            },
            AllocationDispositionRecord {
                allocation: "A".into(),
                kind: AllocationDispositionKind::CStringFromRaw,
                certainty: AllocationEventCertainty::MayAbstract,
                obligation_effect: AllocationObligationEffect::RestoreRaiiObligation,
                basis: "rustc_cstring_from_raw_v1".into(),
                source_variable: Some("rust::ret".into()),
                target_variable: Some("rust::owner".into()),
                callee_def_path: Some("alloc::ffi::c_str::CString::from_raw".into()),
            },
        ];
        let err = Kripke::from_annotated_icfg(input.clone()).unwrap_err();
        assert!(
            err.contains("requires artifact capability allocation_disposition_v2"),
            "unexpected error: {err}"
        );
        input.capabilities.push("allocation_disposition_v2".into());
        Kripke::from_annotated_icfg(input).unwrap();
    }

    #[test]
    fn v6s_allocation_disposition_rejects_wrong_raw_pointer_drop_effect() {
        let mut input = base();
        input.schema_version = 2;
        input.capabilities = vec!["allocation_disposition_v1".into()];
        input.allocations = vec![AbstractAllocation {
            id: "A".into(), display: None, site: None, context: vec![], allocator_contract: None,
        }];
        input.nodes[0].allocation_disposition = vec![AllocationDispositionRecord {
            allocation: "A".into(),
            kind: AllocationDispositionKind::RawPointerDropNoop,
            certainty: AllocationEventCertainty::MayAbstract,
            obligation_effect: AllocationObligationEffect::MayDischarge,
            basis: "rustc_mem_drop_raw_pointer_v1".into(),
            source_variable: Some("rust::x".into()),
            target_variable: None,
            callee_def_path: Some("core::mem::drop".into()),
        }];
        assert!(Kripke::from_annotated_icfg(input).is_err());
    }

    #[test]
    fn entry_projection_is_deterministic_and_reachable_only() {
        let mut input = base();
        input.entry = "rust::main::bb0".into();
        input.nodes = vec![
            AnnotatedNode {
                id: "rust::main::bb0".into(),
                successors: vec!["rust::main::bb1".into()],
                labels: vec![], semantic_labels: vec![], allocation_labels: vec![], allocation_disposition: vec![], identity: None, event_identity: None,
                    allocation_post: None,
                pre: AbstractMemoryAnnotation::default(), post: AbstractMemoryAnnotation::default(),
            },
            AnnotatedNode {
                id: "rust::main::bb1".into(),
                successors: vec![],
                labels: vec![], semantic_labels: vec![], allocation_labels: vec![], allocation_disposition: vec![], identity: None, event_identity: None,
                    allocation_post: None,
                pre: AbstractMemoryAnnotation::default(), post: AbstractMemoryAnnotation::default(),
            },
            AnnotatedNode {
                id: "rust::dead::bb0".into(),
                successors: vec![],
                labels: vec![], semantic_labels: vec![], allocation_labels: vec![], allocation_disposition: vec![], identity: None, event_identity: None,
                    allocation_post: None,
                pre: AbstractMemoryAnnotation::default(), post: AbstractMemoryAnnotation::default(),
            },
        ];
        let k = Kripke::from_annotated_icfg(input).unwrap();
        let projected = k.project_from_entry("main", false).unwrap();
        assert_eq!(projected.entry, "rust::main::bb0");
        assert_eq!(projected.nodes.keys().cloned().collect::<Vec<_>>(), vec![
            "rust::main::bb0".to_string(),
            "rust::main::bb1".to_string(),
        ]);
    }

    #[test]
    fn intra_projection_stops_at_interprocedural_boundary() {
        let mut input = base();
        input.entry = "rust::main::bb0".into();
        input.nodes = vec![
            AnnotatedNode {
                id: "rust::main::bb0".into(),
                successors: vec!["dummyCall::rust::main::bb0".into()],
                labels: vec![], semantic_labels: vec![], allocation_labels: vec![], allocation_disposition: vec![], identity: None, event_identity: None,
                    allocation_post: None,
                pre: AbstractMemoryAnnotation::default(), post: AbstractMemoryAnnotation::default(),
            },
            AnnotatedNode {
                id: "dummyCall::rust::main::bb0".into(),
                successors: vec!["rust::callee::bb0".into()],
                labels: vec![], semantic_labels: vec![], allocation_labels: vec![], allocation_disposition: vec![], identity: None, event_identity: None,
                    allocation_post: None,
                pre: AbstractMemoryAnnotation::default(), post: AbstractMemoryAnnotation::default(),
            },
            AnnotatedNode {
                id: "rust::callee::bb0".into(),
                successors: vec![],
                labels: vec![], semantic_labels: vec![], allocation_labels: vec![], allocation_disposition: vec![], identity: None, event_identity: None,
                    allocation_post: None,
                pre: AbstractMemoryAnnotation::default(), post: AbstractMemoryAnnotation::default(),
            },
        ];
        let k = Kripke::from_annotated_icfg(input).unwrap();
        let projected = k.project_from_entry("main", true).unwrap();
        assert_eq!(projected.nodes.len(), 1);
        assert!(projected.nodes.contains_key("rust::main::bb0"));
        assert!(projected.nodes["rust::main::bb0"].successors.is_empty());
    }

    #[test]
    fn schema_v2_allocation_label_uses_three_valued_abstract_certainty() {
        let mut input = base();
        input.schema_version = 2;
        input.allocations = vec![AbstractAllocation {
            id: "A".into(),
            display: None,
            site: None,
            context: vec![],
            allocator_contract: None,
        }];
        input.nodes[0].allocation_labels = vec![AllocationEventLabel {
            predicate: EventKind::Drop,
            allocation: "A".into(),
            certainty: AllocationEventCertainty::MayAbstract,
            deallocator_contract: None,
        }];
        let k = Kripke::from_annotated_icfg(input).unwrap();
        assert_eq!(k.allocation_label_hold("b0", "A", LabelPredicate::Drop), Truth::Unknown);
        assert_eq!(k.allocation_label_hold("b0", "A", LabelPredicate::Read), Truth::False);
    }


    #[test]
    fn entry_projection_prunes_unreachable_nodes_and_quantifier_domains() {
        let input = AnnotatedIcfg {
            external_negative_evidence: vec![],
            external_return_relations: vec![],
            external_return_call_bindings: vec![],
            schema_version: 2,
            capabilities: vec![],
            llvm_memory_effects: None,
            svf_solved_points_to: None,
            ffi_argument_identity: vec![],
            entry: "rust::main::bb0".into(),
            variables: vec![
                ProgramVariable { id: "rust::main::Local(_1)".into(), language: ProgramLanguage::Rust, display: None, function: Some("main".into()) },
                ProgramVariable { id: "rust::dead::Local(_1)".into(), language: ProgramLanguage::Rust, display: None, function: Some("dead".into()) },
            ],
            allocations: vec![
                AbstractAllocation { id: "A".into(), display: None, site: None, context: vec![], allocator_contract: None },
                AbstractAllocation { id: "DEAD".into(), display: None, site: None, context: vec![], allocator_contract: None },
            ],
            external_deallocation_effects: vec![],
            external_formal_memory_effects: vec![],
            nodes: vec![
                AnnotatedNode {
                    id: "rust::main::bb0".into(), successors: vec!["rust::main::bb1".into()],
                    labels: vec![EventLabel { predicate: EventKind::Read, variable: "rust::main::Local(_1)".into() }],
                    semantic_labels: vec![],
                    allocation_labels: vec![AllocationEventLabel { predicate: EventKind::Alloc, allocation: "A".into(), certainty: AllocationEventCertainty::MayAbstract, deallocator_contract: None }],
                    allocation_disposition: vec![],
                    identity: None, event_identity: None, allocation_post: None, pre: Default::default(), post: Default::default(),
                },
                AnnotatedNode {
                    id: "rust::main::bb1".into(), successors: vec![], labels: vec![], semantic_labels: vec![], allocation_labels: vec![],
                    allocation_disposition: vec![],
                    identity: None, event_identity: None, allocation_post: None, pre: Default::default(), post: Default::default(),
                },
                AnnotatedNode {
                    id: "rust::dead::bb0".into(), successors: vec![],
                    labels: vec![EventLabel { predicate: EventKind::Read, variable: "rust::dead::Local(_1)".into() }],
                    semantic_labels: vec![],
                    allocation_labels: vec![AllocationEventLabel { predicate: EventKind::Alloc, allocation: "DEAD".into(), certainty: AllocationEventCertainty::MayAbstract, deallocator_contract: None }],
                    allocation_disposition: vec![],
                    identity: None, event_identity: None, allocation_post: None, pre: Default::default(), post: Default::default(),
                },
            ],
        };
        let k = Kripke::from_annotated_icfg(input).unwrap();
        let projected = k.project_from_entry("main", false).unwrap();
        assert_eq!(projected.entry, "rust::main::bb0");
        assert_eq!(projected.nodes.len(), 2);
        assert!(projected.nodes.contains_key("rust::main::bb1"));
        assert!(!projected.nodes.contains_key("rust::dead::bb0"));
        assert!(projected.variables.contains_key("rust::main::Local(_1)"));
        assert!(!projected.variables.contains_key("rust::dead::Local(_1)"));
        assert!(projected.allocations.contains_key("A"));
        assert!(!projected.allocations.contains_key("DEAD"));
    }

    #[test]
    fn intra_projection_preserves_same_function_unwind_terminal() {
        let input = AnnotatedIcfg {
            external_negative_evidence: vec![],
            external_return_relations: vec![],
            external_return_call_bindings: vec![],
            schema_version: 1,
            capabilities: vec![],
            llvm_memory_effects: None,
            svf_solved_points_to: None,
            ffi_argument_identity: vec![],
            entry: "rust::main::bb0".into(),
            variables: vec![ProgramVariable { id: "rust::x".into(), language: ProgramLanguage::Rust, display: None, function: Some("main".into()) }],
            allocations: vec![],
            external_deallocation_effects: vec![],
            external_formal_memory_effects: vec![],
            nodes: vec![
                AnnotatedNode { id: "rust::main::bb0".into(), successors: vec!["rust::main::terminate".into()], labels: vec![], semantic_labels: vec![], allocation_labels: vec![], allocation_disposition: vec![], identity: None, event_identity: None, allocation_post: None, pre: Default::default(), post: Default::default() },
                AnnotatedNode { id: "rust::main::terminate".into(), successors: vec![], labels: vec![], semantic_labels: vec![], allocation_labels: vec![], allocation_disposition: vec![], identity: None, event_identity: None, allocation_post: None, pre: Default::default(), post: Default::default() },
            ],
        };
        let k = Kripke::from_annotated_icfg(input).unwrap();
        let projected = k.project_from_entry("main", true).unwrap();
        assert!(projected.nodes.contains_key("rust::main::bb0"));
        assert!(projected.nodes.contains_key("rust::main::terminate"));
        assert_eq!(projected.nodes["rust::main::bb0"].successors, vec!["rust::main::terminate".to_string()]);
        assert!(projected.nodes["rust::main::terminate"].successors.is_empty());
    }

    #[test]
    fn intra_projection_is_same_function_induced_subgraph_and_stops_at_call_boundary() {
        let input = AnnotatedIcfg {
            external_negative_evidence: vec![],
            external_return_relations: vec![],
            external_return_call_bindings: vec![],
            schema_version: 1,
            capabilities: vec![],
            llvm_memory_effects: None,
            svf_solved_points_to: None,
            ffi_argument_identity: vec![],
            entry: "rust::main::bb0".into(),
            variables: vec![ProgramVariable { id: "v".into(), language: ProgramLanguage::Rust, display: None, function: None }],
            allocations: vec![],
            external_deallocation_effects: vec![],
            external_formal_memory_effects: vec![],
            nodes: vec![
                AnnotatedNode { id: "rust::main::bb0".into(), successors: vec!["dummyCall::x".into()], labels: vec![], semantic_labels: vec![], allocation_labels: vec![], allocation_disposition: vec![], identity: None, event_identity: None, allocation_post: None, pre: Default::default(), post: Default::default() },
                AnnotatedNode { id: "dummyCall::x".into(), successors: vec!["rust::callee::bb0".into()], labels: vec![], semantic_labels: vec![], allocation_labels: vec![], allocation_disposition: vec![], identity: None, event_identity: None, allocation_post: None, pre: Default::default(), post: Default::default() },
                AnnotatedNode { id: "rust::callee::bb0".into(), successors: vec!["rust::callee::bb1".into()], labels: vec![], semantic_labels: vec![], allocation_labels: vec![], allocation_disposition: vec![], identity: None, event_identity: None, allocation_post: None, pre: Default::default(), post: Default::default() },
                AnnotatedNode { id: "rust::callee::bb1".into(), successors: vec![], labels: vec![], semantic_labels: vec![], allocation_labels: vec![], allocation_disposition: vec![], identity: None, event_identity: None, allocation_post: None, pre: Default::default(), post: Default::default() },
            ],
        };
        let k = Kripke::from_annotated_icfg(input).unwrap();
        let caller = k.project_from_entry("main", true).unwrap();
        assert_eq!(caller.nodes.keys().cloned().collect::<Vec<_>>(), vec!["rust::main::bb0".to_string()]);
        assert!(caller.nodes["rust::main::bb0"].successors.is_empty());

        let callee = k.project_from_entry("callee", true).unwrap();
        assert_eq!(callee.nodes.len(), 2);
        assert!(callee.nodes.contains_key("rust::callee::bb1"));
    }

    #[test]
    fn allocation_contract_capability_mismatch_label_is_unknown_and_distinct_from_drop() {
        let mut input = base();
        input.schema_version = 2;
        input.capabilities = vec!["allocation_contracts_v1".into()];
        input.allocations = vec![AbstractAllocation {
            id: "A".into(), display: None, site: None, context: vec![],
            allocator_contract: Some(AllocationContract { family: "rust_global".into(), operation: "box_allocation".into(), language: "rust".into(), basis: None, owner_def_path: None, allocator_def_path: None, callee_def_path: None }),
        }];
        input.nodes[0].allocation_labels = vec![AllocationEventLabel {
            predicate: EventKind::Drop, allocation: "A".into(),
            certainty: AllocationEventCertainty::MayAbstract,
            deallocator_contract: Some(AllocationContract { family: "c_malloc".into(), operation: "free".into(), language: "c".into(), basis: None, owner_def_path: None, allocator_def_path: None, callee_def_path: None }),
        }];
        let k = Kripke::from_annotated_icfg(input).unwrap();
        assert_eq!(k.allocation_label_hold("b0", "A", LabelPredicate::AllocatorMismatch), Truth::Unknown);
        assert_eq!(k.allocation_label_hold("b0", "A", LabelPredicate::Drop), Truth::Unknown);
    }


    fn v2_contract_test_input(deallocator: AllocationContract) -> AnnotatedIcfg {
        let mut input = base();
        input.schema_version = 2;
        input.capabilities = vec![
            "allocation_contracts_v1".into(),
            "allocation_contracts_v2".into(),
        ];
        input.allocations = vec![AbstractAllocation {
            id: "A".into(),
            display: None,
            site: None,
            context: vec![],
            allocator_contract: Some(AllocationContract {
                family: "rust_global".into(),
                operation: "box_allocation".into(),
                language: "rust".into(),
                basis: None,
                owner_def_path: None,
                allocator_def_path: None,
                callee_def_path: None,
            }),
        }];
        input.nodes[0].allocation_labels = vec![AllocationEventLabel {
            predicate: EventKind::Drop,
            allocation: "A".into(),
            certainty: AllocationEventCertainty::MayAbstract,
            deallocator_contract: Some(deallocator),
        }];
        input
    }

    fn v3_contract_test_input(deallocator: AllocationContract) -> AnnotatedIcfg {
        let mut input = v2_contract_test_input(deallocator);
        input.capabilities.push("allocation_contracts_v3".into());
        input
    }

    #[test]
    fn allocation_contracts_v2_requires_v1_artifact_capability() {
        let mut input = base();
        input.schema_version = 2;
        input.capabilities = vec!["allocation_contracts_v2".into()];
        let err = Kripke::from_annotated_icfg(input).unwrap_err();
        assert!(err.contains("requires both artifact capabilities"), "unexpected error: {err}");
    }

    #[test]
    fn bcontract_drop1_v3_requires_v1_and_v2_capabilities() {
        let mut input = base();
        input.schema_version = 2;
        input.capabilities = vec!["allocation_contracts_v3".into()];
        let err = Kripke::from_annotated_icfg(input).unwrap_err();
        assert!(err.contains("requires allocation_contracts_v1 + allocation_contracts_v2 + allocation_contracts_v3"), "unexpected error: {err}");
    }

    #[test]
    fn bcontract_drop1_v3_accepts_mem_drop_owned_box_provenance() {
        let contract = AllocationContract {
            family: "rust_global".into(),
            operation: "drop".into(),
            language: "rust".into(),
            basis: Some("rust_mem_drop_owned_box_global_v1".into()),
            owner_def_path: Some("opaque::box_owner".into()),
            allocator_def_path: Some("opaque::global_allocator".into()),
            callee_def_path: Some("opaque::core_mem_drop".into()),
        };
        Kripke::from_annotated_icfg(v3_contract_test_input(contract)).unwrap();
    }

    #[test]
    fn bcontract_drop1_basis_is_rejected_without_v3_capability() {
        let contract = AllocationContract {
            family: "rust_global".into(),
            operation: "drop".into(),
            language: "rust".into(),
            basis: Some("rust_mem_drop_owned_box_global_v1".into()),
            owner_def_path: Some("opaque::box_owner".into()),
            allocator_def_path: Some("opaque::global_allocator".into()),
            callee_def_path: Some("opaque::core_mem_drop".into()),
        };
        let err = Kripke::from_annotated_icfg(v2_contract_test_input(contract)).unwrap_err();
        assert!(err.contains("requires artifact capability allocation_contracts_v3"), "unexpected error: {err}");
    }

    #[test]
    fn bcontract_drop1_v3_requires_all_three_provenance_fields() {
        let mut contract = AllocationContract {
            family: "rust_global".into(),
            operation: "drop".into(),
            language: "rust".into(),
            basis: Some("rust_mem_drop_owned_box_global_v1".into()),
            owner_def_path: Some("opaque::box_owner".into()),
            allocator_def_path: Some("opaque::global_allocator".into()),
            callee_def_path: Some("opaque::core_mem_drop".into()),
        };
        contract.allocator_def_path = None;
        let err = Kripke::from_annotated_icfg(v3_contract_test_input(contract)).unwrap_err();
        assert!(err.contains("requires producer audit fields"), "unexpected error: {err}");
    }

    #[test]
    fn allocation_contracts_v2_typed_drop_accepts_provenance_without_interpreting_paths() {
        let contract = AllocationContract {
            family: "rust_global".into(),
            operation: "drop".into(),
            language: "rust".into(),
            basis: Some("rust_box_global_drop".into()),
            // Deliberately opaque diagnostic strings. Acceptance proves that
            // the checker validates the proof basis tuple and does not infer
            // family by parsing these strings.
            owner_def_path: Some("opaque::owner::diagnostic".into()),
            allocator_def_path: Some("opaque::allocator::diagnostic".into()),
            callee_def_path: None,
        };
        Kripke::from_annotated_icfg(v2_contract_test_input(contract)).unwrap();
    }

    #[test]
    fn allocation_contracts_v2_typed_cstring_drop_accepts_producer_provenance() {
        let contract = AllocationContract {
            family: "rust_global".into(),
            operation: "drop".into(),
            language: "rust".into(),
            basis: Some("rust_cstring_global_drop".into()),
            owner_def_path: Some("alloc::ffi::c_str::CString".into()),
            allocator_def_path: Some("alloc::alloc::Global".into()),
            callee_def_path: None,
        };
        Kripke::from_annotated_icfg(v2_contract_test_input(contract)).unwrap();
    }

    #[test]
    fn ht2_r2_string_v4_requires_capability_and_accepts_producer_provenance() {
        let contract = AllocationContract {
            family: "rust_global".into(),
            operation: "drop".into(),
            language: "rust".into(),
            basis: Some("rust_string_global_drop".into()),
            owner_def_path: Some("alloc::string::String".into()),
            allocator_def_path: Some("alloc::alloc::Global".into()),
            callee_def_path: None,
        };

        let err = Kripke::from_annotated_icfg(v2_contract_test_input(contract.clone())).unwrap_err();
        assert!(err.contains("requires artifact capability allocation_contracts_v4"), "unexpected error: {err}");

        let mut input = v2_contract_test_input(contract);
        input.capabilities.push("allocation_contracts_v4".into());
        Kripke::from_annotated_icfg(input).unwrap();
    }

    #[test]
    fn allocation_contracts_v4_requires_v1_and_v2() {
        let mut input = v2_contract_test_input(AllocationContract {
            family: "rust_global".into(),
            operation: "drop".into(),
            language: "rust".into(),
            basis: Some("rust_string_global_drop".into()),
            owner_def_path: Some("alloc::string::String".into()),
            allocator_def_path: Some("alloc::alloc::Global".into()),
            callee_def_path: None,
        });
        input.capabilities = vec!["allocation_contracts_v1".into(), "allocation_contracts_v4".into()];
        let err = Kripke::from_annotated_icfg(input).unwrap_err();
        assert!(err.contains("allocation_contracts_v4 refines allocation_contracts_v2"), "unexpected error: {err}");
    }

    #[test]
    fn allocation_contracts_v2_rejects_basis_family_mismatch() {
        let contract = AllocationContract {
            family: "c_malloc".into(),
            operation: "drop".into(),
            language: "rust".into(),
            basis: Some("rust_vec_global_drop".into()),
            owner_def_path: Some("opaque::owner".into()),
            allocator_def_path: Some("opaque::allocator".into()),
            callee_def_path: None,
        };
        let err = Kripke::from_annotated_icfg(v2_contract_test_input(contract)).unwrap_err();
        assert!(err.contains("requires family=rust_global"), "unexpected error: {err}");
    }

    #[test]
    fn allocation_contracts_v2_global_dealloc_requires_producer_callee_provenance() {
        let mut contract = AllocationContract {
            family: "rust_global".into(),
            operation: "dealloc".into(),
            language: "rust".into(),
            basis: Some("rust_global_dealloc_api".into()),
            owner_def_path: None,
            allocator_def_path: None,
            callee_def_path: Some("alloc::alloc::dealloc".into()),
        };
        Kripke::from_annotated_icfg(v2_contract_test_input(contract.clone())).unwrap();
        contract.callee_def_path = None;
        let err = Kripke::from_annotated_icfg(v2_contract_test_input(contract)).unwrap_err();
        assert!(err.contains("requires producer audit field callee_def_path"), "unexpected error: {err}");
    }

    #[test]
    fn allocation_contracts_v2_rejects_missing_basis() {
        let contract = AllocationContract {
            family: "unknown".into(),
            operation: "drop".into(),
            language: "rust".into(),
            basis: None,
            owner_def_path: None,
            allocator_def_path: None,
            callee_def_path: None,
        };
        let err = Kripke::from_annotated_icfg(v2_contract_test_input(contract)).unwrap_err();
        assert!(err.contains("requires proof field 'basis'"), "unexpected error: {err}");
    }

    #[test]
    fn allocation_contracts_v2_accepts_fail_closed_unresolved_drop() {
        let contract = AllocationContract {
            family: "unknown".into(),
            operation: "drop".into(),
            language: "rust".into(),
            basis: Some("unresolved".into()),
            owner_def_path: None,
            allocator_def_path: None,
            callee_def_path: None,
        };
        Kripke::from_annotated_icfg(v2_contract_test_input(contract)).unwrap();
    }

    #[test]
    fn panic_unwind_capability_requires_mir_v2() {
        let mut input = base();
        input.schema_version = 2;
        input.capabilities = vec!["panic_unwind_lifecycle_v1".into()];
        let err = Kripke::from_annotated_icfg(input).unwrap_err();
        assert!(err.contains("panic_unwind_lifecycle_v1"), "unexpected error: {err}");
    }

    #[test]
    fn panic_lifecycle_repeat_drop_may_is_unknown() {
        let mut input = base();
        input.schema_version = 2;
        input.capabilities = vec![
            "mir_semantic_labels_v1".into(),
            "mir_semantics_v2".into(),
            "panic_unwind_lifecycle_v1".into(),
            "panic_lifecycle_state_v1".into(),
        ];
        input.allocations = vec![AbstractAllocation {
            id: "A".into(), display: None, site: None, context: vec![], allocator_contract: None,
        }];
        let mut overlay = PanicLifecycleOverlay::new();
        overlay.insert(
            "b0".to_string(),
            vec![PanicLifecycleRecord {
                allocation: "A".into(),
                certainty: AllocationEventCertainty::MayAbstract,
                may_own: true,
                may_partial_drop: true,
                may_stale_owner: true,
                may_committed: false,
                may_complete: false,
            }],
        );
        let k = Kripke::from_annotated_icfg_with_panic_lifecycle(input, overlay).unwrap();
        assert_eq!(k.allocation_may_hold("b0", "A", MayPredicate::RepeatDrop), Truth::Unknown);
    }

    #[test]
    fn panic_lifecycle_repeat_drop_absence_is_false_when_coverage_is_complete() {
        let mut input = base();
        input.schema_version = 2;
        input.capabilities = vec![
            "mir_semantic_labels_v1".into(),
            "mir_semantics_v2".into(),
            "panic_unwind_lifecycle_v1".into(),
            "panic_lifecycle_state_v1".into(),
            "panic_lifecycle_state_v2".into(),
        ];
        input.allocations = vec![AbstractAllocation {
            id: "A".into(), display: None, site: None, context: vec![], allocator_contract: None,
        }];
        let mut overlay = PanicLifecycleOverlay::new();
        overlay.insert("b0".to_string(), Vec::new());
        overlay.set_coverage("b0", PanicLifecycleCoverage::Complete);
        let k = Kripke::from_annotated_icfg_with_panic_lifecycle(input, overlay).unwrap();
        assert_eq!(k.allocation_may_hold("b0", "A", MayPredicate::RepeatDrop), Truth::False);
    }

    #[test]
    fn panic_lifecycle_repeat_drop_unresolved_coverage_is_unknown() {
        let mut input = base();
        input.schema_version = 2;
        input.capabilities = vec![
            "mir_semantic_labels_v1".into(),
            "mir_semantics_v2".into(),
            "panic_unwind_lifecycle_v1".into(),
            "panic_lifecycle_state_v1".into(),
            "panic_lifecycle_state_v2".into(),
        ];
        input.allocations = vec![AbstractAllocation {
            id: "A".into(), display: None, site: None, context: vec![], allocator_contract: None,
        }];
        let mut overlay = PanicLifecycleOverlay::new();
        overlay.insert("b0".to_string(), Vec::new());
        overlay.set_coverage("b0", PanicLifecycleCoverage::Unresolved);
        let k = Kripke::from_annotated_icfg_with_panic_lifecycle(input, overlay).unwrap();
        assert_eq!(k.allocation_may_hold("b0", "A", MayPredicate::RepeatDrop), Truth::Unknown);
    }

    #[test]
    fn entry_projection_preserves_reachable_panic_lifecycle_sidecar() {
        let mut input = base();
        input.schema_version = 2;
        input.entry = "rust::main::bb0".into();
        input.capabilities = vec![
            "mir_semantic_labels_v1".into(),
            "mir_semantics_v2".into(),
            "panic_unwind_lifecycle_v1".into(),
            "panic_lifecycle_state_v1".into(),
        ];
        input.allocations = vec![AbstractAllocation {
            id: "A".into(), display: None, site: None, context: vec![], allocator_contract: None,
        }];
        let empty_node = |id: &str, successors: Vec<String>| AnnotatedNode {
            id: id.into(), successors, labels: vec![], semantic_labels: vec![],
            allocation_labels: vec![], allocation_disposition: vec![], identity: None,
            event_identity: None, allocation_post: None,
            pre: AbstractMemoryAnnotation::default(), post: AbstractMemoryAnnotation::default(),
        };
        input.nodes = vec![
            empty_node("rust::main::bb0", vec!["rust::main::bb1".into()]),
            empty_node("rust::main::bb1", vec![]),
            empty_node("rust::dead::bb0", vec![]),
        ];
        let record = PanicLifecycleRecord {
            allocation: "A".into(),
            certainty: AllocationEventCertainty::MayAbstract,
            may_own: true, may_partial_drop: true, may_stale_owner: true,
            may_committed: false, may_complete: false,
        };
        let mut overlay = PanicLifecycleOverlay::new();
        overlay.insert("rust::main::bb0".to_string(), vec![record.clone()]);
        overlay.insert("rust::main::bb1".to_string(), vec![record]);
        overlay.insert("rust::dead::bb0".to_string(), Vec::new());
        let k = Kripke::from_annotated_icfg_with_panic_lifecycle(input, overlay).unwrap();
        let projected = k.project_from_entry("main", false).unwrap();
        assert!(projected.panic_lifecycle.contains_key("rust::main::bb0"));
        assert!(projected.panic_lifecycle.contains_key("rust::main::bb1"));
        assert!(!projected.panic_lifecycle.contains_key("rust::dead::bb0"));
        assert_eq!(
            projected.allocation_may_hold("rust::main::bb1", "A", MayPredicate::RepeatDrop),
            Truth::Unknown
        );
    }

    #[test]
    fn bcontract_nd1_accepts_closed_leaf_negative_certificate() {
        let mut input = base();
        input.schema_version = 2;
        input.capabilities = vec!["external_deallocation_effects_v1".into()];
        input.nodes[0].id = "dummyCall::x".into();
        input.entry = "dummyCall::x".into();
        input.external_deallocation_effects = vec![ExternalDeallocationEffectRecord {
            node: "dummyCall::x".into(),
            callee: "touch_second".into(),
            status: ExternalDeallocationEffectStatus::CertifiedAbsent,
            basis: "svf_leaf_no_call_deallocation_v1".into(),
            corroborating_bases: vec![],
        }];
        let k = Kripke::from_annotated_icfg(input).unwrap();
        assert_eq!(
            k.external_deallocation_effect_at("dummyCall::x").unwrap().status,
            ExternalDeallocationEffectStatus::CertifiedAbsent
        );
    }

    #[test]
    fn r2_accepts_closed_ffi_argument_identity_certificate() {
        let mut input = base();
        input.schema_version = 2;
        input.capabilities = vec!["ffi_argument_identity_v1".into()];
        input.entry = "dummyCall::x".into();
        input.nodes[0].id = "dummyCall::x".into();
        input.allocations = vec![AbstractAllocation {
            id: "A".into(), display: None, site: None, context: vec![], allocator_contract: None,
        }];
        input.ffi_argument_identity = vec![FfiArgumentIdentityRecord {
            node: "dummyCall::x".into(),
            callee: "c_free_i32".into(),
            callsite: "rust::main::bb3".into(),
            arg_index: 0,
            actual_variable: "rust::x".into(),
            formal_variable: "c::p".into(),
            allocations: vec!["A".into()],
            certainty: "may_abstract".into(),
            basis: "crema_bmulti_actual_formal_identity_v1".into(),
            formal_mapping_basis: "svf_formal_arg_index_v1".into(),
            svf_may_points_to: vec![],
            svf_points_to_basis: Some("svf_andersen_wave_diff_may_v1".into()),
        }];
        let k = Kripke::from_annotated_icfg(input).unwrap();
        let rows = k.ffi_argument_identity_at("dummyCall::x").collect::<Vec<_>>();
        assert_eq!(rows.len(), 1);
        assert_eq!(rows[0].arg_index, 0);
        assert_eq!(rows[0].allocations, vec!["A"]);
    }

    #[test]
    fn r2_rejects_ffi_identity_capability_payload_mismatch() {
        let mut input = base();
        input.schema_version = 2;
        input.capabilities = vec!["ffi_argument_identity_v1".into()];
        let err = Kripke::from_annotated_icfg(input).unwrap_err();
        assert!(err.contains("ffi_argument_identity_v1 capability and evidence records"));
    }

    #[test]
    fn r2_rejects_nonempty_svf_may_set_without_andersen_basis() {
        let mut input = base();
        input.schema_version = 2;
        input.capabilities = vec!["ffi_argument_identity_v1".into()];
        input.entry = "dummyCall::x".into();
        input.nodes[0].id = "dummyCall::x".into();
        input.allocations = vec![AbstractAllocation {
            id: "A".into(), display: None, site: None, context: vec![], allocator_contract: None,
        }];
        input.ffi_argument_identity = vec![FfiArgumentIdentityRecord {
            node: "dummyCall::x".into(), callee: "f".into(), callsite: "rust::main::bb0".into(),
            arg_index: 0, actual_variable: "rust::x".into(), formal_variable: "c::p".into(),
            allocations: vec!["A".into()], certainty: "may_abstract".into(),
            basis: "crema_bmulti_actual_formal_identity_v1".into(),
            formal_mapping_basis: "svf_formal_arg_index_v1".into(),
            svf_may_points_to: vec![6], svf_points_to_basis: None,
        }];
        let err = Kripke::from_annotated_icfg(input).unwrap_err();
        assert!(err.contains("nonempty SVF MAY set lacks Andersen basis"));
    }

    #[test]
    fn bcontract_nd1_rejects_invalid_negative_certificate_basis() {
        let mut input = base();
        input.schema_version = 2;
        input.capabilities = vec!["external_deallocation_effects_v1".into()];
        input.nodes[0].id = "dummyCall::x".into();
        input.entry = "dummyCall::x".into();
        input.external_deallocation_effects = vec![ExternalDeallocationEffectRecord {
            node: "dummyCall::x".into(),
            callee: "touch_second".into(),
            status: ExternalDeallocationEffectStatus::CertifiedAbsent,
            basis: "unresolved".into(),
            corroborating_bases: vec![],
        }];
        let err = Kripke::from_annotated_icfg(input).unwrap_err();
        assert!(err.contains("invalid external deallocation-effect tuple"));
    }

    #[test]
    fn efx1_external_effect_basis_requires_llvm_capability() {
        let mut input = base();
        input.schema_version = 2;
        input.capabilities = vec!["external_deallocation_effects_v1".into()];
        input.nodes[0].id = "dummyCall::x".into();
        input.entry = "dummyCall::x".into();
        input.external_deallocation_effects = vec![ExternalDeallocationEffectRecord {
            node: "dummyCall::x".into(),
            callee: "free".into(),
            status: ExternalDeallocationEffectStatus::ObservedMayDeallocate,
            basis: "llvm16_tli_allockind_deallocation_v1".into(),
            corroborating_bases: vec![],
        }];
        let err = Kripke::from_annotated_icfg(input).unwrap_err();
        assert!(err.contains("requires artifact capability llvm_memory_effects_v1"));
    }

    #[test]
    fn efx1_capability_requires_embedded_payload() {
        let mut input = base();
        input.schema_version = 2;
        input.capabilities = vec!["llvm_memory_effects_v1".into()];
        let err = Kripke::from_annotated_icfg(input).unwrap_err();
        assert!(err.contains("capability and embedded evidence must appear together"));
    }

    #[test]
    fn efx1_embedded_payload_requires_capability() {
        let mut input = base();
        input.schema_version = 2;
        input.llvm_memory_effects = Some(valid_efx1_evidence());
        let err = Kripke::from_annotated_icfg(input).unwrap_err();
        assert!(err.contains("capability and embedded evidence must appear together"));
    }

    #[test]
    fn bpta_capability_and_payload_are_atomic() {
        let mut missing = base();
        missing.schema_version = 2;
        missing.capabilities = vec!["svf_solved_points_to_v1".into()];
        assert!(Kripke::from_annotated_icfg(missing).unwrap_err().contains("capability and embedded evidence must appear together"));

        let mut naked = base();
        naked.schema_version = 2;
        naked.svf_solved_points_to = Some(valid_pts_evidence());
        assert!(Kripke::from_annotated_icfg(naked).unwrap_err().contains("capability and embedded evidence must appear together"));
    }

    #[test]
    fn efx1_external_effect_basis_is_accepted_with_llvm_capability() {
        let mut input = base();
        input.schema_version = 2;
        input.capabilities = vec![
            "external_deallocation_effects_v1".into(),
            "llvm_memory_effects_v1".into(),
        ];
        input.llvm_memory_effects = Some(valid_efx1_evidence());
        input.nodes[0].id = "dummyCall::x".into();
        input.entry = "dummyCall::x".into();
        input.external_deallocation_effects = vec![ExternalDeallocationEffectRecord {
            node: "dummyCall::x".into(),
            callee: "free".into(),
            status: ExternalDeallocationEffectStatus::ObservedMayDeallocate,
            basis: "llvm16_tli_allockind_deallocation_v1".into(),
            corroborating_bases: vec![],
        }];
        let k = Kripke::from_annotated_icfg(input).unwrap();
        assert_eq!(
            k.external_deallocation_effect_at("dummyCall::x").unwrap().status,
            ExternalDeallocationEffectStatus::ObservedMayDeallocate
        );
    }


    #[test]
    fn r2_external_effect_accepts_sorted_llvm_corroboration() {
        let mut input = base();
        input.schema_version = 2;
        input.capabilities = vec![
            "external_deallocation_effects_v1".into(),
            "llvm_memory_effects_v1".into(),
        ];
        input.llvm_memory_effects = Some(valid_efx1_evidence());
        input.nodes[0].id = "dummyCall::x".into();
        input.entry = "dummyCall::x".into();
        input.external_deallocation_effects = vec![ExternalDeallocationEffectRecord {
            node: "dummyCall::x".into(),
            callee: "wrapper".into(),
            status: ExternalDeallocationEffectStatus::ObservedMayDeallocate,
            basis: "structural_c_free_v1".into(),
            corroborating_bases: vec![
                "llvm16_tli_direct_callee_allockind_deallocation_v1".into(),
            ],
        }];
        let k = Kripke::from_annotated_icfg(input).unwrap();
        assert_eq!(
            k.external_deallocation_effect_at("dummyCall::x")
                .unwrap()
                .corroborating_bases,
            vec!["llvm16_tli_direct_callee_allockind_deallocation_v1"]
        );
    }

    #[test]
    fn r2_external_effect_rejects_corroboration_without_llvm_capability() {
        let mut input = base();
        input.schema_version = 2;
        input.capabilities = vec!["external_deallocation_effects_v1".into()];
        input.nodes[0].id = "dummyCall::x".into();
        input.entry = "dummyCall::x".into();
        input.external_deallocation_effects = vec![ExternalDeallocationEffectRecord {
            node: "dummyCall::x".into(),
            callee: "wrapper".into(),
            status: ExternalDeallocationEffectStatus::ObservedMayDeallocate,
            basis: "structural_c_free_v1".into(),
            corroborating_bases: vec![
                "llvm16_tli_direct_callee_allockind_deallocation_v1".into(),
            ],
        }];
        let err = Kripke::from_annotated_icfg(input).unwrap_err();
        assert!(err.contains("corroborating basis"));
        assert!(err.contains("requires artifact capability llvm_memory_effects_v1"));
    }

    fn typed_edge_test_input() -> AnnotatedIcfg {
        let mut input = base();
        input.schema_version = 2;
        input.capabilities.push("typed_edge_flow_v1".into());
        input.nodes[0].successors = vec!["b1".into()];
        let mut b1 = input.nodes[0].clone();
        b1.id = "b1".into();
        b1.successors.clear();
        b1.labels.clear();
        input.nodes.push(b1);
        input
    }

    #[test]
    fn typed_edge_flow_accepts_exact_legacy_projection_without_changing_traversal() {
        let input = typed_edge_test_input();
        let edges = vec![TypedEdgeRecord {
            source: "b0".into(),
            destination: "b1".into(),
            flow: TypedEdgeFlow::Unwind,
            label: Some("Call unwind".into()),
            source_label: Some("call".into()),
            destination_label: Some("cleanup".into()),
        }];
        let k = Kripke::from_annotated_icfg_with_overlays(
            input,
            PanicLifecycleOverlay::new(),
            Some(edges.clone()),
        )
        .unwrap();
        assert_eq!(k.typed_edges, edges);
        assert_eq!(k.nodes["b0"].successors, vec!["b1".to_string()]);
    }

    #[test]
    fn typed_edge_flow_rejects_projection_mismatch() {
        let input = typed_edge_test_input();
        let err = Kripke::from_annotated_icfg_with_overlays(
            input,
            PanicLifecycleOverlay::new(),
            Some(vec![]),
        )
        .unwrap_err();
        assert!(err.contains("projection mismatch"), "unexpected error: {err}");
    }

    #[test]
    fn typed_edge_flow_validates_matched_dep1_cleanup_without_rewriting_successors() {
        let input = typed_edge_test_input();
        let edges = vec![TypedEdgeRecord {
            source: "b0".into(), destination: "b1".into(),
            flow: TypedEdgeFlow::Unwind,
            label: Some("DEP1 unwind exit -> matched caller cleanup".into()),
            source_label: None, destination_label: None,
        }];
        let k = Kripke::from_annotated_icfg_with_overlays(
            input, PanicLifecycleOverlay::new(), Some(edges.clone())).unwrap();
        assert_eq!(k.typed_edges, edges);
        assert_eq!(k.nodes["b0"].successors, vec!["b1".to_string()]);
        assert_eq!(expected_typed_edge_flow(Some("not-unwind-diagnostic")), TypedEdgeFlow::Normal);
    }

    #[test]
    fn typed_edge_flow_rejects_flow_label_disagreement() {
        let input = typed_edge_test_input();
        let err = Kripke::from_annotated_icfg_with_overlays(
            input,
            PanicLifecycleOverlay::new(),
            Some(vec![TypedEdgeRecord {
                source: "b0".into(),
                destination: "b1".into(),
                flow: TypedEdgeFlow::Normal,
                label: Some("Call unwind".into()),
                source_label: None,
                destination_label: None,
            }]),
        )
        .unwrap_err();
        assert!(err.contains("flow/label mismatch"), "unexpected error: {err}");
    }

    #[test]
    fn typed_edge_flow_requires_payload_when_capability_is_declared() {
        let input = typed_edge_test_input();
        let err = Kripke::from_annotated_icfg(input).unwrap_err();
        assert!(err.contains("capability and typed_edges payload"), "unexpected error: {err}");
    }

}

#[cfg(test)]
mod r4_opaque_memory_effect_tests {
    use super::*;

    fn node(id: &str, successors: Vec<&str>) -> AnnotatedNode {
        let bottom = AbstractMemoryAnnotation { cells: vec![AbstractCell {
            aliases: vec!["rust::x".into()], value: CellValue::Bottom,
        }] };
        AnnotatedNode {
            id: id.into(), successors: successors.into_iter().map(str::to_owned).collect(),
            labels: vec![], semantic_labels: vec![], allocation_labels: vec![],
            allocation_disposition: vec![], identity: None, event_identity: None,
            allocation_post: None, pre: bottom.clone(), post: bottom,
        }
    }

    fn kripke() -> Kripke {
        Kripke {
            schema_version: 2, entry: "b0".into(),
            capabilities: BTreeSet::from(["opaque_memory_effect_v1".into()]),
            variables: BTreeMap::from([("rust::x".into(), ProgramVariable {
                id:"rust::x".into(), language:ProgramLanguage::Rust, display:None, function:None,
            })]),
            allocations:BTreeMap::new(),
            nodes:BTreeMap::from([("b0".into(),node("b0",vec!["b1"])),("b1".into(),node("b1",vec![]))]),
            source_provenance:BTreeMap::new(), rust_call_return_relations:vec![],rust_call_unwind_relations:vec![],rust_unwind_edge_scopes:vec![],rust_return_to_unwind:BTreeMap::new(),rust_unwind_scope_index:BTreeMap::new(), allocation_existence_guards:vec![],
            reallocation_boundaries:vec![], conditional_reallocations:vec![], typed_edges:vec![],
            external_deallocation_effects:BTreeMap::new(), external_formal_memory_effects:vec![],
            ffi_argument_identity:BTreeMap::new(), llvm_memory_effects:None, svf_solved_points_to:None,
            panic_lifecycle:PanicLifecycleOverlay::new(),
            opaque_memory_effect_nodes:BTreeSet::new(), opaque_memory_state_taint_nodes:BTreeSet::new(),
            projected_store_uncertainty:BTreeMap::new(),
        }
    }

    #[test]
    fn opaque_dynamic_drop_is_event_unknown_and_taints_downstream_state() {
        let k=kripke().with_opaque_memory_effects(Some(vec![OpaqueMemoryEffectRecord {
            node:"b0".into(), effect:"may_read_write_allocate_deallocate".into(),
            basis:"rust_dyn_trait_drop_vtable_summary_v1".into(),
        }])).unwrap();
        let truth=CqplTruthModel::partial_from(&k);
        assert_eq!(truth.label_hold("b0","rust::x",LabelPredicate::Read),Truth::Unknown);
        assert_eq!(truth.may_hold("b1","rust::x",MayPredicate::Alloc),Truth::Unknown);
        assert_eq!(truth.structural_label_hold("b0",StructuralLabelKind::Terminator,"drop"),Truth::False);
    }

    #[test]
    fn opaque_higher_order_callback_is_unknown_and_taints_downstream_state() {
        let k=kripke().with_opaque_memory_effects(Some(vec![OpaqueMemoryEffectRecord {
            node:"b0".into(), effect:"may_read_write_allocate_deallocate".into(),
            basis:"rust_higher_order_callback_opaque_summary_v1".into(),
        }])).unwrap();
        let truth=CqplTruthModel::partial_from(&k);
        assert_eq!(truth.label_hold("b0","rust::x",LabelPredicate::Write),Truth::Unknown);
        assert_eq!(truth.may_hold("b1","rust::x",MayPredicate::Alloc),Truth::Unknown);
    }

    #[test]
    fn dynamic_trait_drop_unwind_is_typed_as_unwind() {
        assert_eq!(
            expected_typed_edge_flow(Some("DYNAMIC_TRAIT_DROP_SUMMARY_UNWIND_V1")),
            TypedEdgeFlow::Unwind
        );
        assert_eq!(
            expected_typed_edge_flow(Some("DYNAMIC_TRAIT_DROP_SUMMARY_V1")),
            TypedEdgeFlow::Normal
        );
        assert_eq!(
            expected_typed_edge_flow(Some("OPAQUE_HIGHER_ORDER_CALLBACK_SUMMARY_UNWIND_V1")),
            TypedEdgeFlow::Unwind
        );
    }

    #[test]
    fn opaque_dynamic_drop_synthetic_allocation_survives_entry_projection() {
        let mut k = kripke();
        let id = "opaque-allocation".to_string();
        k.allocations.insert(id.clone(), AbstractAllocation {
            id: id.clone(),
            display: Some("opaque dyn drop allocation".into()),
            site: Some(serde_json::json!({
                "kind":"synthetic",
                "scope":"b0",
                "label":"opaque_dynamic_trait_drop_allocation_v1"
            })),
            context: vec![],
            allocator_contract: None,
        });
        let k = k.with_opaque_memory_effects(Some(vec![OpaqueMemoryEffectRecord {
            node:"b0".into(), effect:"may_read_write_allocate_deallocate".into(),
            basis:"rust_dyn_trait_drop_vtable_summary_v1".into(),
        }])).unwrap();
        let projected = k.project_from_entry("b0", false).unwrap();
        assert!(projected.allocations.contains_key(&id));
    }

    #[test]
    fn opaque_higher_order_synthetic_allocation_survives_entry_projection() {
        let mut k = kripke();
        let id = "opaque-hoc-allocation".to_string();
        k.allocations.insert(id.clone(), AbstractAllocation {
            id: id.clone(),
            display: Some("opaque higher-order allocation".into()),
            site: Some(serde_json::json!({
                "kind":"synthetic",
                "scope":"b0",
                "label":"opaque_higher_order_callback_allocation_v1"
            })),
            context: vec![],
            allocator_contract: None,
        });
        let k = k.with_opaque_memory_effects(Some(vec![OpaqueMemoryEffectRecord {
            node:"b0".into(), effect:"may_read_write_allocate_deallocate".into(),
            basis:"rust_higher_order_callback_opaque_summary_v1".into(),
        }])).unwrap();
        let projected = k.project_from_entry("b0", false).unwrap();
        assert!(projected.allocations.contains_key(&id));
    }

    #[test]
    fn opaque_overlay_is_atomic_and_closed() {
        let raw=serde_json::json!({"opaque_memory_effects":[{
            "node":"b0","effect":"may_read_write_allocate_deallocate",
            "basis":"rust_dyn_trait_drop_vtable_summary_v1"
        }]});
        assert_eq!(opaque_memory_effect_overlay_from_json(&raw).unwrap().unwrap().len(),1);
        let hoc=serde_json::json!({"opaque_memory_effects":[{
            "node":"b0","effect":"may_read_write_allocate_deallocate",
            "basis":"rust_higher_order_callback_opaque_summary_v1"
        }]});
        assert_eq!(opaque_memory_effect_overlay_from_json(&hoc).unwrap().unwrap().len(),1);
        let mut bad=raw.clone(); bad["opaque_memory_effects"][0]["basis"]=serde_json::json!("guess");
        assert!(opaque_memory_effect_overlay_from_json(&bad).is_err());
        assert!(kripke().with_opaque_memory_effects(Some(vec![OpaqueMemoryEffectRecord {
            node:"missing".into(), effect:"may_read_write_allocate_deallocate".into(),
            basis:"rust_dyn_trait_drop_vtable_summary_v1".into(),
        }])).is_err());
    }
}
#[cfg(test)]
pub(crate) mod rust_call_return_relation_tests {
    use super::*;
    use serde_json::{json, Value};

    pub(crate) fn record(suffix: &str) -> RustCallReturnRelationRecord {
        RustCallReturnRelationRecord {
            caller_function: "caller".into(), call_node: format!("call_{suffix}"),
            dummy_call_node: format!("activation_{suffix}"), callee_function: "callee".into(),
            callee_entry_node: "entry_f".into(), callee_return_nodes: vec!["return_f".into()],
            dummy_ret_node: format!("matched_{suffix}"), continuation_node: format!("continue_{suffix}"),
            basis: "rust_call_metadata_v1".into(), resource_returns: vec![], return_destination: None,
        }
    }

    pub(crate) fn raw_graph(relations: &[RustCallReturnRelationRecord]) -> Value {
        let mut edges = BTreeSet::new();
        let mut ids = BTreeSet::new();
        for r in relations {
            ids.extend([r.call_node.clone(), r.dummy_call_node.clone(), r.callee_entry_node.clone(),
                r.dummy_ret_node.clone(), r.continuation_node.clone()]);
            ids.extend(r.callee_return_nodes.iter().cloned());
            edges.extend([(r.call_node.clone(), r.dummy_call_node.clone()),
                (r.dummy_call_node.clone(), r.callee_entry_node.clone()),
                (r.dummy_ret_node.clone(), r.continuation_node.clone())]);
            for ret in &r.callee_return_nodes {
                edges.insert((r.callee_entry_node.clone(), ret.clone()));
                edges.insert((ret.clone(), r.dummy_ret_node.clone()));
            }
        }
        json!({"schema_version":2, "entry":relations[0].call_node,
            "capabilities":["typed_edge_flow_v1","mir_semantics_v2","mir_semantic_labels_v1","rust_call_return_relation_v1"],
            "variables":[{"id":"v","language":"rust"}], "allocations":[],
            "nodes":ids.iter().map(|id| json!({"id":id, "successors":edges.iter().filter(|(s,_)|s==id).map(|(_,d)|d).collect::<Vec<_>>(),
                "labels":[], "pre":{"cells":[]}, "post":{"cells":[]}})).collect::<Vec<_>>(),
            "typed_edges":edges.iter().map(|(s,d)|json!({"source":s,"destination":d,"flow":"normal"})).collect::<Vec<_>>(),
            "rust_call_return_relations":relations})
    }

    pub(crate) fn base(raw: &Value) -> Kripke {
        Kripke::from_annotated_icfg_with_overlays(serde_json::from_value(raw.clone()).unwrap(),
            PanicLifecycleOverlay::new(), typed_edge_overlay_from_json(raw).unwrap()).unwrap()
    }

    fn install(raw: &Value) -> Result<Kripke, String> {
        base(raw).with_rust_call_return_relations(rust_call_return_relation_overlay_from_json(raw)?)
    }

    #[test]
    fn exact_return_identity_ignores_stale_local_and_event_summary() {
        let rel=record("a"); let raw=raw_graph(&[rel.clone()]); let mut k=base(&raw);
        k.nodes.get_mut(&rel.dummy_ret_node).unwrap().identity=Some(NodeIdentityAnnotation {
            points_to:vec![IdentityPointsToRecord {variable:"rust::caller_a::Local(_9)".into(),allocations:vec!["A".into()]}],
            ..Default::default()
        });
        k.nodes.get_mut(&rel.dummy_ret_node).unwrap().event_identity=Some(NodeIdentityAnnotation {
            points_to:vec![IdentityPointsToRecord {variable:"rust::caller_a::Local(_1)".into(),allocations:vec!["A".into()]}],
            ..Default::default()
        });
        assert!(!k.exact_identity_at(&rel.dummy_ret_node,"rust::caller_a::Local(_1)",&[],"A"));
        assert!(k.exact_identity_at(&rel.dummy_ret_node,"rust::caller_a::Local(_9)",&[],"A"));
        assert!(!k.exact_identity_at(&rel.dummy_ret_node,"rust::caller_a::Local(_9)",&[],"B"));
    }

    #[test]
    fn exact_return_projection_keeps_field_and_function_scope() {
        let rel=record("a");let mut k=base(&raw_graph(&[rel.clone()]));
        k.nodes.get_mut(&rel.dummy_ret_node).unwrap().identity=Some(NodeIdentityAnnotation {
            place_points_to:vec![json!({"place":{"base":{"kind":"rust","function":"caller_a","local":1},
                "projection":[{"kind":"field","index":0}]},"allocations":["A"]})],..Default::default()
        });
        assert!(k.exact_identity_at(&rel.dummy_ret_node,"rust::caller_a::Local(_1)",&[0],"A"));
        assert!(!k.exact_identity_at(&rel.dummy_ret_node,"rust::caller_a::Local(_1)",&[1],"A"));
        assert!(!k.exact_identity_at(&rel.dummy_ret_node,"rust::caller_b::Local(_1)",&[0],"A"));
        assert!(!k.exact_identity_at(&rel.dummy_ret_node,"rust::caller_a::Local(_1)",&[],"A"));
    }

    #[test]
    fn rust_call_return_relation_capability_payload_valid() {
        let raw = raw_graph(&[record("a"),record("b")]);
        let before = base(&raw);
        let after = install(&raw).unwrap();
        assert_eq!(after.rust_call_return_relations.len(),2);
        assert_eq!(serde_json::to_value(&before.nodes).unwrap(),serde_json::to_value(&after.nodes).unwrap());
        assert_eq!(before.typed_edges,after.typed_edges);
        assert_eq!(after.rust_call_return_relations[0].callee_function,after.rust_call_return_relations[1].callee_function);
    }
    #[test]
    fn rust_call_return_relation_capability_without_payload() {
        let mut raw=raw_graph(&[record("a")]);raw.as_object_mut().unwrap().remove("rust_call_return_relations");
        assert!(install(&raw).unwrap_err().contains("must appear together"));
    }
    #[test]
    fn rust_call_return_relation_payload_without_capability() {
        let mut raw=raw_graph(&[record("a")]);raw["capabilities"].as_array_mut().unwrap().pop();
        assert!(install(&raw).unwrap_err().contains("must appear together"));
    }
    #[test]
    fn rust_call_return_relation_empty_payload_valid() {
        let mut raw=raw_graph(&[record("a")]);raw["rust_call_return_relations"]=json!([]);
        assert!(install(&raw).unwrap().rust_call_return_relations.is_empty());
    }
    #[test]
    fn rust_call_return_relation_invalid_basis() {
        let mut raw=raw_graph(&[record("a")]);raw["rust_call_return_relations"][0]["basis"]=json!("other");
        assert!(rust_call_return_relation_overlay_from_json(&raw).unwrap_err().contains("basis"));
    }
    #[test]
    fn rust_call_return_relation_unknown_field() {
        let mut raw=raw_graph(&[record("a")]);raw["rust_call_return_relations"][0]["arguments"]=json!([]);
        assert!(rust_call_return_relation_overlay_from_json(&raw).unwrap_err().contains("unknown field"));
    }
    #[test]
    fn rust_call_return_relation_unsorted_returns() {
        let mut raw=raw_graph(&[record("a")]);raw["rust_call_return_relations"][0]["callee_return_nodes"]=json!(["z","a"]);
        assert!(rust_call_return_relation_overlay_from_json(&raw).is_err());
    }
    #[test]
    fn rust_call_return_relation_duplicate_returns() {
        let mut raw=raw_graph(&[record("a")]);raw["rust_call_return_relations"][0]["callee_return_nodes"]=json!(["a","a"]);
        assert!(rust_call_return_relation_overlay_from_json(&raw).is_err());
    }
    #[test]
    fn rust_call_return_relation_missing_node() {
        let r=record("a");let raw=raw_graph(&[r.clone()]);
        for id in [&r.call_node,&r.dummy_call_node,&r.callee_entry_node,&r.dummy_ret_node,&r.continuation_node,&r.callee_return_nodes[0]] {
            let mut k=base(&raw);k.nodes.remove(id);
            assert!(k.with_rust_call_return_relations(Some(vec![r.clone()])).unwrap_err().contains("missing producer node"));
        }
    }
    #[test]
    fn rust_call_return_relation_missing_normal_edge() {
        let r=record("a");let raw=raw_graph(&[r.clone()]);
        for (s,d) in [(&r.call_node,&r.dummy_call_node),(&r.dummy_call_node,&r.callee_entry_node),
            (&r.callee_return_nodes[0],&r.dummy_ret_node),(&r.dummy_ret_node,&r.continuation_node)] {
            for replace_with_unwind in [false,true] {
                let mut k=base(&raw);
                if replace_with_unwind {
                    k.typed_edges.iter_mut().filter(|e| &e.source==s && &e.destination==d).for_each(|e| e.flow=TypedEdgeFlow::Unwind);
                } else { k.typed_edges.retain(|e| &e.source!=s || &e.destination!=d); }
                assert!(k.with_rust_call_return_relations(Some(vec![r.clone()])).unwrap_err().contains("missing typed Normal edge"));
            }
        }
    }
    #[test]
    fn rust_call_return_relation_duplicate_dummy_call() {
        let a=record("a");let mut b=record("b");b.dummy_call_node=a.dummy_call_node.clone();
        assert!(install(&raw_graph(&[a,b])).unwrap_err().contains("duplicate dummyCall"));
    }
    #[test]
    fn rust_call_return_relation_duplicate_dummy_return() {
        let a=record("a");let mut b=record("b");b.dummy_ret_node=a.dummy_ret_node.clone();
        assert!(install(&raw_graph(&[a,b])).unwrap_err().contains("duplicate dummyRet"));
    }
    #[test]
    fn rust_call_return_relation_projection_drops_partial() {
        let mut r=record("a");r.call_node="rust::caller::bb0".into();r.continuation_node="rust::caller::bb1".into();
        r.callee_return_nodes.push("unreachable_return".into());
        let mut raw=raw_graph(&[r]);
        raw["nodes"].as_array_mut().unwrap().iter_mut().find(|n| n["id"]=="entry_f").unwrap()["successors"]=json!(["return_f"]);
        raw["typed_edges"].as_array_mut().unwrap().retain(|e| !(e["source"]=="entry_f" && e["destination"]=="unreachable_return"));
        let k=install(&raw).unwrap();
        let projected=k.project_from_entry("rust::caller::bb0",false).unwrap();
        assert!(projected.nodes.contains_key("return_f"));
        assert!(!projected.nodes.contains_key("unreachable_return"));
        assert!(projected.rust_call_return_relations.is_empty());
        assert!(k.project_from_entry("rust::caller::bb0",true).unwrap().rust_call_return_relations.is_empty());
    }
    #[test]
    fn rust_call_return_relation_projection_keeps_complete() {
        let r=record("a");let k=install(&raw_graph(&[r.clone()])).unwrap();
        assert_eq!(k.project_from_entry(&r.call_node,false).unwrap().rust_call_return_relations,vec![r]);
    }
    #[test]
    fn rust_call_return_relation_pair_uniqueness() {
        let r=record("a");let mut other=r.clone();other.callee_function="different".into();
        assert!(install(&raw_graph(&[r,other])).unwrap_err().contains("duplicate call/return pair"));
    }
    #[test]
    fn rust_call_return_relation_strict_shapes() {
        assert_eq!(rust_call_return_relation_overlay_from_json(&json!({})).unwrap(),None);
        for v in [Value::Null,json!({}),json!("invalid")] {
            assert!(rust_call_return_relation_overlay_from_json(&json!({"rust_call_return_relations":v})).is_err());
        }
        let raw=raw_graph(&[record("a")]);
        for field in ["caller_function","call_node","dummy_call_node","callee_function","callee_entry_node","dummy_ret_node","continuation_node"] {
            let mut bad=raw.clone();bad["rust_call_return_relations"][0][field]=json!(" ");
            assert!(rust_call_return_relation_overlay_from_json(&bad).is_err());
        }
        let mut bad=raw.clone();bad["rust_call_return_relations"][0]["callee_return_nodes"]=json!([""]);
        assert!(rust_call_return_relation_overlay_from_json(&bad).is_err());
        let mut raw=raw_graph(&[record("a"),record("b")]);raw["rust_call_return_relations"].as_array_mut().unwrap().reverse();
        assert!(rust_call_return_relation_overlay_from_json(&raw).unwrap_err().contains("canonical order"));
    }
    #[test]
    fn rust_call_return_relation_builder_requirements_and_no_normal_return() {
        let mut r=record("a");r.callee_return_nodes.clear();
        let raw=raw_graph(&[r]);assert!(install(&raw).is_ok());
        for missing in ["mir_semantics_v2","typed_edge_flow_v1"] {
            let mut k=base(&raw);k.capabilities.remove(missing);
            assert!(k.with_rust_call_return_relations(Some(vec![])).unwrap_err().contains("requires schema v2"));
        }
        let mut k=base(&raw);k.schema_version=1;
        assert!(k.with_rust_call_return_relations(Some(vec![])).is_err());
    }
    #[test]
    fn rust_call_return_relation_truth_model_has_no_sidecar() {
        let raw=raw_graph(&[record("a")]);let mut a=base(&raw);
        a.capabilities.remove("rust_call_return_relation_v1");
        let b=install(&raw).unwrap();
        let ta=a.totalized_for_cqpl_truth();let mut tb=b.totalized_for_cqpl_truth();
        assert_eq!(serde_json::to_value(&ta.nodes).unwrap(),serde_json::to_value(&tb.nodes).unwrap());
        tb.capabilities.remove("rust_call_return_relation_v1");
        assert_eq!(format!("{ta:?}"), format!("{tb:?}"));
        assert!(!format!("{tb:?}").contains("rust_call_return_relations:"));
        assert!(!format!("{tb:?}").contains("rust_call_metadata_v1"));
    }
}

#[cfg(test)]
mod projected_store_tests {
    use super::*;
    use crate::{parse_query, parse_query_document, Env, ModelChecker, QueryEvidenceDirection};
    use serde_json::{json, Value};

    fn wire() -> Value {
        json!({
            "schema_version": 3,
            "entry": "store",
            "capabilities": ["allocation_state_v1", "projected_store_uncertainty_v1"],
            "variables": [{"id": "slot", "language": "rust"}],
            "allocations": [{"id": "A"}],
            "nodes": [
                {"id": "store", "successors": ["free"], "identity": {}, "event_identity": {}, "allocation_post": {}},
                {"id": "free", "identity": {}, "event_identity": {}, "allocation_post": {}}
            ],
            "projected_store_uncertainty": [
                {"node": "store", "top_default": true, "post_identity_incomplete": true,
                 "event_identity_incomplete": true, "event_kinds": ["write"], "allocation_drop_possible": false},
                {"node": "free", "top_default": true, "post_identity_incomplete": true,
                 "event_identity_incomplete": true, "event_kinds": ["drop"], "allocation_drop_possible": true}
            ]
        })
    }

    fn model(raw: Value) -> Result<Kripke, String> {
        let overlay = projected_store_uncertainty_from_json(&raw)?;
        let typed_edges = typed_edge_overlay_from_json(&raw)?;
        Kripke::from_annotated_icfg_with_projected_stores(
            serde_json::from_value(raw).map_err(|error| error.to_string())?,
            PanicLifecycleOverlay::new(), typed_edges, Default::default(), None, None, None, overlay,
        )
    }

    #[test]
    fn projected_store_unresolved_free_is_unknown_without_replaying_events() {
        let k = model(wire()).unwrap().project_from_entry("store", false).unwrap();
        assert!(k.allocations.contains_key("A"));
        assert_eq!(k.allocation_label_hold("free", "A", LabelPredicate::Drop), Truth::Unknown);
        assert_eq!(k.allocation_label_hold("free", "A", LabelPredicate::AllocatorMismatch), Truth::Unknown);
        assert_eq!(k.allocation_label_hold("free", "A", LabelPredicate::Read), Truth::False);
        assert_eq!(k.allocation_label_hold("store", "A", LabelPredicate::Drop), Truth::False);
        assert_eq!(k.allocation_label_hold("free", "out-of-domain", LabelPredicate::Drop), Truth::False);
        assert!(k.projected_obligation_incomplete("free"));
        assert_eq!(k.may_hold("free", "slot", MayPredicate::Alloc), Truth::Unknown);

        let checker = ModelChecker::new(&k);
        let eval = |text| checker.evaluate(&parse_query(text).unwrap(), &Env::new()).unwrap();
        assert_eq!(eval("exists_alloc a. EF drop_l(a)"), Truth::Unknown);
        assert_eq!(eval("exists_alloc a. EF read_l(a)"), Truth::False);
        assert_eq!(eval("exists_alloc a. EX EX drop_l(a)"), Truth::False);

        let total = k.totalized_for_cqpl_truth();
        let completion = &total.nodes["free"].successors[0];
        assert_eq!(total.allocation_may_hold(completion, "A", MayPredicate::Drop), Truth::Unknown);
    }

    #[test]
    fn projected_store_preserves_the_allocation_drop_scope() {
        let mut raw = wire();
        raw["nodes"][1]["labels"] = json!([{"predicate": "drop", "variable": "slot"}]);
        raw["projected_store_uncertainty"][1]["allocation_drop_possible"] = json!(false);
        let k = model(raw).unwrap();
        assert_eq!(k.label_hold("free", "slot", LabelPredicate::Drop), Truth::True);
        assert_eq!(k.allocation_label_hold("free", "A", LabelPredicate::Drop), Truth::False);
        assert!(k.projected_obligation_incomplete("free"));
    }

    #[test]
    fn projected_store_variable_labels_are_bivalent_and_exact() {
        let mut raw = wire();
        raw["variables"].as_array_mut().unwrap().push(json!({"id": "alias", "language": "rust"}));
        raw["nodes"][1]["labels"] = json!([{"predicate": "drop", "variable": "slot"}]);
        raw["nodes"][1]["post"] = json!({"cells": [{"aliases": ["slot", "alias"], "value": "ALLOC"}]});
        let k = model(raw).unwrap();
        let truth = k.totalized_for_cqpl_truth();
        assert_eq!(truth.label_hold("free", "slot", LabelPredicate::Drop), Truth::True);
        assert_eq!(truth.label_hold("free", "alias", LabelPredicate::Drop), Truth::False);
        assert_eq!(truth.label_hold("store", "slot", LabelPredicate::Write), Truth::False);
        assert_eq!(truth.allocation_label_hold("free", "A", LabelPredicate::Drop), Truth::Unknown);
    }

    #[test]
    fn projected_store_incomplete_drop_cannot_certify_absence_of_a_second_drop() {
        let mut raw = wire();
        raw["entry"] = json!("origin");
        raw["capabilities"].as_array_mut().unwrap().push(json!("typed_edge_flow_v1"));
        raw["typed_edges"] = json!([
            {"source": "origin", "destination": "free", "flow": "normal"},
            {"source": "free", "destination": "tail", "flow": "normal"}
        ]);
        raw["nodes"] = json!([
            {"id": "origin", "successors": ["free"],
             "allocation_labels": [{"allocation": "A", "predicate": "alloc", "certainty": "may_abstract"}],
             "allocation_post": {"cells": [{"allocation": "A", "value": "ALLOC"}]}},
            {"id": "free", "successors": ["tail"],
             "allocation_labels": [{"allocation": "A", "predicate": "drop", "certainty": "may_abstract"}],
             "allocation_post": {"cells": [{"allocation": "A", "value": "FREED"}]}},
            {"id": "tail", "identity": {}, "event_identity": {}, "allocation_post": {}}
        ]);
        raw["projected_store_uncertainty"] = json!([
            {"node": "tail", "top_default": true, "post_identity_incomplete": false,
             "event_identity_incomplete": false, "event_kinds": [], "allocation_drop_possible": false}
        ]);
        let control = model(raw.clone()).unwrap();
        raw["projected_store_uncertainty"][0]["event_identity_incomplete"] = json!(true);
        raw["projected_store_uncertainty"][0]["event_kinds"] = json!(["drop"]);
        raw["projected_store_uncertainty"][0]["allocation_drop_possible"] = json!(true);
        let incomplete = model(raw).unwrap();

        let document = parse_query_document(concat!(
            "requires allocation_state_v1; requires typed_edge_flow_v1; assessment_scope normal_execution; ",
            "exists_alloc a. EF (alloc(a) && EX EF (drop_l(a) && EX E[(!alloc_l(a)) U drop_l(a)]))"
        )).unwrap();
        // Hold the orientation input fixed; only coverage differs.
        assert_eq!(ModelChecker::new(&control).assess_document(&document, Truth::Unknown).direction,
            QueryEvidenceDirection::False);
        let checker = ModelChecker::new(&incomplete);
        let result = checker.evaluate_document(&document, &Env::new()).unwrap();
        assert_eq!(result, Truth::Unknown);
        assert_eq!(checker.assess_document(&document, result).direction, QueryEvidenceDirection::None);
    }

    #[test]
    fn projected_store_schema_and_node_evidence_are_mandatory() {
        let mut raw = wire();
        raw["schema_version"] = json!(2);
        assert!(model(raw).is_err());
        let mut raw = wire();
        raw.as_object_mut().unwrap().remove("projected_store_uncertainty");
        assert!(model(raw).is_err());
        let mut raw = wire();
        raw["projected_store_uncertainty"][1]["node"] = json!("foreign");
        assert!(model(raw).is_err());
        let mut raw = wire();
        raw["projected_store_uncertainty"].as_array_mut().unwrap().pop();
        assert!(model(raw).unwrap_err().contains("uncertainty is lost"));
        let mut raw = wire();
        raw["nodes"][1]["labels"] = json!([{"predicate": "drop", "variable": "slot"}]);
        raw["projected_store_uncertainty"][1]["event_kinds"] = json!([]);
        assert!(model(raw).is_err());
    }

    #[test]
    fn projected_store_post_identity_must_follow_edges_even_when_top_already_does() {
        let mut raw = wire();
        raw["projected_store_uncertainty"][1]["post_identity_incomplete"] = json!(false);
        assert_eq!(model(raw.clone()).unwrap_err(),
            "projected-store uncertainty is lost on store -> free");

        raw["projected_store_uncertainty"][1]["post_identity_incomplete"] = json!(true);
        let truth = model(raw.clone()).unwrap().totalized_for_cqpl_truth();
        let completion = &truth.nodes["free"].successors[0];
        let state = &truth.projected_store_uncertainty[completion];
        assert!(state.top_default && state.post_identity_incomplete);
        assert!(!state.event_identity_incomplete && state.event_kinds.is_empty());
        assert_eq!(truth.allocation_label_hold(completion, "A", LabelPredicate::Drop), Truth::False);

        raw["projected_store_uncertainty"][0]["post_identity_incomplete"] = json!(false);
        raw["projected_store_uncertainty"][1]["post_identity_incomplete"] = json!(false);
        raw["projected_store_uncertainty"][1]["event_identity_incomplete"] = json!(false);
        assert!(model(raw).is_ok(), "an event-local bit does not constrain the successor");
    }

    #[test]
    fn projected_store_preserves_historical_handoff_with_observational_strength() {
        use crate::explain::QueryResultStrength;
        let query = parse_query_document(concat!(
            "requires allocation_state_v1; requires typed_edge_flow_v1; assessment_scope normal_execution; ",
            "exists_alloc a. EF (alloc(a) && EX EG !drop(a))"
        )).unwrap();
        let mut raw = json!({
            "schema_version": 2, "entry": "rust::root::bb0",
            "capabilities": ["allocation_state_v1", "allocation_disposition_v1",
                "mir_semantic_labels_v1", "typed_edge_flow_v1"],
            "variables": [{"id":"p","language":"rust"}], "allocations":[{"id":"A"}],
            "nodes": [
                {"id":"rust::root::bb0","successors":["rust::root::bb1"],"semantic_labels":["term:call"],
                    "allocation_labels":[{"predicate":"alloc","allocation":"A","certainty":"may_abstract"}],
                    "allocation_post":{"cells":[{"allocation":"A","value":"ALLOC"}]}},
                {"id":"rust::root::bb1","successors":["rust::root::bb2"],"semantic_labels":["term:call"],
                    "allocation_post":{},"identity":{},
                    "event_identity":{"points_to":[{"variable":"p","allocations":["A"]}]},
                    "allocation_disposition":[{"allocation":"A","kind":"box_into_raw","certainty":"may_abstract",
                        "obligation_effect":"preserve_manual_obligation","basis":"rustc_box_into_raw_v1",
                        "source_variable":"p","callee_def_path":"Box::into_raw"}]},
                {"id":"rust::root::bb2","semantic_labels":["term:return"],"allocation_post":{},
                    "identity":{},"event_identity":{}}
            ],
            "typed_edges":[
                {"source":"rust::root::bb0","destination":"rust::root::bb1","flow":"normal"},
                {"source":"rust::root::bb1","destination":"rust::root::bb2","flow":"normal"}
            ]
        });
        let explain = |wire| {
            ModelChecker::new(&model(wire).unwrap()).explain_document(&query, &Env::new(), 1).unwrap()
        };
        let historical = explain(raw.clone());
        assert_eq!(historical.result, "unk");
        assert_eq!(historical.assessment.strength, QueryResultStrength::StrongAbstractEvidence);

        raw["schema_version"] = json!(3);
        raw["capabilities"].as_array_mut().unwrap().push(json!(PROJECTED_STORE_UNCERTAINTY_CAPABILITY));
        raw["projected_store_uncertainty"] = json!([{
            "node":"rust::root::bb2","top_default":true,"post_identity_incomplete":true,
            "event_identity_incomplete":true,"event_kinds":["write"],"allocation_drop_possible":false
        }]);
        let adapted = explain(raw);
        assert_eq!(adapted.result, historical.result);
        assert_eq!(adapted.assessment.direction, historical.assessment.direction);
        assert_eq!(adapted.assessment.strength, QueryResultStrength::ObservationalCandidate);
        assert_eq!(adapted.supporting_findings[0].witness_path, historical.supporting_findings[0].witness_path);
        assert!(adapted.refuting_findings.is_empty());
    }

}

#[cfg(test)]
pub(crate) mod rust_unwind_overlay_tests {
    use super::*;
    use serde_json::{json,Value};
    pub(crate) fn raw() -> Value {
        let a=super::rust_call_return_relation_tests::record("a");let mut b=super::rust_call_return_relation_tests::record("b");b.caller_function="caller_b".into();
        let mut raw=super::rust_call_return_relation_tests::raw_graph(&[a.clone(),b.clone()]);
        raw["capabilities"].as_array_mut().unwrap().extend([json!("rust_call_unwind_relation_v1"),json!("rust_unwind_edge_scope_v1")]);
        for (s,d) in [("entry_f","continue_a"),("entry_f","continue_b")] {
            raw["typed_edges"].as_array_mut().unwrap().push(json!({"source":s,"destination":d,"flow":"unwind","label":"Call unwind"}));
            let node=raw["nodes"].as_array_mut().unwrap().iter_mut().find(|n|n["id"]==s).unwrap();node["successors"].as_array_mut().unwrap().push(json!(d));
        }
        raw["rust_call_unwind_relations"]=json!([&a,&b].iter().map(|r|json!({"caller_function":r.caller_function,"call_node":r.call_node,"dummy_call_node":r.dummy_call_node,"callee_function":r.callee_function,"callee_entry_node":r.callee_entry_node,"activation_kind":"direct","activation_source":{"kind":"mir_call"},"unwind_semantics":"cleanup","unwind_action":{"kind":"cleanup","target":"bb9"},"unwind_edges":[{"source_node":"entry_f","destination_node":r.continuation_node}],"basis":"rust_activation_unwind_metadata_v1"})).collect::<Vec<_>>());
        raw["rust_unwind_edge_scopes"]=json!([&a,&b].iter().map(|r|json!({"source_node":"entry_f","destination_node":r.continuation_node,"scope":"rust_activation_boundary","activation":[r.unwind_activation()],"basis":"rust_activation_unwind_metadata_v1"})).collect::<Vec<_>>());raw
    }
    pub(crate) fn install(raw:&Value)->Result<Kripke,String> {
        super::rust_call_return_relation_tests::base(raw).with_rust_call_return_relations(rust_call_return_relation_overlay_from_json(raw)?)?
            .with_rust_unwind_overlays(rust_call_unwind_relation_overlay_from_json(raw)?,rust_unwind_edge_scope_overlay_from_json(raw)?)
    }
    pub(crate) fn shared(mut raw:Value)->Value {
        raw["rust_call_unwind_relations"][1]["unwind_edges"][0]["destination_node"]=json!("continue_a");
        let second=raw["rust_unwind_edge_scopes"][1]["activation"][0].clone();raw["rust_unwind_edge_scopes"][0]["activation"].as_array_mut().unwrap().push(second);
        raw["rust_unwind_edge_scopes"][1]=json!({"source_node":"entry_f","destination_node":"continue_b","scope":"unresolved","basis":"unresolved_unwind_scope_v1"});raw
    }
    #[test] fn rust_call_unwind_relation_valid(){assert_eq!(install(&raw()).unwrap().rust_call_unwind_relations.len(),2);}
    #[test] fn rust_call_unwind_relation_capability_payload(){let mut r=raw();r.as_object_mut().unwrap().remove("rust_call_unwind_relations");assert!(install(&r).is_err());let mut r=raw();r["capabilities"].as_array_mut().unwrap().retain(|v|v!="rust_call_unwind_relation_v1");assert!(install(&r).is_err());}
    #[test] fn rust_call_unwind_relation_empty(){let mut r=raw();r["rust_call_unwind_relations"]=json!([]);assert_eq!(rust_call_unwind_relation_overlay_from_json(&r).unwrap(),Some(vec![]));}
    #[test] fn rust_call_unwind_relation_malformed(){for v in [json!({}),json!(null),json!(2)] {let mut r=raw();r["rust_call_unwind_relations"]=v;assert!(rust_call_unwind_relation_overlay_from_json(&r).is_err());}}
    #[test] fn rust_call_unwind_relation_unknown_enum_field(){for (k,v) in [("unwind_semantics",json!("other")),("foreign",json!(true))] {let mut r=raw();r["rust_call_unwind_relations"][0][k]=v;assert!(install(&r).is_err());}}
    #[test] fn rust_call_unwind_relation_missing_nodes(){let mut r=raw();r["rust_call_unwind_relations"][0]["unwind_edges"][0]["source_node"]=json!("absent");assert!(install(&r).is_err());}
    #[test] fn rust_call_unwind_relation_wrong_flow(){let mut r=raw();for e in r["typed_edges"].as_array_mut().unwrap(){if e["flow"]=="unwind" {e["flow"]=json!("normal");e.as_object_mut().unwrap().remove("label");}}assert!(install(&r).is_err());}
    #[test] fn rust_call_unwind_relation_f3_mismatch(){let mut r=raw();r["rust_call_unwind_relations"][0]["callee_entry_node"]=json!("return_f");assert!(install(&r).is_err());}
    #[test] fn rust_call_unwind_relation_duplicate_order(){for reverse in [false,true] {let mut r=raw();if reverse{r["rust_call_unwind_relations"].as_array_mut().unwrap().reverse()}else{r["rust_call_unwind_relations"][1]=r["rust_call_unwind_relations"][0].clone()}assert!(install(&r).is_err());}}
    #[test] fn rust_unwind_edge_scope_complete(){assert_eq!(install(&raw()).unwrap().rust_unwind_edge_scopes.len(),2);}
    #[test] fn rust_unwind_edge_scope_missing(){let mut r=raw();r["rust_unwind_edge_scopes"].as_array_mut().unwrap().pop();assert!(install(&r).is_err());}
    #[test] fn rust_unwind_edge_scope_extra(){let mut r=raw();r["rust_unwind_edge_scopes"][1]["source_node"]=json!("return_f");assert!(install(&r).is_err());}
    #[test] fn rust_unwind_edge_scope_duplicate_edge(){let mut r=raw();r["rust_unwind_edge_scopes"][1]=r["rust_unwind_edge_scopes"][0].clone();assert!(install(&r).is_err());}
    #[test] fn rust_unwind_edge_scope_empty_activations(){let mut r=raw();r["rust_unwind_edge_scopes"][0]["activation"]=json!([]);assert!(install(&r).is_err());}
    #[test] fn rust_unwind_edge_scope_duplicate_activations(){let mut r=shared(raw());let a=r["rust_unwind_edge_scopes"][0]["activation"][0].clone();r["rust_unwind_edge_scopes"][0]["activation"].as_array_mut().unwrap().push(a);assert!(install(&r).is_err());}
    #[test] fn rust_unwind_edge_scope_noncanonical_activations(){let mut r=shared(raw());r["rust_unwind_edge_scopes"][0]["activation"].as_array_mut().unwrap().reverse();assert!(install(&r).is_err());}
    #[test] fn rust_unwind_edge_scope_shared_physical_edge(){let k=install(&shared(raw())).unwrap();assert_eq!(k.rust_unwind_edge_scopes[0].activation.as_ref().unwrap().len(),2);}
    #[test] fn rust_unwind_edge_scope_membership_mismatch(){let mut r=raw();r["rust_unwind_edge_scopes"][0]["activation"][0]=r["rust_unwind_edge_scopes"][1]["activation"][0].clone();assert!(install(&r).is_err());}
    #[test] fn rust_unwind_edge_scope_intra(){scope_nonboundary("intra_activation");}
    #[test] fn rust_unwind_edge_scope_non_rust(){scope_nonboundary("non_rust");}
    #[test] fn rust_unwind_edge_scope_unresolved(){scope_nonboundary("unresolved");}
    fn scope_nonboundary(scope:&str){let mut r=raw();for u in r["rust_call_unwind_relations"].as_array_mut().unwrap(){u["unwind_edges"]=json!([])}for s in r["rust_unwind_edge_scopes"].as_array_mut().unwrap(){s["scope"]=json!(scope);s.as_object_mut().unwrap().remove("activation");}install(&r).unwrap();}
    #[test] fn rust_unwind_edge_scope_capability_payload(){let mut r=raw();r.as_object_mut().unwrap().remove("rust_unwind_edge_scopes");assert!(install(&r).is_err());let mut r=raw();r["capabilities"].as_array_mut().unwrap().retain(|v|v!="rust_unwind_edge_scope_v1");assert!(install(&r).is_err());}
    #[test] fn rust_unwind_edge_scope_unknown_field_enum_order(){for (k,v) in [("scope",json!("other")),("extra",json!(true))] {let mut r=raw();r["rust_unwind_edge_scopes"][0][k]=v;assert!(install(&r).is_err());}let mut r=raw();r["rust_unwind_edge_scopes"].as_array_mut().unwrap().reverse();assert!(install(&r).is_err());}
    #[test] fn rust_unwind_edge_scope_projection(){let k=install(&raw()).unwrap();let p=k.project_from_entry("call_a",false).unwrap();assert!(!p.rust_unwind_edge_scopes.is_empty());let mut k=k;k.nodes.get_mut("entry_f").unwrap().successors.retain(|n|n!="continue_b");let p=k.project_from_entry("call_a",false).unwrap();assert!(!p.rust_call_unwind_relations.iter().any(|u|u.call_node=="call_b"));}
    #[test] fn rust_call_unwind_relation_projection_partial_removes_whole() {
        let mut raw=raw();let extra=raw["rust_call_unwind_relations"][1]["unwind_edges"][0].clone();
        raw["rust_call_unwind_relations"][0]["unwind_edges"].as_array_mut().unwrap().push(extra);
        let a=raw["rust_unwind_edge_scopes"][0]["activation"][0].clone();raw["rust_unwind_edge_scopes"][1]["activation"].as_array_mut().unwrap().insert(0,a);
        let mut k=install(&raw).unwrap();
        let all=k.project_from_entry("call_a",false).unwrap();assert_eq!(all.rust_call_unwind_relations[0].unwind_edges.len(),2);
        k.nodes.get_mut("entry_f").unwrap().successors.retain(|n|n!="continue_b");
        k.nodes.get_mut("return_f").unwrap().successors.retain(|n|n!="matched_b");
        let projected=k.project_from_entry("call_a",false).unwrap();assert!(projected.rust_call_unwind_relations.is_empty());
        assert_eq!(projected.rust_unwind_edge_scopes[0].activation,k.rust_unwind_edge_scopes[0].activation);
        assert!(!projected.rust_return_to_unwind.contains_key(&0));
    }

}
