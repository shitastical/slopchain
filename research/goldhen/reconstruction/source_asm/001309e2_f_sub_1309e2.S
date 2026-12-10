/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1309e2, "ax"
    .globl f_sub_1309e2
f_sub_1309e2:
    .globl a_1309e2
a_1309e2:
    endbr64
a_1309e6:
    test rdi, rdi
a_1309e9:
    .byte 0x74
    .byte (a_1309f8 - . - 1) & 0xff
a_1309eb:
    mov edx, 0x70
a_1309f0:
    xor esi, esi
a_1309f2:
    jmp qword ptr [rip + d_18a650]
a_1309f8:
    ret
