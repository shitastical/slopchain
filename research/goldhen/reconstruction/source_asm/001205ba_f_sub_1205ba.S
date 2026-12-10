/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1205ba, "ax"
    .globl f_sub_1205ba
f_sub_1205ba:
    .globl a_1205ba
a_1205ba:
    endbr64
a_1205be:
    test rdi, rdi
a_1205c1:
    .byte 0x74
    .byte (a_1205cd - . - 1) & 0xff
a_1205c3:
    test rsi, rsi
a_1205c6:
    .byte 0x74
    .byte (a_1205cd - . - 1) & 0xff
a_1205c8:
    jmp a_1204ae
a_1205cd:
    mov eax, 1
a_1205d2:
    ret
