/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_199adc, "ax"
    .globl f_klog_klogsrv_server_port
f_klog_klogsrv_server_port:
a_199adc:
    endbr64
a_199ae0:
    push r15
a_199ae2:
    push r14
a_199ae4:
    push r13
a_199ae6:
    push r12
a_199ae8:
    push rbp
a_199ae9:
    push rbx
a_199aea:
    sub rsp, 0x138
a_199af1:
    mov edi, 0xca0
a_199af6:
    mov dword ptr [rsp + 0x18], 0x10
a_199afe:
    mov word ptr [rsp + 0x20], 0x210
a_199b05:
    mov dword ptr [rsp + 0x24], 0
a_199b0d:
    call qword ptr [rip + d_19a57c]
a_199b13:
    lea rdi, [rsp + 0x2a]
a_199b18:
    mov esi, 6
a_199b1d:
    mov word ptr [rsp + 0x22], ax
a_199b22:
    call qword ptr [rip + d_19a564]
a_199b28:
    xor ecx, ecx
a_199b2a:
    mov edx, 1
a_199b2f:
    mov esi, 2
a_199b34:
    lea rdi, [rip + d_19a35f]
a_199b3b:
    call qword ptr [rip + d_19a55c]
a_199b41:
    test eax, eax
a_199b43:
    mov dword ptr [rip + d_19a6c4], eax
a_199b49:
    .byte 0x0f, 0x88
    .long a_199dc4 - . - 4
a_199b4f:
    lea rbp, [rsp + 0x1c]
a_199b54:
    mov dword ptr [rsp + 0x1c], 1
a_199b5c:
    mov edi, eax
a_199b5e:
    mov r8d, 4
a_199b64:
    mov rcx, rbp
a_199b67:
    mov edx, 4
a_199b6c:
    mov esi, 0xffff
a_199b71:
    lea r12, [rsp + 0x20]
a_199b76:
    call qword ptr [rip + d_19a5cc]
a_199b7c:
    mov edi, dword ptr [rip + d_19a6c4]
a_199b82:
    mov r8d, 4
a_199b88:
    mov rcx, rbp
a_199b8b:
    mov edx, 8
a_199b90:
    mov esi, 0xffff
a_199b95:
    call qword ptr [rip + d_19a5cc]
a_199b9b:
    mov edi, dword ptr [rip + d_19a6c4]
a_199ba1:
    mov r8d, 4
a_199ba7:
    mov rcx, rbp
a_199baa:
    mov edx, 0x800
a_199baf:
    mov esi, 0xffff
a_199bb4:
    call qword ptr [rip + d_19a5cc]
a_199bba:
    mov edi, dword ptr [rip + d_19a6c4]
a_199bc0:
    mov edx, 0x10
a_199bc5:
    mov rsi, r12
a_199bc8:
    call qword ptr [rip + d_19a5f4]
a_199bce:
    test eax, eax
a_199bd0:
    .byte 0x0f, 0x85
    .long a_199d94 - . - 4
a_199bd6:
    mov edi, dword ptr [rip + d_19a6c4]
a_199bdc:
    mov esi, 0x20
a_199be1:
    call qword ptr [rip + d_19a61c]
a_199be7:
    test eax, eax
a_199be9:
    mov dword ptr [rsp + 0xc], eax
a_199bed:
    .byte 0x0f, 0x85
    .long a_199d94 - . - 4
a_199bf3:
    lea r13, [rsp + 0x30]
a_199bf8:
    mov ecx, 0xca0
a_199bfd:
    lea rdx, [rip + d_19a367]
a_199c04:
    mov esi, 0x100
a_199c09:
    mov rdi, r13
a_199c0c:
    xor eax, eax
a_199c0e:
    lea r12, [rip + d_19a68c]
a_199c15:
    lea r14, [rsp + 0x18]
a_199c1a:
    call qword ptr [rip + d_19a51c]
a_199c20:
    mov rsi, r13
a_199c23:
    mov edi, 2
a_199c28:
    call a_1992fc
a_199c2d:
    lea r15, [r12 + 4]
a_199c32:
    mov dword ptr [rip + d_19a6a4], 0
a_199c3c:
    .byte 0xe9
    .long a_199d00 - . - 4
    .byte 0x0f, 0x1f, 0x00
a_199c44:
    test ebx, ebx
a_199c46:
    .byte 0x0f, 0x88
    .long a_199d84 - . - 4
a_199c4c:
    xor eax, eax
a_199c4e:
    call qword ptr [rip + d_19a5ac]
a_199c54:
    mov eax, dword ptr [rax]
a_199c56:
    test eax, eax
a_199c58:
    .byte 0x0f, 0x85
    .long a_199d84 - . - 4
a_199c5e:
    mov r8d, 4
a_199c64:
    mov rcx, rbp
a_199c67:
    mov edx, 4
a_199c6c:
    mov esi, 0xffff
a_199c71:
    mov edi, ebx
a_199c73:
    call qword ptr [rip + d_19a5cc]
a_199c79:
    mov r8d, 4
a_199c7f:
    mov rcx, rbp
a_199c82:
    mov edx, 8
a_199c87:
    mov esi, 0xffff
a_199c8c:
    mov edi, ebx
a_199c8e:
    call qword ptr [rip + d_19a5cc]
a_199c94:
    mov r8d, 4
a_199c9a:
    mov rcx, rbp
a_199c9d:
    mov edx, 0x800
a_199ca2:
    mov esi, 0xffff
a_199ca7:
    mov edi, ebx
a_199ca9:
    call qword ptr [rip + d_19a5cc]
a_199caf:
    movabs rax, 0x100000000
a_199cb9:
    mov dword ptr [r12], ebx
a_199cbd:
    mov qword ptr [rip + d_19a6a0], rax
a_199cc4:
    mov edx, 0x10
a_199cc9:
    mov rsi, r13
a_199ccc:
    mov rdi, r15
a_199ccf:
    call qword ptr [rip + d_19a53c]
a_199cd5:
    lea rdi, [rip + d_19a6b4]
a_199cdc:
    lea r8, [rip + d_19a261]
a_199ce3:
    mov rcx, r12
a_199ce6:
    lea rdx, [rip - 0x301]
a_199ced:
    xor esi, esi
a_199cef:
    call qword ptr [rip + d_19a634]
a_199cf5:
    mov edi, 0xc350
a_199cfa:
    call qword ptr [rip + d_19a5fc]
a_199d00:
    call qword ptr [rip + d_19a58c]
a_199d06:
    xor eax, eax
a_199d08:
    call qword ptr [rip + d_19a5ac]
a_199d0e:
    mov edi, dword ptr [rip + d_19a6c4]
a_199d14:
    mov rsi, r13
a_199d17:
    mov dword ptr [rax], 0
a_199d1d:
    mov rdx, r14
a_199d20:
    call qword ptr [rip + d_19a65c]
a_199d26:
    mov esi, dword ptr [rip + d_19a6a4]
a_199d2c:
    mov ebx, eax
a_199d2e:
    test esi, esi
a_199d30:
    .byte 0x0f, 0x84
    .long a_199c44 - . - 4
a_199d36:
    mov edi, dword ptr [r12]
a_199d3a:
    mov esi, 3
a_199d3f:
    call qword ptr [rip + d_19a664]
a_199d45:
    mov edi, dword ptr [r12]
a_199d49:
    call qword ptr [rip + d_19a5d4]
a_199d4f:
    mov ecx, dword ptr [rip + d_19a6a0]
a_199d55:
    test ecx, ecx
a_199d57:
    .byte 0x0f, 0x85
    .long a_199c44 - . - 4
a_199d5d:
    .byte 0x0f, 0x1f, 0x80, 0x00, 0x00, 0x00, 0x00
a_199d64:
    mov edi, 0xfa0
a_199d69:
    call qword ptr [rip + d_19a5fc]
a_199d6f:
    mov edx, dword ptr [rip + d_19a6a0]
a_199d75:
    test edx, edx
a_199d77:
    .byte 0x74
    .byte (a_199d64 - . - 1) & 0xff
a_199d79:
    test ebx, ebx
a_199d7b:
    .byte 0x0f, 0x89
    .long a_199c4c - . - 4
a_199d81:
    nop dword ptr [rax]
a_199d84:
    mov edi, dword ptr [rip + d_19a6c4]
a_199d8a:
    call qword ptr [rip + d_19a5d4]
a_199d90:
    .byte 0xeb
    .byte (a_199da8 - . - 1) & 0xff
    .byte 0x66, 0x90
a_199d94:
    mov edi, dword ptr [rip + d_19a6c4]
a_199d9a:
    call qword ptr [rip + d_19a5d4]
a_199da0:
    mov dword ptr [rsp + 0xc], 1
a_199da8:
    mov eax, dword ptr [rsp + 0xc]
a_199dac:
    add rsp, 0x138
a_199db3:
    pop rbx
a_199db4:
    pop rbp
a_199db5:
    pop r12
a_199db7:
    pop r13
a_199db9:
    pop r14
a_199dbb:
    pop r15
a_199dbd:
    ret
    .byte 0x66, 0x0f, 0x1f, 0x44, 0x00, 0x00
a_199dc4:
    mov dword ptr [rsp + 0xc], 1
a_199dcc:
    .byte 0xeb
    .byte (a_199da8 - . - 1) & 0xff
