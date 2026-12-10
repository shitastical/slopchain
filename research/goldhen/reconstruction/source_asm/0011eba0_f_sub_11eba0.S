/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11eba0, "ax"
    .globl f_sub_11eba0
f_sub_11eba0:
    .globl a_11eba0
a_11eba0:
    endbr64
a_11eba4:
    test rdi, rdi
a_11eba7:
    .byte 0x74
    .byte (a_11ebaf - . - 1) & 0xff
a_11eba9:
    jmp qword ptr [rip + d_18a3b8]
a_11ebaf:
    xor eax, eax
a_11ebb1:
    ret
