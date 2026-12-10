/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_196ad4, "ax"
    .globl f_binloader_payloader_jailbroken_target_proc_load
f_binloader_payloader_jailbroken_target_proc_load:
a_196ad4:
    push r15
a_196ad6:
    push r14
a_196ad8:
    push r13
a_196ada:
    push r12
a_196adc:
    push rbp
a_196add:
    push rbx
a_196ade:
    sub rsp, 0x228
a_196ae5:
    mov r12, rdi
a_196ae8:
    lea r15, [rsp + 0x18]
a_196aed:
    mov qword ptr [rsp + 8], rsi
a_196af2:
    xor edi, edi
a_196af4:
    mov rsi, r15
a_196af7:
    mov ebp, edx
a_196af9:
    call a_197fe4
a_196afe:
    mov rax, qword ptr [rsp + 0x18]
a_196b03:
    test rax, rax
a_196b06:
    .byte 0x75
    .byte (a_196b24 - . - 1) & 0xff
a_196b08:
    mov r12d, 1
a_196b0e:
    add rsp, 0x228
a_196b15:
    mov eax, r12d
a_196b18:
    pop rbx
a_196b19:
    pop rbp
a_196b1a:
    pop r12
a_196b1c:
    pop r13
a_196b1e:
    pop r14
a_196b20:
    pop r15
a_196b22:
    ret
    .byte 0x90
a_196b24:
    lea rdi, [rax + rax*8]
a_196b28:
    shl rdi, 2
a_196b2c:
    call a_198684
a_196b31:
    test rax, rax
a_196b34:
    mov r14, rax
a_196b37:
    .byte 0x74
    .byte (a_196b08 - . - 1) & 0xff
a_196b39:
    mov rsi, r15
a_196b3c:
    mov rdi, rax
a_196b3f:
    call a_197fe4
a_196b44:
    cmp qword ptr [rsp + 0x18], 0
a_196b4a:
    .byte 0x0f, 0x84
    .long a_196cac - . - 4
a_196b50:
    mov rbx, r14
a_196b53:
    xor r15d, r15d
a_196b56:
    .byte 0xeb
    .byte (a_196b6e - . - 1) & 0xff
    .byte 0x0f, 0x1f, 0x40, 0x00
a_196b5c:
    inc r15
a_196b5f:
    add rbx, 0x24
a_196b63:
    cmp r15, qword ptr [rsp + 0x18]
a_196b68:
    .byte 0x0f, 0x83
    .long a_196cac - . - 4
a_196b6e:
    mov r13, qword ptr [rip + d_1993a4]
a_196b75:
    mov rdi, r12
a_196b78:
    call qword ptr [rip + 0x28ae]
a_196b7e:
    mov rsi, r12
a_196b81:
    mov rdi, rbx
a_196b84:
    mov rdx, rax
a_196b87:
    call r13
a_196b8a:
    test eax, eax
a_196b8c:
    .byte 0x75
    .byte (a_196b5c - . - 1) & 0xff
a_196b8e:
    mov ebx, dword ptr [rbx + 0x20]
a_196b91:
    mov rdi, r14
a_196b94:
    call qword ptr [rip + d_19945c]
a_196b9a:
    test ebx, ebx
a_196b9c:
    .byte 0x0f, 0x84
    .long a_196cb5 - . - 4
a_196ba2:
    movsxd r15, ebx
a_196ba5:
    xor edx, edx
a_196ba7:
    mov esi, 0xa
a_196bac:
    mov rdi, r15
a_196baf:
    lea r14, [rsp + 0x120]
a_196bb7:
    call a_198004
a_196bbc:
    mov rcx, r12
a_196bbf:
    mov r8d, ebx
a_196bc2:
    lea rdx, [rip + d_1988d4]
a_196bc9:
    mov esi, 0x100
a_196bce:
    mov rdi, r14
a_196bd1:
    xor eax, eax
a_196bd3:
    lea r12, [rsp + 0x20]
a_196bd8:
    call qword ptr [rip + 0x272e]
a_196bde:
    mov rsi, r14
a_196be1:
    mov edi, 2
a_196be6:
    call a_198034
a_196beb:
    xor esi, esi
a_196bed:
    mov edx, 0x100
a_196bf2:
    mov rdi, r12
a_196bf5:
    call qword ptr [rip + d_1993dc]
a_196bfb:
    mov rsi, qword ptr [rsp + 8]
a_196c00:
    mov rdi, r12
a_196c03:
    call qword ptr [rip + d_1992f4]
a_196c09:
    test ebp, ebp
a_196c0b:
    .byte 0x0f, 0x84
    .long a_196cf4 - . - 4
a_196c11:
    dec ebp
a_196c13:
    lea rdx, [rip + d_19891c]
a_196c1a:
    .byte 0x75
    .byte (a_196c39 - . - 1) & 0xff
a_196c1c:
    mov esi, 0x100
a_196c21:
    mov rdi, r14
a_196c24:
    xor eax, eax
a_196c26:
    call qword ptr [rip + 0x26e0]
a_196c2c:
    mov rsi, r14
a_196c2f:
    mov edi, 2
a_196c34:
    call a_198034
a_196c39:
    mov rdx, r12
a_196c3c:
    mov esi, 0xc
a_196c41:
    mov rdi, r15
a_196c44:
    call a_198004
a_196c49:
    test eax, eax
a_196c4b:
    mov r12d, eax
a_196c4e:
    .byte 0x75
    .byte (a_196c7c - . - 1) & 0xff
a_196c50:
    mov rdi, r14
a_196c53:
    lea rdx, [rip + d_19897c]
a_196c5a:
    mov esi, 0x100
a_196c5f:
    xor eax, eax
a_196c61:
    call qword ptr [rip + 0x26a5]
a_196c67:
    mov rsi, r14
a_196c6a:
    mov edi, 2
a_196c6f:
    call a_198034
a_196c74:
    .byte 0xe9
    .long a_196b0e - . - 4
    .byte 0x0f, 0x1f, 0x00
a_196c7c:
    mov ecx, eax
a_196c7e:
    mov rdi, r14
a_196c81:
    lea rdx, [rip + d_1989ac]
a_196c88:
    mov esi, 0x100
a_196c8d:
    xor eax, eax
a_196c8f:
    call qword ptr [rip + 0x2677]
a_196c95:
    mov rsi, r14
a_196c98:
    mov edi, 2
a_196c9d:
    call a_198034
a_196ca2:
    .byte 0xe9
    .long a_196b0e - . - 4
    .byte 0x0f, 0x1f, 0x44, 0x00, 0x00
a_196cac:
    mov rdi, r14
a_196caf:
    call qword ptr [rip + d_19945c]
a_196cb5:
    lea rbp, [rsp + 0x120]
a_196cbd:
    mov rcx, r12
a_196cc0:
    lea rdx, [rip + d_198894]
a_196cc7:
    mov esi, 0x100
a_196ccc:
    mov rdi, rbp
a_196ccf:
    xor eax, eax
a_196cd1:
    call qword ptr [rip + 0x2635]
a_196cd7:
    mov rsi, rbp
a_196cda:
    mov edi, 2
a_196cdf:
    call a_198034
a_196ce4:
    mov r12d, 0xffffffff
a_196cea:
    .byte 0xe9
    .long a_196b0e - . - 4
    .byte 0x0f, 0x1f, 0x44, 0x00, 0x00
a_196cf4:
    lea rdx, [rip + d_19894c]
a_196cfb:
    .byte 0xe9
    .long a_196c1c - . - 4
