/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1206a6, "ax"
    .globl f_sub_1206a6
f_sub_1206a6:
    .globl a_1206a6
a_1206a6:
    endbr64
a_1206aa:
    test rdi, rdi
a_1206ad:
    .byte 0x74
    .byte (a_1206b8 - . - 1) & 0xff
a_1206af:
    movzx esi, sil
a_1206b3:
    jmp a_1205d4
a_1206b8:
    ret
