/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_129a78, "ax"
    .globl f_cheat_sub_129a78
f_cheat_sub_129a78:
    .globl a_129a78
a_129a78:
    endbr64
a_129a7c:
    call a_129a61
a_129a81:
    mov r8, rax
a_129a84:
    xor eax, eax
a_129a86:
    cmp r8, rsi
a_129a89:
    .byte 0x76
    .byte (a_129a93 - . - 1) & 0xff
a_129a8b:
    mov rax, qword ptr [rdi + 0x18]
a_129a8f:
    mov rax, qword ptr [rax + rsi*8]
a_129a93:
    ret
