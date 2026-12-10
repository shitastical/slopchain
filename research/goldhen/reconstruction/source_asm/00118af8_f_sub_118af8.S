/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_118af8, "ax"
    .globl f_sub_118af8
f_sub_118af8:
    .globl a_118af8
a_118af8:
    endbr64
a_118afc:
    push rbp
a_118afd:
    push rbx
a_118afe:
    mov rbp, rsi
a_118b01:
    push rax
a_118b02:
    mov rbx, rdi
a_118b05:
    mov qword ptr [rdi + 0x2e], rdx
a_118b09:
    mov esi, 0xe
a_118b0e:
    mov rdi, rbp
a_118b11:
    mov edx, 7
a_118b16:
    call qword ptr [rip + d_18a900]
a_118b1c:
    pop rcx
a_118b1d:
    lea rsi, [rbx + 0x28]
a_118b21:
    mov rdi, rbp
a_118b24:
    pop rbx
a_118b25:
    pop rbp
a_118b26:
    mov edx, 0xe
a_118b2b:
    jmp qword ptr [rip + d_18a658]
