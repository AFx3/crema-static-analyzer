"""Shared, frozen RQ1 input selection and evidence-qualified detection."""
import csv
import hashlib

GROUPS={'a-code_full_rust/':61,'a-code_c_ffi/':15,'a-code_c_to_rust_alloc/':16,'a-code_c_ffi_bodyless_gate/':83}

QUERIES={
 'ML':('cqpl/queries_v3/leak_normal_completion.cqpl',True),
 'DF_FULL':('cqpl/queries_v3/double_free_full.cqpl',False),
 'DF_NORMAL':('cqpl/queries_experimental/double_free_alloc_state_no_unwind_path.cqpl',True),
 'UAF':('cqpl/queries_v3/use_after_free_full.cqpl',True),
 'ALLOC_MISMATCH':('cqpl/queries_v3/allocator_mismatch_full.cqpl',True),
}

def source_tree_sha(root):
 h=hashlib.sha256()
 for p in sorted(x for x in root.rglob('*') if x.is_file()
                 and 'target' not in x.relative_to(root).parts
                 and '.git' not in x.relative_to(root).parts):
  rel=p.relative_to(root).as_posix().encode()
  h.update(len(rel).to_bytes(8,'big'));h.update(rel)
  with p.open('rb') as f:
   for b in iter(lambda:f.read(1<<20),b''):h.update(b)
 return h.hexdigest()

def detection(result,sub,count):
 if result=='tt':return True,'tt'
 if result=='ff':return False,'ff'
 if result!='unk':return None,'unrecognized_logical_result'
 if sub in ('unk_true','unk_mixed'):return True,sub
 if sub=='unk_unoriented':return (count>0),('unk_unoriented_with_finding' if count else 'unk_unoriented_without_finding')
 if sub=='unk_false':return False,'unk_false'
 return (count>0),('unrecognized_unknown_with_finding' if count else 'unrecognized_unknown_without_finding')

def target_capabilities(path):
 capabilities={}
 allowed={'a3_bodyless_enum_constructor_callback_v1'}
 with path.open(newline='') as stream:
  for row in csv.DictReader(stream,delimiter='\t'):
   target=row.get('target_id','');capability=row.get('capability','')
   if not target or capability not in allowed:raise SystemExit('invalid A3 target capability row')
   capabilities.setdefault(target,set()).add(capability)
 return capabilities
