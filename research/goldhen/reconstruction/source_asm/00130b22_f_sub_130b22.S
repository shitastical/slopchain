/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_130b22, "ax"
    .globl f_sub_130b22
f_sub_130b22:
    .globl a_130b22
a_130b22:
    endbr64
a_130b26:
    test rdi, rdi
a_130b29:
    push r15
a_130b2b:
    push r14
a_130b2d:
    push r13
a_130b2f:
    push r12
a_130b31:
    push rbp
a_130b32:
    mov rbp, rdi
a_130b35:
    push rbx
a_130b36:
    push r9
a_130b38:
    .byte 0x74
    .byte (a_130b51 - . - 1) & 0xff
a_130b3a:
    test rsi, rsi
a_130b3d:
    mov rdi, rsi
a_130b40:
    .byte 0x74
    .byte (a_130b51 - . - 1) & 0xff
a_130b42:
    lea rax, [r8 - 1]
a_130b46:
    mov rbx, r8
a_130b49:
    cmp rax, 0x14
a_130b4d:
    .byte 0x76
    .byte (a_130b5d - . - 1) & 0xff
a_130b4f:
    .byte 0xeb
    .byte (a_130b66 - . - 1) & 0xff
a_130b51:
    xor r12d, r12d
a_130b54:
    test rbp, rbp
a_130b57:
    .byte 0x0f, 0x84
    .long a_130c43 - . - 4
a_130b5d:
    mov dword ptr [rbp + 0x1c], 0x18
a_130b64:
    .byte 0xeb
    .byte (a_130b88 - . - 1) & 0xff
a_130b66:
    mov r13d, edx
a_130b69:
    mov r14, rcx
a_130b6c:
    lea rsi, [rip + d_188e87]
a_130b73:
    call qword ptr [rip + d_18a580]
a_130b79:
    test rax, rax
a_130b7c:
    mov r15, rax
a_130b7f:
    .byte 0x75
    .byte (a_130b90 - . - 1) & 0xff
a_130b81:
    mov dword ptr [rbp + 0x1c], 0x11
a_130b88:
    xor r12d, r12d
a_130b8b:
    .byte 0xe9
    .long a_130c43 - . - 4
a_130b90:
    test rbx, rbx
a_130b93:
    .byte 0x75
    .byte (a_130bc4 - . - 1) & 0xff
a_130b95:
    xor esi, esi
a_130b97:
    mov rdi, rax
a_130b9a:
    mov edx, 2
a_130b9f:
    call qword ptr [rip + d_18a528]
a_130ba5:
    mov rdi, r15
a_130ba8:
    test eax, eax
a_130baa:
    .byte 0x74
    .byte (a_130bbb - . - 1) & 0xff
a_130bac:
    call qword ptr [rip + d_18a568]
a_130bb2:
    mov dword ptr [rbp + 0x1c], 0x16
a_130bb9:
    .byte 0xeb
    .byte (a_130b88 - . - 1) & 0xff
a_130bbb:
    call qword ptr [rip + d_18a538]
a_130bc1:
    mov rbx, rax
a_130bc4:
    cmp rbx, 0x15
a_130bc8:
    .byte 0x77
    .byte (a_130bdc - . - 1) & 0xff
a_130bca:
    mov rdi, r15
a_130bcd:
    call qword ptr [rip + d_18a568]
a_130bd3:
    mov dword ptr [rbp + 0x1c], 8
a_130bda:
    .byte 0xeb
    .byte (a_130b88 - . - 1) & 0xff
a_130bdc:
    mov esi, r13d
a_130bdf:
    mov rdi, rbp
a_130be2:
    call a_12bf4b
a_130be7:
    test eax, eax
a_130be9:
    mov r12d, eax
a_130bec:
    .byte 0x75
    .byte (a_130bf9 - . - 1) & 0xff
a_130bee:
    mov rdi, r15
a_130bf1:
    call qword ptr [rip + d_18a568]
a_130bf7:
    .byte 0xeb
    .byte (a_130c43 - . - 1) & 0xff
a_130bf9:
    lea rax, [rip - 0x5198]
a_130c00:
    mov dword ptr [rbp + 0x18], 4
a_130c07:
    mov qword ptr [rbp + 0x48], rax
a_130c0b:
    mov rax, qword ptr [rbp + 0x68]
a_130c0f:
    mov qword ptr [rbp + 0x60], rbp
a_130c13:
    mov esi, r13d
a_130c16:
    mov rdi, rbp
a_130c19:
    mov qword ptr [rax + 0x70], r15
a_130c1d:
    mov qword ptr [rbp], rbx
a_130c21:
    mov qword ptr [rax + 0x78], r14
a_130c25:
    call a_12c58a
a_130c2a:
    test eax, eax
a_130c2c:
    mov r12d, eax
a_130c2f:
    .byte 0x75
    .byte (a_130c3d - . - 1) & 0xff
a_130c31:
    xor esi, esi
a_130c33:
    mov rdi, rbp
a_130c36:
    call a_12b92b
a_130c3b:
    .byte 0xeb
    .byte (a_130c43 - . - 1) & 0xff
a_130c3d:
    mov r12d, 1
a_130c43:
    pop rdx
a_130c44:
    mov eax, r12d
a_130c47:
    pop rbx
a_130c48:
    pop rbp
a_130c49:
    pop r12
a_130c4b:
    pop r13
a_130c4d:
    pop r14
a_130c4f:
    pop r15
a_130c51:
    ret
