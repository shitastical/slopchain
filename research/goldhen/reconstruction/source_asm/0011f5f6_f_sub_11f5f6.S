/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11f5f6, "ax"
    .globl f_sub_11f5f6
f_sub_11f5f6:
a_11f5f6:
    endbr64
a_11f5fa:
    push rbx
a_11f5fb:
    mov rbx, rdi
a_11f5fe:
    call a_11f5bc
a_11f603:
    mov rsi, qword ptr [rbx + 0x10]
a_11f607:
    mov rdi, qword ptr [rbx + 8]
a_11f60b:
    pop rbx
a_11f60c:
    jmp qword ptr [rip + d_18a8f0]
