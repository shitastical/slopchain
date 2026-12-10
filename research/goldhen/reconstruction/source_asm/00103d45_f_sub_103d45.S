/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_103d45, "ax"
    .globl f_sub_103d45
f_sub_103d45:
    .globl a_103d45
a_103d45:
    endbr64
a_103d49:
    push r14
a_103d4b:
    push r13
a_103d4d:
    push r12
a_103d4f:
    push rbp
a_103d50:
    push rbx
a_103d51:
    mov r12d, 1
a_103d57:
    sub rsp, 0x10
a_103d5b:
    test rsi, rsi
a_103d5e:
    mov qword ptr [rsp + 8], 0
a_103d67:
    .byte 0x0f, 0x84
    .long a_103e06 - . - 4
a_103d6d:
    mov r13, qword ptr [rdi + 0x168]
a_103d74:
    mov rbp, rsi
a_103d77:
    mov rbx, rdx
a_103d7a:
    mov r14, rcx
a_103d7d:
    mov rdi, r13
a_103d80:
    call qword ptr [rip + 0x98b62]
a_103d86:
    mov rax, qword ptr [rbp]
a_103d8a:
    test rax, rax
a_103d8d:
    .byte 0x74
    .byte (a_103d96 - . - 1) & 0xff
a_103d8f:
    mov qword ptr [rsp + 8], rax
a_103d94:
    .byte 0xeb
    .byte (a_103dbc - . - 1) & 0xff
a_103d96:
    lea rcx, [rsp + 8]
a_103d9b:
    mov rdx, rbx
a_103d9e:
    mov rsi, r14
a_103da1:
    mov rdi, r13
a_103da4:
    call qword ptr [rip + 0x98b4e]
a_103daa:
    test eax, eax
a_103dac:
    mov r12d, eax
a_103daf:
    .byte 0x74
    .byte (a_103dbc - . - 1) & 0xff
a_103db1:
    mov rdi, r13
a_103db4:
    call qword ptr [rip + 0x98b26]
a_103dba:
    .byte 0xeb
    .byte (a_103e06 - . - 1) & 0xff
a_103dbc:
    mov rcx, qword ptr [rsp + 8]
a_103dc1:
    add rbx, 0x3fff
a_103dc8:
    and rbx, 0xffffffffffffc000
a_103dcf:
    push 0
a_103dd1:
    xor esi, esi
a_103dd3:
    push 7
a_103dd5:
    xor edx, edx
a_103dd7:
    mov r9d, 7
a_103ddd:
    lea r8, [rbx + rcx]
a_103de1:
    mov rdi, r13
a_103de4:
    call qword ptr [rip + 0x98b06]
a_103dea:
    mov rdi, r13
a_103ded:
    mov r12d, eax
a_103df0:
    call qword ptr [rip + 0x98aea]
a_103df6:
    test r12d, r12d
a_103df9:
    pop rsi
a_103dfa:
    pop rdi
a_103dfb:
    .byte 0x75
    .byte (a_103e06 - . - 1) & 0xff
a_103dfd:
    mov rax, qword ptr [rsp + 8]
a_103e02:
    mov qword ptr [rbp], rax
a_103e06:
    add rsp, 0x10
a_103e0a:
    mov eax, r12d
a_103e0d:
    pop rbx
a_103e0e:
    pop rbp
a_103e0f:
    pop r12
a_103e11:
    pop r13
a_103e13:
    pop r14
a_103e15:
    ret
