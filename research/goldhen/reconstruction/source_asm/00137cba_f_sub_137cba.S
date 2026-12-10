/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_137cba, "ax"
    .globl f_sub_137cba
f_sub_137cba:
    .globl a_137cba
a_137cba:
    endbr64
a_137cbe:
    push r15
a_137cc0:
    push r14
a_137cc2:
    push r13
a_137cc4:
    push r12
a_137cc6:
    push rbp
a_137cc7:
    push rbx
a_137cc8:
    sub rsp, 0xd8
a_137ccf:
    test rdi, rdi
a_137cd2:
    mov qword ptr [rsp + 8], r8
a_137cd7:
    .byte 0x0f, 0x84
    .long a_137d98 - . - 4
a_137cdd:
    test rsi, rsi
a_137ce0:
    mov r13, rsi
a_137ce3:
    .byte 0x0f, 0x84
    .long a_137d98 - . - 4
a_137ce9:
    mov r12, rdi
a_137cec:
    lea rbp, [rsp + 0x60]
a_137cf1:
    xor esi, esi
a_137cf3:
    mov r15, rcx
a_137cf6:
    mov ebx, r9d
a_137cf9:
    mov rdi, rbp
a_137cfc:
    mov r14, rdx
a_137cff:
    mov edx, 0x70
a_137d04:
    call qword ptr [rip + d_18a650]
a_137d0a:
    xor edx, edx
a_137d0c:
    mov rsi, r12
a_137d0f:
    mov rdi, rbp
a_137d12:
    or r12d, 0xffffffff
a_137d16:
    call a_130c52
a_137d1b:
    test eax, eax
a_137d1d:
    .byte 0x74
    .byte (a_137d9e - . - 1) & 0xff
a_137d1f:
    lea rax, [rip + d_187b6c]
a_137d26:
    lea rdi, [rsp + 0x30]
a_137d2b:
    mov qword ptr [rsp + 0x18], rax
a_137d30:
    lea rax, [rip + d_188758]
a_137d37:
    mov qword ptr [rsp + 0x20], rax
a_137d3c:
    mov ecx, 0xc
a_137d41:
    xor eax, eax
a_137d43:
    mov r8, qword ptr [rsp + 8]
a_137d48:
    mov rdx, r14
a_137d4b:
    .byte 0xf3, 0xab
a_137d4d:
    mov rsi, r13
a_137d50:
    lea rax, [rsp + 0x18]
a_137d55:
    mov qword ptr [rsp + 0x48], r8
a_137d5a:
    mov rcx, r15
a_137d5d:
    lea r8, [rsp + 0x28]
a_137d62:
    mov rdi, rbp
a_137d65:
    mov qword ptr [rsp + 0x28], rax
a_137d6a:
    mov dword ptr [rsp + 0x30], 2
a_137d72:
    mov byte ptr [rsp + 0x40], 1
a_137d77:
    mov dword ptr [rsp + 0x50], ebx
a_137d7b:
    call a_136100
a_137d80:
    mov rdi, rbp
a_137d83:
    mov r12d, eax
a_137d86:
    call a_1309f9
a_137d8b:
    test eax, eax
a_137d8d:
    mov eax, 0xffffffe7
a_137d92:
    cmove r12d, eax
a_137d96:
    .byte 0xeb
    .byte (a_137d9e - . - 1) & 0xff
a_137d98:
    mov r12d, 0xffffffea
a_137d9e:
    add rsp, 0xd8
a_137da5:
    mov eax, r12d
a_137da8:
    pop rbx
a_137da9:
    pop rbp
a_137daa:
    pop r12
a_137dac:
    pop r13
a_137dae:
    pop r14
a_137db0:
    pop r15
a_137db2:
    ret
