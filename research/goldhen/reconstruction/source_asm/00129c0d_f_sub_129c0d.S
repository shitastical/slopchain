/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_129c0d, "ax"
    .globl f_sub_129c0d
f_sub_129c0d:
    .globl a_129c0d
a_129c0d:
    test rdi, rdi
a_129c10:
    push r12
a_129c12:
    push rbx
a_129c13:
    mov r12, rdi
a_129c16:
    push rcx
a_129c17:
    .byte 0x74
    .byte (a_129c4b - . - 1) & 0xff
a_129c19:
    mov rax, qword ptr [rdi + 8]
a_129c1d:
    mov esi, 1
a_129c22:
    lea rdi, [rax + 1]
a_129c26:
    call qword ptr [rip + d_18a688]
a_129c2c:
    mov rdx, qword ptr [r12 + 8]
a_129c31:
    mov rdi, r12
a_129c34:
    mov rsi, rax
a_129c37:
    mov rbx, rax
a_129c3a:
    call a_129be9
a_129c3f:
    mov rax, qword ptr [r12 + 8]
a_129c44:
    mov r12, rbx
a_129c47:
    mov byte ptr [rbx + rax], 0
a_129c4b:
    pop rdx
a_129c4c:
    mov rax, r12
a_129c4f:
    pop rbx
a_129c50:
    pop r12
a_129c52:
    ret
