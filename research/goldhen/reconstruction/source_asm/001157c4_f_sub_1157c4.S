/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1157c4, "ax"
    .globl f_sub_1157c4
f_sub_1157c4:
    .globl a_1157c4
a_1157c4:
    endbr64
a_1157c8:
    push rbp
a_1157c9:
    sub rsp, 0x100
a_1157d0:
    mov rbp, rsp
a_1157d3:
    mov rdi, rbp
a_1157d6:
    call a_114866
a_1157db:
    mov rdi, rbp
a_1157de:
    call qword ptr [rip + d_18a888]
a_1157e4:
    add rsp, 0x100
a_1157eb:
    pop rbp
a_1157ec:
    ret
