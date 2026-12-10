/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_117c39, "ax"
    .globl f_zn4_mono6_invoke_ip10
f_zn4_mono6_invoke_ip10:
    .globl a_117c39
a_117c39:
    endbr64
a_117c3d:
    push r15
a_117c3f:
    push r14
a_117c41:
    push r13
a_117c43:
    push r12
a_117c45:
    push rbp
a_117c46:
    push rbx
a_117c47:
    sub rsp, 0x28
a_117c4b:
    mov qword ptr [rsp], rdi
a_117c4f:
    mov rdi, rsi
a_117c52:
    lea rsi, [rip + d_185797]
a_117c59:
    call qword ptr [rip + d_18a580]
a_117c5f:
    mov r13, rax
a_117c62:
    xor eax, eax
a_117c64:
    test r13, r13
a_117c67:
    .byte 0x0f, 0x84
    .long a_117f3d - . - 4
a_117c6d:
    mov edi, 0x80
a_117c72:
    xor ebx, ebx
a_117c74:
    call qword ptr [rip + d_18a698]
a_117c7a:
    mov edx, 0x80
a_117c7f:
    xor esi, esi
a_117c81:
    mov rbp, rax
a_117c84:
    mov rdi, rax
a_117c87:
    call qword ptr [rip + d_18a650]
a_117c8d:
    mov dword ptr [rsp + 8], 0x80
a_117c95:
    xor r12d, r12d
a_117c98:
    xor r10d, r10d
a_117c9b:
    xor r15d, r15d
a_117c9e:
    xor r14d, r14d
a_117ca1:
    mov dword ptr [rsp + 0xc], r10d
a_117ca6:
    mov rdi, r13
a_117ca9:
    call qword ptr [rip + d_18a558]
a_117caf:
    mov r10d, dword ptr [rsp + 0xc]
a_117cb4:
    cmp eax, -1
a_117cb7:
    mov r9d, eax
a_117cba:
    .byte 0x0f, 0x84
    .long a_117f08 - . - 4
a_117cc0:
    mov eax, dword ptr [rsp + 8]
a_117cc4:
    dec eax
a_117cc6:
    cmp eax, r15d
a_117cc9:
    .byte 0x7f
    .byte (a_117d37 - . - 1) & 0xff
a_117ccb:
    mov edx, dword ptr [rsp + 8]
a_117ccf:
    xor r11d, r11d
a_117cd2:
    sub edx, -0x80
a_117cd5:
    test r12, r12
a_117cd8:
    mov dword ptr [rsp + 8], edx
a_117cdc:
    .byte 0x74
    .byte (a_117ce4 - . - 1) & 0xff
a_117cde:
    mov r11, r12
a_117ce1:
    sub r11, rbp
a_117ce4:
    mov dword ptr [rsp + 0x1c], r9d
a_117ce9:
    movsxd rsi, edx
a_117cec:
    mov dword ptr [rsp + 0x18], r10d
a_117cf1:
    mov rdi, rbp
a_117cf4:
    mov qword ptr [rsp + 0x10], r11
a_117cf9:
    mov dword ptr [rsp + 0xc], edx
a_117cfd:
    call qword ptr [rip + d_18a680]
a_117d03:
    mov edx, dword ptr [rsp + 0xc]
a_117d07:
    movsxd rdi, r15d
a_117d0a:
    add rdi, rax
a_117d0d:
    xor esi, esi
a_117d0f:
    mov rbp, rax
a_117d12:
    sub edx, r15d
a_117d15:
    movsxd rdx, edx
a_117d18:
    call qword ptr [rip + d_18a650]
a_117d1e:
    test r12, r12
a_117d21:
    mov r10d, dword ptr [rsp + 0x18]
a_117d26:
    mov r9d, dword ptr [rsp + 0x1c]
a_117d2b:
    .byte 0x74
    .byte (a_117d37 - . - 1) & 0xff
a_117d2d:
    mov r11, qword ptr [rsp + 0x10]
a_117d32:
    lea r12, [rbp + r11]
a_117d37:
    cmp r9d, 0x3d
a_117d3b:
    .byte 0x0f, 0x84
    .long a_117eba - . - 4
a_117d41:
    .byte 0x7f
    .byte (a_117d57 - . - 1) & 0xff
a_117d43:
    cmp r9d, 0x20
a_117d47:
    .byte 0x74
    .byte (a_117d79 - . - 1) & 0xff
a_117d49:
    cmp r9d, 0x3b
a_117d4d:
    .byte 0x74
    .byte (a_117d93 - . - 1) & 0xff
a_117d4f:
    cmp r9d, 0xa
a_117d53:
    .byte 0x74
    .byte (a_117dc8 - . - 1) & 0xff
a_117d55:
    .byte 0xeb
    .byte (a_117d6b - . - 1) & 0xff
a_117d57:
    cmp r9d, 0x5b
a_117d5b:
    .byte 0x0f, 0x84
    .long a_117c9e - . - 4
a_117d61:
    cmp r9d, 0x5d
a_117d65:
    .byte 0x0f, 0x84
    .long a_117e8a - . - 4
a_117d6b:
    movsxd rax, r15d
a_117d6e:
    movsxd rdx, r10d
a_117d71:
    add rdx, rax
a_117d74:
    .byte 0xe9
    .long a_117ee7 - . - 4
a_117d79:
    cmp r14d, 2
a_117d7d:
    .byte 0x75
    .byte (a_117d86 - . - 1) & 0xff
a_117d7f:
    cmp byte ptr [r12], 1
a_117d84:
    .byte 0xeb
    .byte (a_117d8a - . - 1) & 0xff
a_117d86:
    cmp byte ptr [rbp], 1
a_117d8a:
    sbb r10d, -1
a_117d8e:
    .byte 0xe9
    .long a_117ca1 - . - 4
a_117d93:
    movsxd rax, r15d
a_117d96:
    inc r15d
a_117d99:
    add rax, rbp
a_117d9c:
    cmp r14d, 2
a_117da0:
    mov byte ptr [rax], 0x3b
a_117da3:
    .byte 0x0f, 0x84
    .long a_117ca1 - . - 4
a_117da9:
    mov rdi, r13
a_117dac:
    call qword ptr [rip + d_18a558]
a_117db2:
    cmp eax, -1
a_117db5:
    .byte 0x74
    .byte (a_117dfc - . - 1) & 0xff
a_117db7:
    cmp eax, 0xa
a_117dba:
    .byte 0x74
    .byte (a_117dfc - . - 1) & 0xff
a_117dbc:
    movsxd rdx, r15d
a_117dbf:
    inc r15d
a_117dc2:
    mov byte ptr [rbp + rdx], al
a_117dc6:
    .byte 0xeb
    .byte (a_117da9 - . - 1) & 0xff
a_117dc8:
    cmp r14d, 2
a_117dcc:
    .byte 0x75
    .byte (a_117e02 - . - 1) & 0xff
a_117dce:
    test rbx, rbx
a_117dd1:
    .byte 0x75
    .byte (a_117de6 - . - 1) & 0xff
a_117dd3:
    mov rdi, qword ptr [rsp]
a_117dd7:
    lea rsi, [rip + d_188e82]
a_117dde:
    call a_1179d0
a_117de3:
    mov rbx, rax
a_117de6:
    mov rdx, r12
a_117de9:
    mov rsi, rbp
a_117dec:
    mov rdi, rbx
a_117def:
    xor r12d, r12d
a_117df2:
    call a_117ae8
a_117df7:
    .byte 0xe9
    .long a_117e99 - . - 4
a_117dfc:
    mov r14d, 3
a_117e02:
    mov rdi, rbp
a_117e05:
    call qword ptr [rip + d_18a628]
a_117e0b:
    cmp rax, 1
a_117e0f:
    .byte 0x76
    .byte (a_117e36 - . - 1) & 0xff
a_117e11:
    test r15d, r15d
a_117e14:
    .byte 0x74
    .byte (a_117e36 - . - 1) & 0xff
a_117e16:
    cmp r14d, 1
a_117e1a:
    .byte 0x75
    .byte (a_117e36 - . - 1) & 0xff
a_117e1c:
    test rbx, rbx
a_117e1f:
    .byte 0x75
    .byte (a_117e3e - . - 1) & 0xff
a_117e21:
    mov rdi, qword ptr [rsp]
a_117e25:
    lea rsi, [rip + d_188e82]
a_117e2c:
    call a_1179d0
a_117e31:
    mov rbx, rax
a_117e34:
    .byte 0xeb
    .byte (a_117e3e - . - 1) & 0xff
a_117e36:
    cmp r14d, 3
a_117e3a:
    .byte 0x75
    .byte (a_117e99 - . - 1) & 0xff
a_117e3c:
    .byte 0xeb
    .byte (a_117e5e - . - 1) & 0xff
a_117e3e:
    mov rdi, rbp
a_117e41:
    call qword ptr [rip + d_18a628]
a_117e47:
    cmp byte ptr [rbp + rax - 1], 0xd
a_117e4c:
    .byte 0x75
    .byte (a_117e76 - . - 1) & 0xff
a_117e4e:
    mov rdi, rbp
a_117e51:
    call qword ptr [rip + d_18a628]
a_117e57:
    mov byte ptr [rbp + rax - 1], 0
a_117e5c:
    .byte 0xeb
    .byte (a_117e76 - . - 1) & 0xff
a_117e5e:
    test rbx, rbx
a_117e61:
    .byte 0x75
    .byte (a_117e76 - . - 1) & 0xff
a_117e63:
    mov rdi, qword ptr [rsp]
a_117e67:
    lea rsi, [rip + d_188e82]
a_117e6e:
    call a_1179d0
a_117e73:
    mov rbx, rax
a_117e76:
    lea rdx, [rip + d_188e82]
a_117e7d:
    mov rsi, rbp
a_117e80:
    mov rdi, rbx
a_117e83:
    call a_117ae8
a_117e88:
    .byte 0xeb
    .byte (a_117e99 - . - 1) & 0xff
a_117e8a:
    mov rdi, qword ptr [rsp]
a_117e8e:
    mov rsi, rbp
a_117e91:
    call a_1179d0
a_117e96:
    mov rbx, rax
a_117e99:
    movsxd rdx, dword ptr [rsp + 8]
a_117e9e:
    xor esi, esi
a_117ea0:
    mov rdi, rbp
a_117ea3:
    xor r15d, r15d
a_117ea6:
    mov r14d, 1
a_117eac:
    call qword ptr [rip + d_18a650]
a_117eb2:
    xor r10d, r10d
a_117eb5:
    .byte 0xe9
    .long a_117ca1 - . - 4
a_117eba:
    cmp r14d, 1
a_117ebe:
    .byte 0x0f, 0x85
    .long a_117d6b - . - 4
a_117ec4:
    lea eax, [r15 + 1]
a_117ec8:
    movsxd rcx, r15d
a_117ecb:
    movsxd r12, eax
a_117ece:
    mov byte ptr [rbp + rcx], 0
a_117ed3:
    add r12, rbp
a_117ed6:
    mov r15d, eax
a_117ed9:
    xor r10d, r10d
a_117edc:
    mov r14d, 2
a_117ee2:
    .byte 0xe9
    .long a_117ca1 - . - 4
a_117ee7:
    cmp rdx, rax
a_117eea:
    .byte 0x74
    .byte (a_117ef6 - . - 1) & 0xff
a_117eec:
    mov byte ptr [rbp + rax], 0x20
a_117ef1:
    inc rax
a_117ef4:
    .byte 0xeb
    .byte (a_117ee7 - . - 1) & 0xff
a_117ef6:
    lea r15d, [r15 + r10 + 1]
a_117efb:
    mov byte ptr [rbp + rdx], r9b
a_117f00:
    xor r10d, r10d
a_117f03:
    .byte 0xe9
    .long a_117ca1 - . - 4
a_117f08:
    mov rdi, rbp
a_117f0b:
    call qword ptr [rip + d_18a690]
a_117f11:
    mov rdi, r13
a_117f14:
    call qword ptr [rip + d_18a548]
a_117f1a:
    test eax, eax
a_117f1c:
    .byte 0x75
    .byte (a_117f32 - . - 1) & 0xff
a_117f1e:
    mov rdi, r13
a_117f21:
    mov rbx, qword ptr [rip + d_18a880]
a_117f28:
    call qword ptr [rip + d_18a540]
a_117f2e:
    mov edi, eax
a_117f30:
    call rbx
a_117f32:
    mov rdi, r13
a_117f35:
    call qword ptr [rip + d_18a568]
a_117f3b:
    mov al, 1
a_117f3d:
    add rsp, 0x28
a_117f41:
    pop rbx
a_117f42:
    pop rbp
a_117f43:
    pop r12
a_117f45:
    pop r13
a_117f47:
    pop r14
a_117f49:
    pop r15
a_117f4b:
    ret
