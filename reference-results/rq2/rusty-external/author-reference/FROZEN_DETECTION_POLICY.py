def detection(result,sub,count):
 if result=='tt':return True,'tt'
 if result=='ff':return False,'ff'
 if result!='unk':return None,'unrecognized_logical_result'
 if sub in ('unk_true','unk_mixed'):return True,sub
 if sub=='unk_unoriented':return (count>0),('unk_unoriented_with_finding' if count else 'unk_unoriented_without_finding')
 if sub=='unk_false':return False,'unk_false'
 return (count>0),('unrecognized_unknown_with_finding' if count else 'unrecognized_unknown_without_finding')
