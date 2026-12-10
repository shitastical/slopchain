/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11d374, "ax"
    .globl f_get_width
f_get_width:
    .globl a_11d374
a_11d374:
    endbr64
a_11d378:
    mov rsi, qword ptr [rdi + 0x38]
a_11d37c:
    lea rcx, [rip + d_185569]
a_11d383:
    mov rdx, qword ptr [rdi]
a_11d386:
    mov rdi, qword ptr [rip + d_18a9c0]
a_11d38d:
    jmp a_138d61
