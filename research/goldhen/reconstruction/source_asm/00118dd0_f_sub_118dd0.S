/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_118dd0, "ax"
    .globl f_sub_118dd0
f_sub_118dd0:
    .globl a_118dd0
a_118dd0:
    endbr64
a_118dd4:
    mov eax, dword ptr [rdi]
a_118dd6:
    test eax, eax
a_118dd8:
    .byte 0x74
    .byte (a_118de3 - . - 1) & 0xff
a_118dda:
    dec eax
a_118ddc:
    .byte 0x75
    .byte (a_118de8 - . - 1) & 0xff
a_118dde:
    jmp a_118c68
a_118de3:
    jmp a_118b70
a_118de8:
    xor eax, eax
a_118dea:
    ret
