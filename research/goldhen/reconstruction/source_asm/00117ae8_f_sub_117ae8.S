/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_117ae8, "ax"
    .globl f_sub_117ae8
f_sub_117ae8:
    .globl a_117ae8
a_117ae8:
    push r13
a_117aea:
    push r12
a_117aec:
    mov r12, rsi
a_117aef:
    push rbp
a_117af0:
    push rbx
a_117af1:
    push rcx
a_117af2:
    mov esi, dword ptr [rdi + 0x10]
a_117af5:
    mov rbp, rdx
a_117af8:
    mov ecx, 0xa
a_117afd:
    mov r13, rdi
a_117b00:
    mov eax, esi
a_117b02:
    cdq
a_117b03:
    idiv ecx
a_117b05:
    test edx, edx
a_117b07:
    .byte 0x75
    .byte (a_117b21 - . - 1) & 0xff
a_117b09:
    add esi, 0xa
a_117b0c:
    mov rdi, qword ptr [rdi + 8]
a_117b10:
    movsxd rsi, esi
a_117b13:
    shl rsi, 4
a_117b17:
    call qword ptr [rip + d_18a680]
a_117b1d:
    mov qword ptr [r13 + 8], rax
a_117b21:
    movsxd rbx, dword ptr [r13 + 0x10]
a_117b25:
    mov rdi, r12
a_117b28:
    lea eax, [rbx + 1]
a_117b2b:
    shl rbx, 4
a_117b2f:
    mov dword ptr [r13 + 0x10], eax
a_117b33:
    add rbx, qword ptr [r13 + 8]
a_117b37:
    mov r13, qword ptr [rip + d_18a698]
a_117b3e:
    call qword ptr [rip + d_18a628]
a_117b44:
    lea rdi, [rax + 1]
a_117b48:
    call r13
a_117b4b:
    mov r13, qword ptr [rip + d_18a698]
a_117b52:
    mov rdi, rbp
a_117b55:
    mov qword ptr [rbx], rax
a_117b58:
    call qword ptr [rip + d_18a628]
a_117b5e:
    lea rdi, [rax + 1]
a_117b62:
    call r13
a_117b65:
    mov rdi, qword ptr [rbx]
a_117b68:
    mov rsi, r12
a_117b6b:
    mov qword ptr [rbx + 8], rax
a_117b6f:
    call qword ptr [rip + d_18a620]
a_117b75:
    mov rdi, qword ptr [rbx + 8]
a_117b79:
    mov rsi, rbp
a_117b7c:
    pop rax
a_117b7d:
    pop rbx
a_117b7e:
    pop rbp
a_117b7f:
    pop r12
a_117b81:
    pop r13
a_117b83:
    jmp qword ptr [rip + d_18a620]
