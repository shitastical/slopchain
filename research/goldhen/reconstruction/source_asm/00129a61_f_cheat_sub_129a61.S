/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_129a61, "ax"
    .globl f_cheat_sub_129a61
f_cheat_sub_129a61:
    .globl a_129a61
a_129a61:
    endbr64
a_129a65:
    mov rdx, qword ptr [rdi + 0x18]
a_129a69:
    xor eax, eax
a_129a6b:
    cmp qword ptr [rdx + rax*8], 0
a_129a70:
    .byte 0x74
    .byte (a_129a77 - . - 1) & 0xff
a_129a72:
    inc rax
a_129a75:
    .byte 0xeb
    .byte (a_129a6b - . - 1) & 0xff
a_129a77:
    ret
