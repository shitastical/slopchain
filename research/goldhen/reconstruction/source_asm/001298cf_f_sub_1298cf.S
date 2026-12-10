/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1298cf, "ax"
    .globl f_sub_1298cf
f_sub_1298cf:
    .globl a_1298cf
a_1298cf:
    push rbp
a_1298d0:
    mov rbp, rdi
a_1298d3:
    mov rdi, qword ptr [rdi]
a_1298d6:
    call a_129788
a_1298db:
    mov rdi, qword ptr [rbp + 8]
a_1298df:
    call a_129788
a_1298e4:
    mov rdi, rbp
a_1298e7:
    pop rbp
a_1298e8:
    jmp qword ptr [rip + d_18a690]
