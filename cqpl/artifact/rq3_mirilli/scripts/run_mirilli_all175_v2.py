#!/usr/bin/env python3
"""MiriLLI RQ3 V2: hash-guarded build integration; pilot27 or full175.
Run on mr-phism as the regular Docker-enabled user. Python 3.9+.
No automatic final property classifications; review raw diagnostics independently.
"""
import argparse, csv, difflib, hashlib, json, os, re, shutil, subprocess as sp, tarfile, tempfile, time, uuid
from collections import Counter, defaultdict
from datetime import datetime
from pathlib import Path

BASE=Path('/mnt/wsx-storage/af/CQPL8_RQ3_MIRILLI')
ROOT=Path('/mnt/wsx-storage/af/a-phd-cqpl8-rq1-integration')
RQ1=Path('/mnt/wsx-storage/af/rq1-cqpl8-integrated-validation-20261106/tables/RQ1_CLASSIFICATION.tsv')
REF='35f791f21658e1648070abeae67083cd0e23f922'
IMAGE='sha256:1c3d7a024af9ee5cc8daef4a70e297f6e336377087b577bbb1d94eebe2e83ed4'
ORACLE_SHA='6a191f753d74fa49ed48418e5af81f70bfaf89408782473f1a25f7147af2854a'
RQ1_SHA='8b9205d2371b3c7717f444f675491f60ea5e60847541c113df598ec0273cdc7c'
FIXTURE='cqpl/fixtures/ene1_external_library'
FAMILIES={'a-code_full_rust':61,'a-code_c_ffi':15,'a-code_c_to_rust_alloc':16,'a-code_c_ffi_bodyless_gate':83}
# Exact candidates from DATASET_COMPATIBILITY_AUDIT.txt, independently checked against the frozen oracle.
AUDITED_LINES = '''tests_and_target_repos/a-code_c_ffi/uaf_mem_leak_ffi/src/main.rs:2
tests_and_target_repos/a-code_c_ffi/uaf_mem_leak_ffi/src/main.rs:3
tests_and_target_repos/a-code_c_ffi/uaf_mem_leak_ffi/src/main.rs:4
tests_and_target_repos/a-code_c_ffi/uaf_mem_leak_ffi/src/main.rs:5
tests_and_target_repos/a-code_c_ffi_bodyless_gate/b01_malloc_leak/src/main.rs:4
tests_and_target_repos/a-code_c_ffi_bodyless_gate/b02_malloc_free_clean/src/main.rs:3
tests_and_target_repos/a-code_c_ffi_bodyless_gate/b03_malloc_double_free/src/main.rs:3
tests_and_target_repos/a-code_c_ffi_bodyless_gate/b04_free_then_strlen_uaf_read/src/main.rs:4
tests_and_target_repos/a-code_c_ffi_bodyless_gate/b05_free_then_memset_uaf_write/src/main.rs:4
tests_and_target_repos/a-code_c_ffi_bodyless_gate/b06_free_src_then_memcpy_uaf_read/src/main.rs:4
tests_and_target_repos/a-code_c_ffi_bodyless_gate/b07_free_dst_then_memcpy_uaf_write/src/main.rs:4
tests_and_target_repos/a-code_c_ffi_bodyless_gate/b08a_rust_box_then_c_free_mismatch/src/main.rs:3
tests_and_target_repos/a-code_c_ffi_bodyless_gate/b08b_c_malloc_then_rust_dealloc_mismatch/src/main.rs:4
tests_and_target_repos/a-code_c_ffi_bodyless_gate/b09_malloc_free_family_match/src/main.rs:3
tests_and_target_repos/a-code_c_ffi_bodyless_gate/b10a_realloc_branch_clean/src/main.rs:3
tests_and_target_repos/a-code_c_ffi_bodyless_gate/b10b_realloc_then_old_use/src/main.rs:4
tests_and_target_repos/a-code_c_ffi_bodyless_gate/b10c_realloc_then_old_free/src/main.rs:3
tests_and_target_repos/a-code_c_ffi_bodyless_gate/b11_memcpy_returned_alias/src/main.rs:4
tests_and_target_repos/a-code_c_ffi_bodyless_gate/b12_strlen_nofree_control/src/main.rs:4
tests_and_target_repos/a-code_c_ffi_bodyless_gate/b13_memcmp_two_pointer_argmem/src/main.rs:4
tests_and_target_repos/a-code_c_ffi_bodyless_gate/b14a_bodyless_strlen/src/main.rs:4
tests_and_target_repos/a-code_c_ffi_bodyless_gate/b14b_body_present_reader/src/main.rs:3
tests_and_target_repos/a-code_c_ffi_bodyless_gate/b15_external_write_pointer_unknown/src/main.rs:4
tests_and_target_repos/a-code_c_ffi_bodyless_gate/b16_two_bodyless_malloc_callsites/src/main.rs:4
tests_and_target_repos/a-code_c_ffi_bodyless_gate/b17_loop_bodyless_malloc_site_reuse/src/main.rs:4
tests_and_target_repos/a-code_c_ffi_bodyless_gate/b18_getenv_pointer_return_not_alloc/src/main.rs:4
tests_and_target_repos/a-code_c_ffi_bodyless_gate/b19_calloc_leak/src/main.rs:4
tests_and_target_repos/a-code_c_ffi_bodyless_gate/b20a_realloc_delayed_outcome_no_cr1/src/main.rs:3
tests_and_target_repos/a-code_c_ffi_bodyless_gate/b20b_realloc_result_redefined_before_free/src/main.rs:2
tests_and_target_repos/a-code_c_ffi_bodyless_gate/b20c_realloc_zero_size_fail_closed/src/main.rs:2
tests_and_target_repos/a-code_c_ffi_bodyless_gate/b20d_realloc_dynamic_size_fail_closed/src/main.rs:3
tests_and_target_repos/a-code_c_ffi_bodyless_gate/b20e_realloc_null_source_no_old_alloc/src/main.rs:3
tests_and_target_repos/a-code_c_ffi_bodyless_gate/b20f_realloc_failure_old_use_clean/src/main.rs:3
tests_and_target_repos/a-code_c_ffi_bodyless_gate/b20g_realloc_success_result_use_clean/src/main.rs:3
tests_and_target_repos/a-code_c_ffi_bodyless_gate/b20h_realloc_repeated_result_check/src/main.rs:3
tests_and_target_repos/a-code_c_ffi_bodyless_gate/b20i_calloc_realloc_clean/src/main.rs:2
tests_and_target_repos/a-code_c_ffi_bodyless_gate/b20j_second_realloc_chain_partial/src/main.rs:2
tests_and_target_repos/a-code_c_ffi_bodyless_gate/b20k_rust_box_realloc_mismatch_scope/src/main.rs:2
tests_and_target_repos/a-code_c_ffi_bodyless_gate/b21_calloc_free_clean/src/main.rs:2
tests_and_target_repos/a-code_c_ffi_bodyless_gate/b22_calloc_rust_dealloc_mismatch/src/main.rs:2
tests_and_target_repos/a-code_c_ffi_bodyless_gate/b23_free_null_control/src/main.rs:2
tests_and_target_repos/a-code_c_ffi_bodyless_gate/b24_memcmp_freed_left_uaf/src/main.rs:2
tests_and_target_repos/a-code_c_ffi_bodyless_gate/b25_memcmp_freed_right_uaf/src/main.rs:2
tests_and_target_repos/a-code_c_ffi_bodyless_gate/b26_write_after_free_uaf/src/main.rs:2
tests_and_target_repos/a-code_c_ffi_bodyless_gate/b27_body_present_reader_after_free/src/main.rs:2
tests_and_target_repos/a-code_c_ffi_bodyless_gate/b28_body_present_writer_after_free/src/main.rs:1
tests_and_target_repos/a-code_c_ffi_bodyless_gate/b29_strchr_return_not_alloc/src/main.rs:2
tests_and_target_repos/a-code_c_ffi_bodyless_gate/b30_strdup_unmodeled_allocator_scope/src/main.rs:2
tests_and_target_repos/a-code_c_ffi_bodyless_gate/b31_memset_returned_alias/src/main.rs:2
tests_and_target_repos/a-code_c_ffi_bodyless_gate/b32_malloc_cast_then_c_free_clean_scope/src/main.rs:2
tests_and_target_repos/a-code_c_ffi_bodyless_gate/b33_calloc_wrapper_free_clean/src/main.rs:2
tests_and_target_repos/a-code_c_ffi_bodyless_gate/b34_memmove_returned_alias/src/main.rs:2
tests_and_target_repos/a-code_c_ffi_bodyless_gate/b35_memchr_return_not_alloc/src/main.rs:2
tests_and_target_repos/a-code_c_ffi_bodyless_gate/b36_realloc_null_leak/src/main.rs:4
tests_and_target_repos/a-code_c_ffi_bodyless_gate/b37_realloc_null_copy_leak/src/main.rs:4
tests_and_target_repos/a-code_c_ffi_bodyless_gate/b38_realloc_null_zero_size_leak/src/main.rs:4
tests_and_target_repos/a-code_c_ffi_bodyless_gate/b39_realloc_may_null_or_malloc_not_rn1/src/main.rs:4
tests_and_target_repos/a-code_c_ffi_bodyless_gate/b40_realloc_null_dynamic_size_leak/src/main.rs:4
tests_and_target_repos/a-code_c_ffi_bodyless_gate/b41_realloc_null_free_then_use_uaf/src/main.rs:4
tests_and_target_repos/a-code_c_ffi_bodyless_gate/b42_realloc_null_then_realloc_clean/src/main.rs:4
tests_and_target_repos/a-code_c_ffi_bodyless_gate/b43_realloc_null_cast_leak/src/main.rs:4
tests_and_target_repos/a-code_c_ffi_bodyless_gate/b44_memmove_freed_src_uaf_read/src/main.rs:4
tests_and_target_repos/a-code_c_ffi_bodyless_gate/b45_memmove_freed_dst_uaf_write/src/main.rs:4
tests_and_target_repos/a-code_c_ffi_bodyless_gate/b46_memchr_freed_buffer_uaf_read/src/main.rs:4
tests_and_target_repos/a-code_c_ffi_bodyless_gate/b47_strchr_freed_string_uaf_read/src/main.rs:4
tests_and_target_repos/a-code_c_ffi_bodyless_gate/b48_memmove_zero_extent_no_memory_event/src/main.rs:4
tests_and_target_repos/a-code_c_ffi_bodyless_gate/b49_memchr_zero_extent_no_memory_event/src/main.rs:4
tests_and_target_repos/a-code_c_ffi_bodyless_gate/b50_body_present_memmove_control/src/main.rs:4
tests_and_target_repos/a-code_c_ffi_bodyless_gate/b51_memmove_dynamic_extent_may_effect/src/main.rs:4
tests_and_target_repos/a-code_c_ffi_bodyless_gate/b52_memcpy_return_exact_alias_uaf/src/main.rs:3
tests_and_target_repos/a-code_c_ffi_bodyless_gate/b53_memmove_return_exact_alias_uaf/src/main.rs:3
tests_and_target_repos/a-code_c_ffi_bodyless_gate/b54_memset_return_exact_alias_uaf/src/main.rs:3
tests_and_target_repos/a-code_c_ffi_bodyless_gate/b55_memchr_return_derived_alias_uaf/src/main.rs:3
tests_and_target_repos/a-code_c_ffi_bodyless_gate/b56_strchr_return_derived_alias_uaf/src/main.rs:3
tests_and_target_repos/a-code_c_ffi_bodyless_gate/b57_getenv_borrowed_no_allocation/src/main.rs:3
tests_and_target_repos/a-code_c_ffi_bodyless_gate/b58_memmove_zero_extent_return_alias/src/main.rs:3
tests_and_target_repos/a-code_c_ffi_bodyless_gate/b59_memchr_zero_extent_no_derived_alias/src/main.rs:3
tests_and_target_repos/a-code_c_ffi_bodyless_gate/b60_body_present_memmove_return_control/src/main.rs:3
tests_and_target_repos/a-code_c_ffi_bodyless_gate/b61_unknown_pointer_return_fail_closed/src/main.rs:2
tests_and_target_repos/a-code_c_ffi_bodyless_gate/b62_function_nofree/src/main.rs:1
tests_and_target_repos/a-code_c_ffi_bodyless_gate/b63_formal_nocapture/src/main.rs:1
tests_and_target_repos/a-code_c_ffi_bodyless_gate/b64_formal_nofree_fallback/src/main.rs:1
tests_and_target_repos/a-code_c_ffi_bodyless_gate/b65_aliased_formal_nocapture/src/main.rs:1
tests_and_target_repos/a-code_c_ffi_bodyless_gate/b66_nofree_no_liveness/src/main.rs:1
tests_and_target_repos/a-code_c_ffi_bodyless_gate/b67_represented_body_suppression/src/main.rs:1
tests_and_target_repos/a-code_c_ffi_bodyless_gate/b68_unresolved_no_attributes/src/main.rs:1
tests_and_target_repos/a-code_c_ffi_bodyless_gate/b69_conjunction_unavailable_control/src/main.rs:1'''
PLAN=defaultdict(list)
for entry in AUDITED_LINES.splitlines():
    p,n=entry.rsplit(':',1); PLAN[p].append(int(n))
CANDIDATE=re.compile(rb'\bunsafe\s+extern(?:\s+"[^"]+")?\s*\{')
SIMPLE=re.compile(rb'(?m)^([ \t]*)unsafe[ \t]+(extern[ \t]+"C"[ \t]*\{)')
BUILD_PLAN={'tests_and_target_repos/a-code_c_ffi/cstr_cargo_df_ffi/src/ffi.c': {'adapted_sha256': 'd1ade2cae5024079af1e4ddefde213b2ce10d834eaeaa84477f347cef5838a56',
                                                                     'kind': 'missing_c_headers',
                                                                     'sha256': 'd66ccad3149962c69266e122c6c56edbf710bc631eb25e1f3a1f2c7367530d50'},
 'tests_and_target_repos/a-code_c_ffi/cstr_expect_uaf_and_ub_ffi/src/ffi.c': {'adapted_sha256': 'd1ade2cae5024079af1e4ddefde213b2ce10d834eaeaa84477f347cef5838a56',
                                                                              'kind': 'missing_c_headers',
                                                                              'sha256': 'd66ccad3149962c69266e122c6c56edbf710bc631eb25e1f3a1f2c7367530d50'},
 'tests_and_target_repos/a-code_c_ffi_bodyless_gate/b02_malloc_free_clean/build.rs': {'adapted_sha256': '2d14e70693ba70bd1d8b66d0667d4af63a2c24806e636dec5d1404bdfd5f2aff',
                                                                                      'kind': 'direct_cc_bitcode',
                                                                                      'sha256': 'cd037a25676e2c284c04cc443479226448e30f7b6576e497988440d96b1b1e16'},
 'tests_and_target_repos/a-code_c_ffi_bodyless_gate/b03_malloc_double_free/build.rs': {'adapted_sha256': '2d14e70693ba70bd1d8b66d0667d4af63a2c24806e636dec5d1404bdfd5f2aff',
                                                                                       'kind': 'direct_cc_bitcode',
                                                                                       'sha256': 'cd037a25676e2c284c04cc443479226448e30f7b6576e497988440d96b1b1e16'},
 'tests_and_target_repos/a-code_c_ffi_bodyless_gate/b09_malloc_free_family_match/build.rs': {'adapted_sha256': '2d14e70693ba70bd1d8b66d0667d4af63a2c24806e636dec5d1404bdfd5f2aff',
                                                                                             'kind': 'direct_cc_bitcode',
                                                                                             'sha256': 'cd037a25676e2c284c04cc443479226448e30f7b6576e497988440d96b1b1e16'},
 'tests_and_target_repos/a-code_c_ffi_bodyless_gate/b10a_realloc_branch_clean/build.rs': {'adapted_sha256': '2d14e70693ba70bd1d8b66d0667d4af63a2c24806e636dec5d1404bdfd5f2aff',
                                                                                          'kind': 'direct_cc_bitcode',
                                                                                          'sha256': 'cd037a25676e2c284c04cc443479226448e30f7b6576e497988440d96b1b1e16'},
 'tests_and_target_repos/a-code_c_ffi_bodyless_gate/b10b_realloc_then_old_use/build.rs': {'adapted_sha256': '2d14e70693ba70bd1d8b66d0667d4af63a2c24806e636dec5d1404bdfd5f2aff',
                                                                                          'kind': 'direct_cc_bitcode',
                                                                                          'sha256': 'cd037a25676e2c284c04cc443479226448e30f7b6576e497988440d96b1b1e16'},
 'tests_and_target_repos/a-code_c_ffi_bodyless_gate/b10c_realloc_then_old_free/build.rs': {'adapted_sha256': '2d14e70693ba70bd1d8b66d0667d4af63a2c24806e636dec5d1404bdfd5f2aff',
                                                                                           'kind': 'direct_cc_bitcode',
                                                                                           'sha256': 'cd037a25676e2c284c04cc443479226448e30f7b6576e497988440d96b1b1e16'},
 'tests_and_target_repos/a-code_c_ffi_bodyless_gate/b14b_body_present_reader/build.rs': {'adapted_sha256': '71840805e14db2dd7a8b11adbc983c98546ad228f26cecd7fa37d491dd92e294',
                                                                                         'kind': 'direct_cc_bitcode',
                                                                                         'sha256': '55ef855223d48201e29d2baf93b0678bfbe7525b3315fe043fba579f9f9b4082'},
 'tests_and_target_repos/a-code_c_ffi_bodyless_gate/b20a_realloc_delayed_outcome_no_cr1/build.rs': {'adapted_sha256': '1728fccb7e75b5bb78307fee862af65d00f52fabe36ac5c1d6d374f877225f1b',
                                                                                                    'kind': 'direct_cc_bitcode',
                                                                                                    'sha256': '7a289d1cb4ade2409a5c10dc44c94e104a145157364578951c2888ede2040562'},
 'tests_and_target_repos/a-code_c_ffi_bodyless_gate/b20b_realloc_result_redefined_before_free/build.rs': {'adapted_sha256': '1728fccb7e75b5bb78307fee862af65d00f52fabe36ac5c1d6d374f877225f1b',
                                                                                                          'kind': 'direct_cc_bitcode',
                                                                                                          'sha256': '7a289d1cb4ade2409a5c10dc44c94e104a145157364578951c2888ede2040562'},
 'tests_and_target_repos/a-code_c_ffi_bodyless_gate/b20c_realloc_zero_size_fail_closed/build.rs': {'adapted_sha256': '1728fccb7e75b5bb78307fee862af65d00f52fabe36ac5c1d6d374f877225f1b',
                                                                                                   'kind': 'direct_cc_bitcode',
                                                                                                   'sha256': '7a289d1cb4ade2409a5c10dc44c94e104a145157364578951c2888ede2040562'},
 'tests_and_target_repos/a-code_c_ffi_bodyless_gate/b20d_realloc_dynamic_size_fail_closed/build.rs': {'adapted_sha256': '1728fccb7e75b5bb78307fee862af65d00f52fabe36ac5c1d6d374f877225f1b',
                                                                                                      'kind': 'direct_cc_bitcode',
                                                                                                      'sha256': '7a289d1cb4ade2409a5c10dc44c94e104a145157364578951c2888ede2040562'},
 'tests_and_target_repos/a-code_c_ffi_bodyless_gate/b20f_realloc_failure_old_use_clean/build.rs': {'adapted_sha256': '1728fccb7e75b5bb78307fee862af65d00f52fabe36ac5c1d6d374f877225f1b',
                                                                                                   'kind': 'direct_cc_bitcode',
                                                                                                   'sha256': '7a289d1cb4ade2409a5c10dc44c94e104a145157364578951c2888ede2040562'},
 'tests_and_target_repos/a-code_c_ffi_bodyless_gate/b20g_realloc_success_result_use_clean/build.rs': {'adapted_sha256': '1728fccb7e75b5bb78307fee862af65d00f52fabe36ac5c1d6d374f877225f1b',
                                                                                                      'kind': 'direct_cc_bitcode',
                                                                                                      'sha256': '7a289d1cb4ade2409a5c10dc44c94e104a145157364578951c2888ede2040562'},
 'tests_and_target_repos/a-code_c_ffi_bodyless_gate/b20h_realloc_repeated_result_check/build.rs': {'adapted_sha256': '1728fccb7e75b5bb78307fee862af65d00f52fabe36ac5c1d6d374f877225f1b',
                                                                                                   'kind': 'direct_cc_bitcode',
                                                                                                   'sha256': '7a289d1cb4ade2409a5c10dc44c94e104a145157364578951c2888ede2040562'},
 'tests_and_target_repos/a-code_c_ffi_bodyless_gate/b20j_second_realloc_chain_partial/build.rs': {'adapted_sha256': '1728fccb7e75b5bb78307fee862af65d00f52fabe36ac5c1d6d374f877225f1b',
                                                                                                  'kind': 'direct_cc_bitcode',
                                                                                                  'sha256': '7a289d1cb4ade2409a5c10dc44c94e104a145157364578951c2888ede2040562'},
 'tests_and_target_repos/a-code_c_ffi_bodyless_gate/b27_body_present_reader_after_free/build.rs': {'adapted_sha256': '1728fccb7e75b5bb78307fee862af65d00f52fabe36ac5c1d6d374f877225f1b',
                                                                                                   'kind': 'direct_cc_bitcode',
                                                                                                   'sha256': '7a289d1cb4ade2409a5c10dc44c94e104a145157364578951c2888ede2040562'},
 'tests_and_target_repos/a-code_c_ffi_bodyless_gate/b28_body_present_writer_after_free/build.rs': {'adapted_sha256': '1728fccb7e75b5bb78307fee862af65d00f52fabe36ac5c1d6d374f877225f1b',
                                                                                                   'kind': 'direct_cc_bitcode',
                                                                                                   'sha256': '7a289d1cb4ade2409a5c10dc44c94e104a145157364578951c2888ede2040562'},
 'tests_and_target_repos/a-code_c_ffi_bodyless_gate/b33_calloc_wrapper_free_clean/build.rs': {'adapted_sha256': '1728fccb7e75b5bb78307fee862af65d00f52fabe36ac5c1d6d374f877225f1b',
                                                                                              'kind': 'direct_cc_bitcode',
                                                                                              'sha256': '7a289d1cb4ade2409a5c10dc44c94e104a145157364578951c2888ede2040562'},
 'tests_and_target_repos/a-code_c_ffi_bodyless_gate/b50_body_present_memmove_control/build.rs': {'adapted_sha256': '52a2d64778bc6147936adab382111fb9317cecd501e4d631ef94ecbd1b19d901',
                                                                                                 'kind': 'direct_cc_bitcode',
                                                                                                 'sha256': 'c5c5c7fe1d5907e5867422b81a6467ef89c5f42e05ebe34f449ade0d13e4c8b6'},
 'tests_and_target_repos/a-code_c_ffi_bodyless_gate/b60_body_present_memmove_return_control/build.rs': {'adapted_sha256': 'ff84a8ba59adbf956d70e76cbf861141de71141a5b52a4e6a19587db5189de6a',
                                                                                                        'kind': 'direct_cc_bitcode',
                                                                                                        'sha256': '84bf6f41e983801fdefbc43f3124c54401fae0144fc2a75a3a8833d695933e67'},
 'tests_and_target_repos/a-code_c_ffi_bodyless_gate/b63_formal_nocapture/build.rs': {'adapted_sha256': 'd6998243a4ccb8bf3e9e12b0230de99c36a4af5d30d6a18e6ed466f29d75b04c',
                                                                                     'kind': 'absolute_clang_bitcode',
                                                                                     'sha256': 'ebd1c427b3276554e26984be20b1cfbd9a3b30d555f653e025ddba653b4569af'},
 'tests_and_target_repos/a-code_c_ffi_bodyless_gate/b65_aliased_formal_nocapture/build.rs': {'adapted_sha256': 'd6998243a4ccb8bf3e9e12b0230de99c36a4af5d30d6a18e6ed466f29d75b04c',
                                                                                             'kind': 'absolute_clang_bitcode',
                                                                                             'sha256': 'ebd1c427b3276554e26984be20b1cfbd9a3b30d555f653e025ddba653b4569af'},
 'tests_and_target_repos/a-code_c_ffi_bodyless_gate/b67_represented_body_suppression/build.rs': {'adapted_sha256': '506c28f420e591e6761b8da6245ede38760d7c954998f5ae070bd7db2cc98529',
                                                                                                 'kind': 'absolute_clang_bitcode',
                                                                                                 'sha256': '03c816fe5534c5ea8600ee2bac6b59df7079d6e3a67f6d1ff500b9cb6a26a32f'},
 'tests_and_target_repos/a-code_c_ffi_bodyless_gate/b68_unresolved_no_attributes/build.rs': {'adapted_sha256': 'd6998243a4ccb8bf3e9e12b0230de99c36a4af5d30d6a18e6ed466f29d75b04c',
                                                                                             'kind': 'absolute_clang_bitcode',
                                                                                             'sha256': 'ebd1c427b3276554e26984be20b1cfbd9a3b30d555f653e025ddba653b4569af'},
 'tests_and_target_repos/a-code_c_ffi_bodyless_gate/b69_conjunction_unavailable_control/build.rs': {'adapted_sha256': 'd6998243a4ccb8bf3e9e12b0230de99c36a4af5d30d6a18e6ed466f29d75b04c',
                                                                                                    'kind': 'absolute_clang_bitcode',
                                                                                                    'sha256': 'ebd1c427b3276554e26984be20b1cfbd9a3b30d555f653e025ddba653b4569af'}}
BUILD_FIXES={
'direct_cc_bitcode':(b'Command::new("cc");',b'Command::new("clang-16");\n    cc.args(["-g", "-O0", "--save-temps=obj"]);'),
'absolute_clang_bitcode':(b'Command::new("/usr/bin/clang-14").args(["-c", "-O0"])',b'Command::new("/usr/bin/clang-16").args(["-c", "-g", "-O0", "--save-temps=obj"])'),
'missing_c_headers':(b'void print_e_free(char* s) {',b'#include <stdio.h>\n#include <stdlib.h>\n\nvoid print_e_free(char* s) {'),
}
FIELDS=['test_name','family','status','stage','exit_code','extern_replacements','bin_target','runner_started','raw_ml','raw_ub','raw_dangling','raw_am','foreign_trace','bitcode_count','has_build_script','review_required','input_integrity','wall_seconds','build_adaptations','build_adaptation_kind','external_fixture_runtime_body']
GIB=1024**3

def require(c,msg):
    if not c: raise RuntimeError(msg)
def sha(p):
    h=hashlib.sha256()
    with Path(p).open('rb') as f:
        for b in iter(lambda:f.read(1024*1024),b''): h.update(b)
    return h.hexdigest()
def dump(p,x): Path(p).write_text(json.dumps(x,indent=2,sort_keys=True)+'\n')
def git(root,*args): return sp.check_output(['git','-C',str(root),*args],text=True).strip()
def archive(root,paths,dest):
    with sp.Popen(['git','-C',str(root),'archive',REF,'--',*paths],stdout=sp.PIPE) as p:
        try: sp.run(['tar','-xf','-','-C',str(dest)],stdin=p.stdout,check=True)
        finally: p.stdout.close()
        require(p.wait()==0,'git archive failed')
def snapshot(root):
    out={}
    for p in sorted(root.rglob('*')):
        if p.is_symlink(): out[p.relative_to(root).as_posix()]={'symlink':os.readlink(p)}
        elif p.is_file(): out[p.relative_to(root).as_posix()]={'sha256':sha(p)}
    return out

def verify(root,expected):
    for rel,item in expected.items():
        p=root/rel
        if 'symlink' in item:
            if not p.is_symlink() or os.readlink(p)!=item['symlink']: return False
        elif p.is_symlink() or not p.is_file() or sha(p)!=item['sha256']: return False
    return True

def adapt_file(raw,expected_lines):
    matches=list(CANDIDATE.finditer(raw)); simple=list(SIMPLE.finditer(raw))
    lines=[raw.count(b'\n',0,m.start())+1 for m in matches]
    require(lines==expected_lines and len(matches)==len(simple),'Unexpected extern syntax or audit mismatch')
    # Reject item-level safety qualifiers and nested blocks. The audited pattern
    # is restricted to old-style C extern declarations, not extern functions.
    for m in simple:
        end=raw.find(b'}',m.end()); require(end>=0,'Unclosed extern block')
        body=raw[m.end():end]
        require(b'{' not in body and not re.search(rb'\b(?:safe|unsafe)\s+(?:fn|static)\b',body),'Extern block needs manual review')
    return SIMPLE.sub(rb'\1\2',raw)

def adapt_build(raw,plan):
    require(hashlib.sha256(raw).hexdigest()==plan['sha256'],'Build adaptation original hash mismatch')
    old,new=BUILD_FIXES[plan['kind']]
    require(raw.count(old)==1,'Build adaptation must match exactly once')
    adapted=raw.replace(old,new,1)
    require(hashlib.sha256(adapted).hexdigest()==plan['adapted_sha256'],'Build adaptation output hash mismatch')
    return adapted

def raw_diagnostics(stderr,rc):
    # Evidence flags only, no oracle-dependent labels or inferred DF/UAF split.
    headers=re.findall(r'^error: (.*)$',stderr,re.M)
    ml=sum(h.startswith('memory leaked:') for h in headers)
    ub=[h for h in headers if h.startswith('Undefined Behavior:')]
    dangling=sum(bool(re.search(r'has been freed|use.after.free',h,re.I)) for h in ub)
    am=sum(bool(re.search(r'which is (C|Rust) heap memory, using (?!\1)(C|Rust) heap deallocation operation',h)) for h in ub)
    started=bool(re.search(r'(?m)^\s*Running `[^\n]*cargo-miri runner ',stderr))
    unsupported=bool(re.search(r'(?mi)^error: (?:unsupported operation|unsupported foreign function|unsupported foreign item|.*(?:foreign function|foreign item).*not supported)',stderr))
    if rc==124: status='TIMEOUT'
    elif rc==137: status='KILLED'
    elif rc in (125,126,127): status='LAUNCH_FAILURE'
    elif rc==0 and started and not (ml or ub or unsupported): status='EXIT_ZERO'
    elif ml or ub: status='DIAGNOSTIC_REVIEW'
    elif unsupported: status='UNSUPPORTED_REVIEW'
    elif re.search(r'(?m)^error(?:\[E\d+\])?: (?:extern block cannot be declared unsafe|could not compile|failed to run custom build command)|^error\[E\d+\]:',stderr): status='COMPILE_OR_BUILD_FAILURE'
    elif not started: status='BUILD_OR_LAUNCH_FAILURE'
    else: status='EXECUTION_REVIEW'
    return dict(status=status,runner_started=int(started),raw_ml=ml,raw_ub=len(ub),raw_dangling=dangling,raw_am=am,foreign_trace=int('Foreign Error Trace' in stderr),review_required=int(status!='EXIT_ZERO'))

class Campaign:
    def __init__(self,a,run,cache): self.a=a; self.run=run; self.cache=cache
    def invoke(self,work,rel,out,label,args,network='none',limit=300,cache=True):
        cname='cqpl-mirilli-'+uuid.uuid4().hex[:20]
        cmd=['docker','run','--rm','--name',cname,'--pull','never','--network',network,'--log-driver','none','--user','0:0','--cap-drop','ALL','--cap-add','DAC_OVERRIDE','--security-opt','no-new-privileges','--mount',f'type=bind,source={work},target=/case','--workdir','/case/'+rel]
        if cache:
            for sub in ['cargo-home','cache','tmp']:
                cmd+=['--mount',f'type=bind,source={self.cache/sub},target=/work/{sub}']
            env={'CARGO_HOME':'/work/cargo-home','XDG_CACHE_HOME':'/work/cache','TMPDIR':'/work/tmp','CARGO_NET_OFFLINE':str(network=='none').lower(),'CARGO_TARGET_DIR':'/case/'+rel+'/target','CARGO_TERM_COLOR':'never','CARGO_BUILD_JOBS':'2'}
            for k,v in env.items(): cmd+=['--env',k+'='+v]
        cmd+=['--entrypoint','/usr/bin/timeout',IMAGE,'-k','10s',str(limit)+'s',*args]
        dump(out/(label+'.command.json'),cmd)
        start=time.monotonic(); host_timeout=False
        with (out/(label+'.stdout.log')).open('wb') as stdout,(out/(label+'.stderr.log')).open('wb') as stderr:
            try: rc=sp.run(cmd,stdout=stdout,stderr=stderr,timeout=limit+60).returncode
            except (sp.TimeoutExpired,KeyboardInterrupt) as e:
                sp.run(['docker','rm','-f',cname],stdout=sp.DEVNULL,stderr=sp.DEVNULL)
                if isinstance(e,KeyboardInterrupt): raise
                rc=124; host_timeout=True
        (out/(label+'.exit_code.txt')).write_text(str(rc)+'\n')
        dump(out/(label+'.runtime.json'),{'wall_seconds':time.monotonic()-start,'host_timeout':host_timeout})
        return rc
    def cleanup(self,work,out):
        # Only the disposable per-case snapshot is mounted. No cache or host repo.
        require(work.parent==self.a.workspace.resolve() and work.name.startswith('case-'),'Unsafe cleanup path')
        rc=self.invoke(work,'',out,'cleanup',['/usr/bin/find','/case','-mindepth','1','-delete'],limit=120,cache=False)
        if rc==0: work.rmdir()
        else: raise RuntimeError(f'Cleanup failed: {work}; stop before filling disk')
    def one(self,name):
        out=self.run/'cases'/name; out.mkdir(parents=True)
        work=Path(tempfile.mkdtemp(prefix='case-',dir=self.a.workspace)); (out/'workspace.txt').write_text(str(work)+'\n')
        rel='tests_and_target_repos/'+name; proj=work/rel
        row=dict.fromkeys(FIELDS,''); row.update(test_name=name,family=name.split('/')[0],extern_replacements=0,build_adaptations=0,build_adaptation_kind='',external_fixture_runtime_body=0,review_required=1,input_integrity='NOT_CHECKED'); start=time.monotonic(); expected=None
        def finish(status,stage,rc=''):
            if expected is not None:
                ok=verify(work,expected); row['input_integrity']='OK' if ok else 'CHANGED'
                if not ok: status='INPUT_CHANGED'; stage='integrity'; row['review_required']=1
            row.update(status=status,stage=stage,exit_code=rc,wall_seconds=f'{time.monotonic()-start:.3f}')
            return row
        try:
            archive(self.a.root,[rel,FIXTURE],work)
            original=snapshot(work); dump(out/'input_original.json',original)
            with tarfile.open(out/'input_original.tar.gz','w:gz') as t: t.add(work/rel,arcname=rel); t.add(work/FIXTURE,arcname=FIXTURE)
            expected=original
            if not (proj/'Cargo.toml').is_file(): return finish('INPUT_FAILURE','manifest')
            if not (proj/'Cargo.lock').is_file(): return finish('MISSING_LOCKFILE','lock')
            row['has_build_script']=int((proj/'build.rs').is_file())
            # Predeclared syntax and build integration adaptations only.
            # No changes to fixture bodies, Cargo manifests, dependencies or analysis flags.
            edits=[]; patches=[]
            for f in sorted(proj.rglob('*.rs')):
                path=f.relative_to(work).as_posix(); raw=f.read_bytes(); lines=PLAN.get(path,[])
                if not lines and not CANDIDATE.search(raw): continue
                manifest=next((d/'Cargo.toml' for d in [f.parent,*f.parents] if (d/'Cargo.toml').is_file()),None)
                require(manifest is not None and re.search(r'(?m)^\s*edition\s*=\s*"(?:2015|2018|2021)"\s*$',manifest.read_text()),'Unsupported edition for extern adaptation')
                new=adapt_file(raw,lines); edits.append((f,new)); row['extern_replacements']+=len(lines)
                patches.extend(difflib.unified_diff(raw.decode().splitlines(True),new.decode().splitlines(True),fromfile='original/'+path,tofile='adapted/'+path))
            require(row['extern_replacements']==sum(len(v) for p,v in PLAN.items() if p.startswith(rel+'/')),'Missing audited source file')
            for path,plan in BUILD_PLAN.items():
                if not path.startswith(rel+'/'): continue
                f=work/path
                raw=f.read_bytes(); new=adapt_build(raw,plan)
                edits.append((f,new))
                row['build_adaptations']+=1
                row['build_adaptation_kind']=plan['kind']
                if plan['kind']=='absolute_clang_bitcode' and b'cqpl/fixtures/ene1_external_library/implementation.c' in raw:
                    row['external_fixture_runtime_body']=1
                patches.extend(difflib.unified_diff(raw.decode().splitlines(True),new.decode().splitlines(True),fromfile='original/'+path,tofile='adapted/'+path))
            for f,new in edits: f.write_bytes(new)
            (out/'compatibility.patch').write_text(''.join(patches))
            expected=snapshot(work); dump(out/'input_adapted.json',expected)
            if edits:
                with tarfile.open(out/'input_adapted.tar.gz','w:gz') as t: t.add(proj,arcname=rel); t.add(work/FIXTURE,arcname=FIXTURE)
            shutil.copyfile(proj/'Cargo.lock',out/'Cargo.lock.original')
            # Prefer existing locked cache, use the network ONLY to fetch missing dependencies.
            rc=self.invoke(work,rel,out,'fetch_offline',['cargo','+mirilli','fetch','--locked','--offline'],limit=600)
            if rc and not self.a.offline_only:
                rc=self.invoke(work,rel,out,'fetch_network',['cargo','+mirilli','fetch','--locked'],network='bridge',limit=600)
            if rc: return finish('TIMEOUT' if rc==124 else 'DEPENDENCY_FAILURE','fetch',rc)
            if not verify(work,expected): return finish('INPUT_CHANGED','fetch',rc)
            rc=self.invoke(work,rel,out,'metadata',['cargo','+mirilli','metadata','--format-version','1','--no-deps','--locked','--offline'])
            if rc: return finish('TIMEOUT' if rc==124 else 'METADATA_FAILURE','metadata',rc)
            meta=json.loads((out/'metadata.stdout.log').read_text()); bins=[t['name'] for p in meta['packages'] if p['manifest_path']=='/case/'+rel+'/Cargo.toml' for t in p['targets'] if 'bin' in t['kind']]
            dump(out/'binary_targets.json',bins)
            if len(bins)!=1: return finish('TARGET_REVIEW_REQUIRED','metadata',0)
            row['bin_target']=bins[0]
            rc=self.invoke(work,rel,out,'preflight',['/bin/bash','-ec','id; grep "^CapEff:" /proc/self/status; printf "MIRIFLAGS=%s\\nCC=%s\\n" "${MIRIFLAGS-}" "$CC"; for d in "$PWD" "$CARGO_HOME" "$XDG_CACHE_HOME" "$TMPDIR"; do p=$(mktemp -d "$d/.cqpl-write.XXXXXX"); rmdir "$p"; done; mkdir -p "$CARGO_TARGET_DIR"'],limit=60)
            if rc: return finish('INFRASTRUCTURE_FAILURE','preflight',rc)
            rc=self.invoke(work,rel,out,'mirilli',['cargo','+mirilli','miri','run','--locked','--offline','--bin',bins[0]],limit=300)
            evidence=raw_diagnostics((out/'mirilli.stderr.log').read_text(errors='replace'),rc); row.update(evidence)
            # Record generated bitcode without keeping heavy target directories.
            bcs=[]; bcdir=out/'bitcode'; bcdir.mkdir()
            for i,p in enumerate(sorted(proj.rglob('*.bc'))):
                if p.is_file() and not p.is_symlink():
                    dest=bcdir/(f'{i:04d}.bc'); shutil.copyfile(p,dest)
                    bcs.append({'source':p.relative_to(work).as_posix(),'artifact':dest.name,'sha256':sha(dest),'size':dest.stat().st_size})
            dump(out/'bitcode_inventory.json',bcs); row['bitcode_count']=len(bcs)
            status=evidence['status']
            if row['build_adaptations'] and not bcs and status in ('EXIT_ZERO','DIAGNOSTIC_REVIEW','UNSUPPORTED_REVIEW'):
                dump(out/'unvalidated_diagnostics.json',evidence)
                status='BITCODE_PREPARATION_FAILURE'
                row['review_required']=1
            return finish(status,'mirilli',rc)
        except (RuntimeError,ValueError,OSError,sp.CalledProcessError) as e:
            (out/'runner_error.txt').write_text(str(e)+'\n'); return finish('RUNNER_OR_INPUT_REVIEW','runner')
        finally:
            dump(out/'result.json',row)
            self.cleanup(work,out)

def main():
    p=argparse.ArgumentParser(description=__doc__); p.add_argument('--base',type=Path,default=BASE); p.add_argument('--root',type=Path,default=ROOT); p.add_argument('--rq1',type=Path,default=RQ1); p.add_argument('--workspace',type=Path,default=Path('/mnt/dara')); p.add_argument('--offline-only',action='store_true'); p.add_argument('--pilot',action='store_true',help='Run only the 27 build-integration candidates; never mix with the final cohort'); a=p.parse_args()
    a.base=a.base.resolve(); a.root=a.root.resolve(); a.workspace=a.workspace.resolve(); oracle=a.root/'cqpl/artifact/RQ1_ORACLE_175.csv'
    require(os.getuid()!=0,'Run as normal Docker-enabled user')
    require(os.path.ismount(a.workspace),'Workspace must be a mounted filesystem')
    require(sha(oracle)==ORACLE_SHA and sha(a.rq1)==RQ1_SHA,'Oracle or CQPL results changed')
    tracked=['tests_and_target_repos','cqpl/artifact/RQ1_ORACLE_175.csv',FIXTURE]
    require(not git(a.root,'diff','--name-only',REF,'HEAD','--',*tracked) and not git(a.root,'status','--porcelain','--',*tracked),'Frozen benchmark changed')
    names=sorted(r['test_name'] for r in csv.DictReader(oracle.open()))
    require(len(names)==len(set(names))==175 and Counter(n.split('/')[0] for n in names)==Counter(FAMILIES),'Wrong cohort')
    require(all(not Path(n).is_absolute() and '..' not in Path(n).parts for n in names),'Unsafe project path')
    require(len(PLAN)==84 and sum(map(len,PLAN.values()))==87,'Wrong audit plan')
    for path,lines in PLAN.items():
        require(sum(path.startswith('tests_and_target_repos/'+n+'/') for n in names)==1,'Audit path outside cohort or nested ambiguity')
        raw=sp.check_output(['git','-C',str(a.root),'show',REF+':'+path])
        try: adapt_file(raw,lines)
        except RuntimeError as e: raise RuntimeError(f'{path}: {e}') from e
    require(len(BUILD_PLAN)==27 and Counter(p['kind'] for p in BUILD_PLAN.values())==Counter({'direct_cc_bitcode':20,'absolute_clang_bitcode':5,'missing_c_headers':2}),'Wrong build plan')
    for path,plan in BUILD_PLAN.items():
        require(sum(path.startswith('tests_and_target_repos/'+n+'/') for n in names)==1,'Build plan outside cohort')
        adapt_build(sp.check_output(['git','-C',str(a.root),'show',REF+':'+path]),plan)
    require((a.base/'metadata/DOCKER_IMAGE_ID.txt').read_text().strip()==IMAGE,'Wrong image pointer')
    require(sp.check_output(['docker','image','inspect',IMAGE,'--format','{{.Id}}'],text=True).strip()==IMAGE,'Image not available')
    cache=Path((a.base/'metadata/SMOKE_V2_WORKSPACE.txt').read_text().strip()).resolve()
    require(cache.parent==a.workspace and all((cache/x).is_dir() for x in ['cargo-home/registry','cache/miri','tmp']),'Missing verified cache')
    full_names=names.copy()
    if a.pilot:
        names=[n for n in names if any(path.startswith('tests_and_target_repos/'+n+'/') for path in BUILD_PLAN)]
        require(len(names)==27,'Wrong pilot cohort')
    expected_extern=sum(len(lines) for path,lines in PLAN.items() if any(path.startswith('tests_and_target_repos/'+n+'/') for n in names))
    suffix='_pilot27_build_v2' if a.pilot else '_all175_v2'
    pointer='LATEST_BUILD_PILOT_V2_RUN.txt' if a.pilot else 'LATEST_FULL_V2_RUN.txt'
    run=a.base/'runs'/(datetime.now().strftime('%Y%m%d_%H%M%S_%f')+suffix); run.mkdir(parents=True)
    (a.base/'metadata'/pointer).write_text(str(run)+'\n')
    shutil.copyfile(oracle,run/'oracle.csv'); shutil.copyfile(a.rq1,run/'RQ1_REFERENCE.tsv'); shutil.copyfile(__file__,run/'runner.py')
    (run/'full_cohort.txt').write_text('\n'.join(full_names)+'\n')
    (run/'cohort.txt').write_text('\n'.join(names)+'\n'); (run/'extern_audit_plan.txt').write_text(AUDITED_LINES+'\n')
    dump(run/'BUILD_ADAPTATION_PLAN.json',BUILD_PLAN)
    dump(run/'provenance.json',{'image_id':IMAGE,'reference_commit':REF,'git_head':git(a.root,'rev-parse','HEAD'),'oracle_sha256':ORACLE_SHA,'rq1_sha256':RQ1_SHA,'runner_sha256':sha(run/'runner.py'),'artifact_doi':'10.5281/zenodo.14867373','cache':str(cache),'memory_and_borrowing':'original default, no MIRIFLAGS added','invocation':'cargo +mirilli miri run --locked --offline --bin TARGET, no additional program args','timeouts_seconds':{'fetch':600,'metadata':300,'analysis_including_build':300},'network':'locked dependency fetch only','compatibility':'87 audited unsafe extern C tokens removed; 20 direct cc invocations emit bitcode using clang-16, 5 absolute clang-14 invocations use clang-16 and emit bitcode, 2 C source files receive missing stdio/stdlib headers; exact hash-guarded edits in BUILD_ADAPTATION_PLAN.json','bitcode':'original automatic discovery of bitcode for sources actually compiled by original build scripts; four cases compile the existing external fixture implementation for dynamic interpretation (availability and actual use require validation); no synthetic bodies or native program execution','offline_only':a.offline_only,'mode':'pilot27' if a.pilot else 'full175','cohort':dict(Counter(n.split('/')[0] for n in names))})
    print('RUN:',run,flush=True); campaign=Campaign(a,run,cache); rows=[]
    with (run/'results.tsv').open('w',newline='') as f:
        w=csv.DictWriter(f,fieldnames=FIELDS,delimiter='\t'); w.writeheader(); f.flush()
        for i,n in enumerate(names,1):
            require(shutil.disk_usage('/').free>=3*GIB and shutil.disk_usage(a.workspace).free>=5*GIB and shutil.disk_usage(a.base).free>=2*GIB,'Storage guard: campaign stopped')
            row=campaign.one(n); rows.append(row); w.writerow(row); f.flush()
            print(f'[{i}/{len(names)}] {n}: {row["status"]} rc={row["exit_code"]} extern={row["extern_replacements"]} bc={row["bitcode_count"]}',flush=True)
    require(len(rows)==len(names),'Incomplete campaign')
    require(sha(oracle)==ORACLE_SHA and sha(a.rq1)==RQ1_SHA and not git(a.root,'status','--porcelain','--',*tracked),'Reference changed during campaign')
    summary={s:dict(Counter(r['status'] for r in rows if s=='ALL' or r['family']==s)) for s in ['ALL',*FAMILIES]}; dump(run/'STATUS_SUMMARY.json',summary)
    dump(run/'RUN_VALIDATION.json',{'rows':len(rows),'unique_projects':len(set(r['test_name'] for r in rows)),'extern_replacements':sum(r['extern_replacements'] for r in rows),'inputs_verified':sum(r['input_integrity']=='OK' for r in rows),'all_selected_projects_attempted':True,'all_projects_attempted':not a.pilot,'mode':'pilot27' if a.pilot else 'full175','metrics_finalized':False})
    require(sum(r['build_adaptations'] for r in rows)==27,'Build adaptation coverage mismatch')
    require(sum(r['external_fixture_runtime_body'] for r in rows)==4,'External fixture scope mismatch')
    validation=json.loads((run/'RUN_VALIDATION.json').read_text())
    validation.update(build_adaptations=sum(r['build_adaptations'] for r in rows),external_fixture_runtime_body=sum(r['external_fixture_runtime_body'] for r in rows),build_adapted_with_bitcode=sum(bool(r['bitcode_count']) for r in rows if r['build_adaptations']))
    validation.update(expected_extern_replacements=expected_extern,missing_bitcode=[r['test_name'] for r in rows if r['build_adaptations'] and not r['bitcode_count']],input_integrity_failures=[r['test_name'] for r in rows if r['input_integrity']!='OK'])
    dump(run/'RUN_VALIDATION.json',validation)
    print(json.dumps(summary,indent=2)); print('RESULTS:',run)
    require(validation['extern_replacements']==expected_extern,'Extern adaptation coverage mismatch')
    require(validation['inputs_verified']==len(names),'Input integrity failure; inspect run')
if __name__=='__main__': main()
