/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11c095, "ax"
    .globl f_sub_11c095
f_sub_11c095:
    .globl a_11c095
a_11c095:
    endbr64
a_11c099:
    test rdi, rdi
a_11c09c:
    .byte 0x74
    .byte (a_11c0a4 - . - 1) & 0xff
a_11c09e:
    jmp qword ptr [rip + d_18a690]
a_11c0a4:
    ret
