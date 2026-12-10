/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_125bb0, "ax"
    .globl f_sub_125bb0
f_sub_125bb0:
    .globl a_125bb0
a_125bb0:
    endbr64
a_125bb4:
    cmp byte ptr [rip + d_18aa67], 0
a_125bbb:
    .byte 0x74
    .byte (a_125bc6 - . - 1) & 0xff
a_125bbd:
    push rax
a_125bbe:
    call a_125b10
a_125bc3:
    pop rdx
a_125bc4:
    .byte 0xeb, 0xb8  # a_125b7e
a_125bc6:
    ret
