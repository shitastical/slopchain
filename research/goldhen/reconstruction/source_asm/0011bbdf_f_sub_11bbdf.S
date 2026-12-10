/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11bbdf, "ax"
    .globl f_sub_11bbdf
f_sub_11bbdf:
    .globl a_11bbdf
a_11bbdf:
    endbr64
a_11bbe3:
    xor edx, edx
a_11bbe5:
    xor eax, eax
a_11bbe7:
    lea r8, [rip + d_182dc8]
a_11bbee:
    cmp esi, edx
a_11bbf0:
    .byte 0x76
    .byte (a_11bc07 - . - 1) & 0xff
a_11bbf2:
    mov cl, byte ptr [rdi + rdx]
a_11bbf5:
    inc rdx
a_11bbf8:
    xor ecx, eax
a_11bbfa:
    shr rax, 8
a_11bbfe:
    movzx ecx, cl
a_11bc01:
    xor rax, qword ptr [r8 + rcx*8]
a_11bc05:
    .byte 0xeb
    .byte (a_11bbee - . - 1) & 0xff
a_11bc07:
    ret
