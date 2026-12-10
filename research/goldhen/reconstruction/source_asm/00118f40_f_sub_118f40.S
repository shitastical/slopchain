/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_118f40, "ax"
    .globl f_sub_118f40
f_sub_118f40:
    .globl a_118f40
a_118f40:
    endbr64
a_118f44:
    push rbx
a_118f45:
    mov rbx, rdi
a_118f48:
    call a_118e3c
a_118f4d:
    mov rsi, qword ptr [rbx + 0x10]
a_118f51:
    mov rdi, qword ptr [rbx + 8]
a_118f55:
    pop rbx
a_118f56:
    jmp qword ptr [rip + d_18a8f0]
