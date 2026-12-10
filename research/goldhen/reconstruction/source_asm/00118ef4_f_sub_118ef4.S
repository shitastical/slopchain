/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_118ef4, "ax"
    .globl f_sub_118ef4
f_sub_118ef4:
    .globl a_118ef4
a_118ef4:
    endbr64
a_118ef8:
    mov rax, rdi
a_118efb:
    mov r8d, esi
a_118efe:
    mov qword ptr [rdi + 8], 0
a_118f06:
    lea rsi, [rip + d_139168]
a_118f0d:
    mov qword ptr [rdi + 0x10], 0
a_118f15:
    mov ecx, 0xe
a_118f1a:
    mov qword ptr [rdi + 0x18], 0
a_118f22:
    lea rdi, [rdi + 0x28]
a_118f26:
    mov qword ptr [rdi - 8], 0
a_118f2e:
    .byte 0xf3, 0xa4
a_118f30:
    mov dword ptr [rax + 0x36], 0xe9
a_118f37:
    mov byte ptr [rax + 0x3a], 0
a_118f3b:
    mov dword ptr [rax], r8d
a_118f3e:
    ret
