/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_129a94, "ax"
    .globl f_sub_129a94
f_sub_129a94:
    .globl a_129a94
a_129a94:
    endbr64
a_129a98:
    mov rdx, qword ptr [rdi + 0x10]
a_129a9c:
    xor eax, eax
a_129a9e:
    cmp qword ptr [rdx + rax*8], 0
a_129aa3:
    .byte 0x74
    .byte (a_129aaa - . - 1) & 0xff
a_129aa5:
    inc rax
a_129aa8:
    .byte 0xeb
    .byte (a_129a9e - . - 1) & 0xff
a_129aaa:
    ret
