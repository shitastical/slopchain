/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_129aab, "ax"
    .globl f_sub_129aab
f_sub_129aab:
    .globl a_129aab
a_129aab:
    endbr64
a_129aaf:
    call a_129a94
a_129ab4:
    mov r8, rax
a_129ab7:
    xor eax, eax
a_129ab9:
    cmp r8, rsi
a_129abc:
    .byte 0x76
    .byte (a_129ac9 - . - 1) & 0xff
a_129abe:
    mov rax, qword ptr [rdi + 0x10]
a_129ac2:
    mov rax, qword ptr [rax + rsi*8]
a_129ac6:
    mov rax, qword ptr [rax]
a_129ac9:
    ret
