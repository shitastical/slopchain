/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_118ea8, "ax"
    .globl f_overlay_sub_118ea8
f_overlay_sub_118ea8:
    .globl a_118ea8
a_118ea8:
    endbr64
a_118eac:
    mov rax, rdi
a_118eaf:
    mov qword ptr [rdi + 8], 0
a_118eb7:
    mov qword ptr [rdi + 0x10], 0
a_118ebf:
    lea rsi, [rip + d_139168]
a_118ec6:
    mov qword ptr [rdi + 0x18], 0
a_118ece:
    mov ecx, 0xe
a_118ed3:
    mov qword ptr [rdi + 0x20], 0
a_118edb:
    lea rdi, [rdi + 0x28]
a_118edf:
    .byte 0xf3, 0xa4
a_118ee1:
    mov dword ptr [rax + 0x36], 0xe9
a_118ee8:
    mov byte ptr [rax + 0x3a], 0
a_118eec:
    mov dword ptr [rax], 0
a_118ef2:
    ret
