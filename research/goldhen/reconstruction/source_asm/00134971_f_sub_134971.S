/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_134971, "ax"
    .globl f_sub_134971
f_sub_134971:
    .globl a_134971
a_134971:
    endbr64
a_134975:
    push rax
a_134976:
    push 0
a_134978:
    push qword ptr [rsp + 0x18]
a_13497c:
    call a_1345c0
a_134981:
    add rsp, 0x18
a_134985:
    ret
