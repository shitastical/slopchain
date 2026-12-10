/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_117bb9, "ax"
    .globl f_sub_117bb9
f_sub_117bb9:
    .globl a_117bb9
a_117bb9:
    endbr64
a_117bbd:
    push r14
a_117bbf:
    push r13
a_117bc1:
    xor r13d, r13d
a_117bc4:
    push r12
a_117bc6:
    push rbp
a_117bc7:
    mov rbp, rdi
a_117bca:
    push rbx
a_117bcb:
    cmp dword ptr [rbp + 8], r13d
a_117bcf:
    mov rdi, qword ptr [rbp]
a_117bd3:
    .byte 0x7e
    .byte (a_117c22 - . - 1) & 0xff
a_117bd5:
    imul rax, r13, 0x18
a_117bd9:
    xor r14d, r14d
a_117bdc:
    lea rbx, [rdi + rax]
a_117be0:
    cmp dword ptr [rbx + 0x10], r14d
a_117be4:
    mov rdi, qword ptr [rbx + 8]
a_117be8:
    mov rax, qword ptr [rip + d_18a690]
a_117bef:
    .byte 0x7e
    .byte (a_117c12 - . - 1) & 0xff
a_117bf1:
    mov rdx, r14
a_117bf4:
    inc r14
a_117bf7:
    shl rdx, 4
a_117bfb:
    lea r12, [rdi + rdx]
a_117bff:
    mov rdi, qword ptr [r12]
a_117c03:
    call rax
a_117c05:
    mov rdi, qword ptr [r12 + 8]
a_117c0a:
    call qword ptr [rip + d_18a690]
a_117c10:
    .byte 0xeb
    .byte (a_117be0 - . - 1) & 0xff
a_117c12:
    call rax
a_117c14:
    mov rdi, qword ptr [rbx]
a_117c17:
    inc r13
a_117c1a:
    call qword ptr [rip + d_18a690]
a_117c20:
    .byte 0xeb
    .byte (a_117bcb - . - 1) & 0xff
a_117c22:
    call qword ptr [rip + d_18a690]
a_117c28:
    pop rbx
a_117c29:
    mov rdi, rbp
a_117c2c:
    pop rbp
a_117c2d:
    pop r12
a_117c2f:
    pop r13
a_117c31:
    pop r14
a_117c33:
    jmp qword ptr [rip + d_18a690]
