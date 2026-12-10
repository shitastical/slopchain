/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1291d2, "ax"
    .globl f_sub_1291d2
f_sub_1291d2:
    .globl a_1291d2
a_1291d2:
    mov al, byte ptr [rsi]
a_1291d4:
    test al, al
a_1291d6:
    .byte 0x74
    .byte (a_1291e3 - . - 1) & 0xff
a_1291d8:
    inc rsi
a_1291db:
    cmp al, dil
a_1291de:
    .byte 0x75
    .byte (a_1291d2 - . - 1) & 0xff
a_1291e0:
    mov al, 1
a_1291e2:
    ret
a_1291e3:
    ret
