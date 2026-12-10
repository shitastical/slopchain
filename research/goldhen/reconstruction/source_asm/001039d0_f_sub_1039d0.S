/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1039d0, "ax"
    .globl f_sub_1039d0
f_sub_1039d0:
a_1039d0:
    endbr64
a_1039d4:
    mov rax, qword ptr [rip + 0x98dad]
a_1039db:
    mov rax, qword ptr [rax]
a_1039de:
    cmp dword ptr [rax + 0xb0], edi
a_1039e4:
    .byte 0x74
    .byte (a_1039ee - . - 1) & 0xff
a_1039e6:
    mov rax, qword ptr [rax]
a_1039e9:
    test rax, rax
a_1039ec:
    .byte 0x75
    .byte (a_1039de - . - 1) & 0xff
a_1039ee:
    ret
