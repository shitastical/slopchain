/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_190c34, "ax"
    .globl f_action_argument_directory_open
f_action_argument_directory_open:
a_190c34:
    endbr64
a_190c38:
    push r15
a_190c3a:
    push r14
a_190c3c:
    push r13
a_190c3e:
    push r12
a_190c40:
    push rbp
a_190c41:
    push rbx
a_190c42:
    sub rsp, 0x818
a_190c49:
    mov rdx, qword ptr [rdi + 0x538]
a_190c50:
    mov rbx, rdi
a_190c53:
    test rdx, rdx
a_190c56:
    .byte 0x0f, 0x84
    .long a_190d9c - . - 4
a_190c5c:
    mov r12, rsp
a_190c5f:
    mov rsi, rdi
a_190c62:
    mov rdi, r12
a_190c65:
    call a_18e614
a_190c6a:
    test eax, eax
a_190c6c:
    .byte 0x74
    .byte (a_190cb4 - . - 1) & 0xff
a_190c6e:
    lea rax, [rip + 0x32c7]
a_190c75:
    lea rbp, [rip + d_1933e4]
a_190c7c:
    mov r12, qword ptr [rax]
a_190c7f:
    lea rax, [rip + 0x33d6]
a_190c86:
    mov rdi, rbp
a_190c89:
    call qword ptr [rax]
a_190c8b:
    mov edi, dword ptr [rbx + 8]
a_190c8e:
    mov ecx, 0x20000
a_190c93:
    mov rdx, rax
a_190c96:
    mov rsi, rbp
a_190c99:
    call r12
a_190c9c:
    add rsp, 0x818
a_190ca3:
    pop rbx
a_190ca4:
    pop rbp
a_190ca5:
    pop r12
a_190ca7:
    pop r13
a_190ca9:
    pop r14
a_190cab:
    pop r15
a_190cad:
    ret
    .byte 0x66, 0x0f, 0x1f, 0x44, 0x00, 0x00
a_190cb4:
    lea rsi, [rsp + 0x400]
a_190cbc:
    mov rdi, r12
a_190cbf:
    call a_18c8c0
a_190cc4:
    test eax, eax
a_190cc6:
    .byte 0x78
    .byte (a_190c6e - . - 1) & 0xff
a_190cc8:
    lea rax, [rip + 0x3315]
a_190ccf:
    mov rdi, r12
a_190cd2:
    call qword ptr [rax]
a_190cd4:
    mov rbp, rax
a_190cd7:
    lea rax, [rip + 0x325e]
a_190cde:
    test rbp, rbp
a_190ce1:
    .byte 0x0f, 0x84
    .long a_190e5c - . - 4
a_190ce7:
    mov r14, qword ptr [rax]
a_190cea:
    lea r13, [rip + d_1936ec]
a_190cf1:
    lea rax, [rip + 0x3364]
a_190cf8:
    mov rdi, r13
a_190cfb:
    call qword ptr [rax]
a_190cfd:
    mov edi, dword ptr [rbx + 8]
a_190d00:
    mov ecx, 0x20000
a_190d05:
    mov rdx, rax
a_190d08:
    mov rsi, r13
a_190d0b:
    call r14
a_190d0e:
    mov rdi, rbx
a_190d11:
    lea r14, [rip + d_193270]
a_190d18:
    call a_18eca4
a_190d1d:
    test eax, eax
a_190d1f:
    .byte 0x79
    .byte (a_190d73 - . - 1) & 0xff
a_190d21:
    .byte 0xe9
    .long a_190e1c - . - 4
    .byte 0x66, 0x0f, 0x1f, 0x44, 0x00, 0x00
a_190d2c:
    lea r9, [rip + 0x3179]
a_190d33:
    lea r13, [rax + 8]
a_190d37:
    lea r15, [rsp + 0x400]
a_190d3f:
    xor eax, eax
a_190d41:
    mov r8, r13
a_190d44:
    mov rcx, r12
a_190d47:
    mov rdx, r14
a_190d4a:
    mov esi, 0x401
a_190d4f:
    mov rdi, r15
a_190d52:
    call qword ptr [r9]
a_190d55:
    cmp eax, 0x400
a_190d5a:
    .byte 0x7f
    .byte (a_190dac - . - 1) & 0xff
a_190d5c:
    mov ecx, 1
a_190d61:
    mov rdx, r13
a_190d64:
    mov rsi, r15
a_190d67:
    mov rdi, rbx
a_190d6a:
    call a_18de24
a_190d6f:
    test eax, eax
a_190d71:
    .byte 0x75
    .byte (a_190dac - . - 1) & 0xff
a_190d73:
    lea rax, [rip + 0x3172]
a_190d7a:
    mov rdi, rbp
a_190d7d:
    call qword ptr [rax]
a_190d7f:
    test rax, rax
a_190d82:
    .byte 0x75
    .byte (a_190d2c - . - 1) & 0xff
a_190d84:
    lea rax, [rip + 0x31b1]
a_190d8b:
    lea r12, [rip + d_1936a4]
a_190d92:
    mov r13, qword ptr [rax]
a_190d95:
    .byte 0xeb
    .byte (a_190dbd - . - 1) & 0xff
    .byte 0x0f, 0x1f, 0x44, 0x00, 0x00
a_190d9c:
    lea r12, [rdi + 0x540]
a_190da3:
    .byte 0xe9
    .long a_190cc8 - . - 4
    .byte 0x0f, 0x1f, 0x40, 0x00
a_190dac:
    lea rax, [rip + 0x3189]
a_190db3:
    lea r12, [rip + d_1934e4]
a_190dba:
    mov r13, qword ptr [rax]
a_190dbd:
    lea rax, [rip + 0x3298]
a_190dc4:
    mov rdi, r12
a_190dc7:
    call qword ptr [rax]
a_190dc9:
    mov edi, dword ptr [rbx + 8]
a_190dcc:
    mov ecx, 0x20000
a_190dd1:
    mov rdx, rax
a_190dd4:
    mov rsi, r12
a_190dd7:
    call r13
a_190dda:
    lea rax, [rip + 0x32a3]
a_190de1:
    mov rdi, rbp
a_190de4:
    call qword ptr [rax]
a_190de6:
    mov eax, dword ptr [rbx + 0x34]
a_190de9:
    test eax, eax
a_190deb:
    .byte 0x0f, 0x84
    .long a_190c9c - . - 4
a_190df1:
    lea rbp, [rip + 0x31cc]
a_190df8:
    mov edi, dword ptr [rbx + 0xc]
a_190dfb:
    call qword ptr [rbp]
a_190dfe:
    cmp dword ptr [rbx + 0x34], 2
a_190e02:
    .byte 0x74
    .byte (a_190e14 - . - 1) & 0xff
a_190e04:
    mov dword ptr [rbx + 0x34], 0
a_190e0b:
    .byte 0xe9
    .long a_190c9c - . - 4
    .byte 0x0f, 0x1f, 0x40, 0x00
a_190e14:
    mov edi, dword ptr [rbx + 0x10]
a_190e17:
    call qword ptr [rbp]
a_190e1a:
    .byte 0xeb
    .byte (a_190e04 - . - 1) & 0xff
a_190e1c:
    lea rax, [rip + 0x3119]
a_190e23:
    lea r12, [rip + d_19367c]
a_190e2a:
    mov rdi, r12
a_190e2d:
    mov r13, qword ptr [rax]
a_190e30:
    lea rax, [rip + 0x3225]
a_190e37:
    call qword ptr [rax]
a_190e39:
    mov edi, dword ptr [rbx + 8]
a_190e3c:
    mov ecx, 0x20000
a_190e41:
    mov rdx, rax
a_190e44:
    mov rsi, r12
a_190e47:
    call r13
a_190e4a:
    lea rax, [rip + 0x3233]
a_190e51:
    mov rdi, rbp
a_190e54:
    call qword ptr [rax]
a_190e56:
    .byte 0xe9
    .long a_190c9c - . - 4
    .byte 0x90
a_190e5c:
    mov r12, qword ptr [rax]
a_190e5f:
    lea rbp, [rip + d_193794]
a_190e66:
    .byte 0xe9
    .long a_190c7f - . - 4
