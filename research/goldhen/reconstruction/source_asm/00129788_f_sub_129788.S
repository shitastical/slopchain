/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_129788, "ax"
    .globl f_sub_129788
f_sub_129788:
    .globl a_129788
a_129788:
    test rdi, rdi
a_12978b:
    .byte 0x74
    .byte (a_129793 - . - 1) & 0xff
a_12978d:
    jmp qword ptr [rip + d_18a690]
a_129793:
    ret
