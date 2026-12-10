/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_129aca, "ax"
    .globl f_sub_129aca
f_sub_129aca:
    .globl a_129aca
a_129aca:
    endbr64
a_129ace:
    call a_129a94
a_129ad3:
    mov r8, rax
a_129ad6:
    xor eax, eax
a_129ad8:
    cmp r8, rsi
a_129adb:
    .byte 0x76
    .byte (a_129ae9 - . - 1) & 0xff
a_129add:
    mov rax, qword ptr [rdi + 0x10]
a_129ae1:
    mov rax, qword ptr [rax + rsi*8]
a_129ae5:
    mov rax, qword ptr [rax + 8]
a_129ae9:
    ret
