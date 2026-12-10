/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_12920b, "ax"
    .globl f_sub_12920b
f_sub_12920b:
    .globl a_12920b
a_12920b:
    movsx edi, dil
a_12920f:
    lea rsi, [rip + d_188e55]
a_129216:
    call a_1291d2
a_12921b:
    test al, al
a_12921d:
    .byte 0x75
    .byte (a_129228 - . - 1) & 0xff
a_12921f:
    lea rsi, [rip + d_188e5b]
a_129226:
    .byte 0xeb, 0xaa  # a_1291d2
a_129228:
    ret
