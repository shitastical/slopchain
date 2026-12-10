/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_118f82, "ax"
    .globl f_sub_118f82
f_sub_118f82:
    .globl a_118f82
a_118f82:
    endbr64
a_118f86:
    mov edi, dword ptr [rip + d_189728]
a_118f8c:
    test edi, edi
a_118f8e:
    .byte 0x78
    .byte (a_118f96 - . - 1) & 0xff
a_118f90:
    jmp qword ptr [rip + d_18a770]
a_118f96:
    ret
