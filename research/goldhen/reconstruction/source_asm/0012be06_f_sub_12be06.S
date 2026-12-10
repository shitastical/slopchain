/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_12be06, "ax"
    .globl f_sub_12be06
f_sub_12be06:
    .globl a_12be06
a_12be06:
    mov rdx, qword ptr [rdi + 0x20]
a_12be0a:
    xor eax, eax
a_12be0c:
    test rdx, rdx
a_12be0f:
    .byte 0x74
    .byte (a_12be1c - . - 1) & 0xff
a_12be11:
    mov ecx, dword ptr [rdi]
a_12be13:
    lea eax, [rdx - 1]
a_12be16:
    and ecx, eax
a_12be18:
    sub edx, ecx
a_12be1a:
    and eax, edx
a_12be1c:
    ret
