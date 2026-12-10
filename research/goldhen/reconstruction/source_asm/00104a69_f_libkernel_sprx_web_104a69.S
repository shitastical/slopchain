/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_104a69, "ax"
    .globl f_libkernel_sprx_web_104a69
f_libkernel_sprx_web_104a69:
    .globl a_104a69
a_104a69:
    endbr64
a_104a6d:
    push r15
a_104a6f:
    push r14
a_104a71:
    push r13
a_104a73:
    push r12
a_104a75:
    push rbp
a_104a76:
    push rbx
a_104a77:
    sub rsp, 0x218
a_104a7e:
    mov eax, dword ptr [rip + d_18c180]
a_104a84:
    mov r13, rdx
a_104a87:
    lea r14, [rsp + 0x18]
a_104a8c:
    add rdx, 0x83fff
a_104a93:
    and rdx, 0xffffffffffffc000
a_104a9a:
    mov qword ptr [rsp + 0x18], rcx
a_104a9f:
    add eax, 0x3fff
a_104aa4:
    xor ecx, ecx
a_104aa6:
    and eax, 0xffffc000
a_104aab:
    mov r15, rsi
a_104aae:
    cdqe
a_104ab0:
    mov rsi, r14
a_104ab3:
    mov qword ptr [rsp + 0x10], r8
a_104ab8:
    mov rbp, rdi
a_104abb:
    mov qword ptr [rsp + 0x28], 0
a_104ac4:
    mov qword ptr [rsp + 0x30], 0
a_104acd:
    mov qword ptr [rsp + 0x38], 0
a_104ad6:
    mov qword ptr [rsp + 0x40], 0
a_104adf:
    mov byte ptr [rsp + 0x27], 0
a_104ae4:
    mov qword ptr [rsp], rax
a_104ae8:
    mov qword ptr [rsp + 8], rdx
a_104aed:
    call a_103d45
a_104af2:
    test eax, eax
a_104af4:
    mov r12d, eax
a_104af7:
    .byte 0x0f, 0x85
    .long a_104d09 - . - 4
a_104afd:
    mov r8, qword ptr [rsp + 0x10]
a_104b02:
    test r8, r8
a_104b05:
    .byte 0x74
    .byte (a_104b1e - . - 1) & 0xff
a_104b07:
    mov rdx, qword ptr [rsp + 8]
a_104b0c:
    mov ecx, 7
a_104b11:
    mov rsi, qword ptr [rsp + 0x18]
a_104b16:
    mov rdi, rbp
a_104b19:
    call a_103b13
a_104b1e:
    mov rsi, qword ptr [rsp + 0x18]
a_104b23:
    xor r8d, r8d
a_104b26:
    mov rcx, r15
a_104b29:
    mov rdx, r13
a_104b2c:
    mov rdi, rbp
a_104b2f:
    call a_103d36
a_104b34:
    test eax, eax
a_104b36:
    mov r12d, eax
a_104b39:
    .byte 0x0f, 0x85
    .long a_104d09 - . - 4
a_104b3f:
    mov rdx, qword ptr [rsp]
a_104b43:
    xor ecx, ecx
a_104b45:
    lea rsi, [rsp + 0x28]
a_104b4a:
    mov rdi, rbp
a_104b4d:
    call a_103d45
a_104b52:
    test eax, eax
a_104b54:
    mov r12d, eax
a_104b57:
    .byte 0x0f, 0x85
    .long a_104d09 - . - 4
a_104b5d:
    xor ecx, ecx
a_104b5f:
    lea rsi, [rsp + 0x30]
a_104b64:
    mov edx, 0x80000
a_104b69:
    mov rdi, rbp
a_104b6c:
    call a_103d45
a_104b71:
    test eax, eax
a_104b73:
    mov r12d, eax
a_104b76:
    .byte 0x0f, 0x85
    .long a_104d09 - . - 4
a_104b7c:
    mov rbx, qword ptr [rsp + 0x28]
a_104b81:
    lea r13, [rsp + 0x38]
a_104b86:
    movsxd rdx, dword ptr [rip + d_18c180]
a_104b8d:
    mov r8, r13
a_104b90:
    lea rcx, [rip + d_18c0f8]
a_104b97:
    mov rdi, rbp
a_104b9a:
    mov rsi, rbx
a_104b9d:
    call a_103d36
a_104ba2:
    test eax, eax
a_104ba4:
    mov r12d, eax
a_104ba7:
    .byte 0x0f, 0x85
    .long a_104d09 - . - 4
a_104bad:
    mov rax, qword ptr [rbp + 0x340]
a_104bb4:
    mov r15, qword ptr [rax]
a_104bb7:
    xor eax, eax
a_104bb9:
    call a_113620
a_104bbe:
    lea rdi, [rsp + 0x48]
a_104bc3:
    movzx esi, ax
a_104bc6:
    call a_105ffe
a_104bcb:
    test r15, r15
a_104bce:
    .byte 0x0f, 0x84
    .long a_104c62 - . - 4
a_104bd4:
    mov rdi, qword ptr [r15 + 8]
a_104bd8:
    call a_105f0c
a_104bdd:
    mov edx, 0x12
a_104be2:
    lea rsi, [rip + d_19aefb]
a_104be9:
    mov rdi, rax
a_104bec:
    mov qword ptr [rsp + 8], rax
a_104bf1:
    call qword ptr [rip + 0x97d69]
a_104bf7:
    mov rdi, qword ptr [rsp + 8]
a_104bfc:
    test eax, eax
a_104bfe:
    .byte 0x75
    .byte (a_104c09 - . - 1) & 0xff
a_104c00:
    mov eax, dword ptr [rsp + 0x1d8]
a_104c07:
    .byte 0xeb
    .byte (a_104c30 - . - 1) & 0xff
a_104c09:
    mov qword ptr [rsp + 8], rdi
a_104c0e:
    mov edx, 0x12
a_104c13:
    lea rsi, [rip + d_19af0e]
a_104c1a:
    call qword ptr [rip + 0x97d40]
a_104c20:
    mov rdi, qword ptr [rsp + 8]
a_104c25:
    test eax, eax
a_104c27:
    .byte 0x75
    .byte (a_104c3b - . - 1) & 0xff
a_104c29:
    mov eax, dword ptr [rsp + 0x1d4]
a_104c30:
    add rax, qword ptr [r15 + 0x30]
a_104c34:
    mov qword ptr [rsp + 0x40], rax
a_104c39:
    .byte 0xeb
    .byte (a_104c62 - . - 1) & 0xff
a_104c3b:
    mov edx, 0xe
a_104c40:
    lea rsi, [rip + d_19af21]
a_104c47:
    call qword ptr [rip + 0x97d13]
a_104c4d:
    test eax, eax
a_104c4f:
    .byte 0x75
    .byte (a_104c5a - . - 1) & 0xff
a_104c51:
    mov eax, dword ptr [rsp + 0x1d0]
a_104c58:
    .byte 0xeb
    .byte (a_104c30 - . - 1) & 0xff
a_104c5a:
    mov r15, qword ptr [r15]
a_104c5d:
    .byte 0xe9
    .long a_104bcb - . - 4
a_104c62:
    cmp qword ptr [rsp + 0x40], 0
a_104c68:
    mov r15, qword ptr [rsp + 0x30]
a_104c6d:
    .byte 0x0f, 0x84
    .long a_104d09 - . - 4
a_104c73:
    lea rsi, [rbx + 0xd]
a_104c77:
    mov r8, r13
a_104c7a:
    mov rcx, r14
a_104c7d:
    mov edx, 8
a_104c82:
    mov rdi, rbp
a_104c85:
    call a_103d36
a_104c8a:
    test eax, eax
a_104c8c:
    .byte 0x75
    .byte (a_104d06 - . - 1) & 0xff
a_104c8e:
    lea rcx, [rsp + 0x40]
a_104c93:
    lea rsi, [rbx + 0x15]
a_104c97:
    mov r8, r13
a_104c9a:
    mov edx, 8
a_104c9f:
    mov rdi, rbp
a_104ca2:
    call a_103d36
a_104ca7:
    test eax, eax
a_104ca9:
    .byte 0x75
    .byte (a_104d06 - . - 1) & 0xff
a_104cab:
    mov rdx, qword ptr [rip + d_18c0fc]
a_104cb2:
    xor ecx, ecx
a_104cb4:
    mov rdi, qword ptr [rbp + 0x10]
a_104cb8:
    xor esi, esi
a_104cba:
    mov r9d, 0x80000
a_104cc0:
    push rax
a_104cc1:
    mov r8, r15
a_104cc4:
    push 0
a_104cc6:
    add rdx, rbx
a_104cc9:
    push 0
a_104ccb:
    push 0
a_104ccd:
    push 0
a_104ccf:
    push 0
a_104cd1:
    call qword ptr [rip + 0x97c69]
a_104cd7:
    add rsp, 0x30
a_104cdb:
    test eax, eax
a_104cdd:
    lea r14, [rsp + 0x27]
a_104ce2:
    .byte 0x75
    .byte (a_104d06 - . - 1) & 0xff
a_104ce4:
    cmp byte ptr [rsp + 0x27], 0
a_104ce9:
    .byte 0x75
    .byte (a_104d09 - . - 1) & 0xff
a_104ceb:
    lea rsi, [rbx + 0xc]
a_104cef:
    mov r8, r13
a_104cf2:
    mov rcx, r14
a_104cf5:
    mov edx, 1
a_104cfa:
    mov rdi, rbp
a_104cfd:
    call a_103d2a
a_104d02:
    test eax, eax
a_104d04:
    .byte 0x74
    .byte (a_104ce4 - . - 1) & 0xff
a_104d06:
    mov r12d, eax
a_104d09:
    mov rsi, qword ptr [rsp + 0x28]
a_104d0e:
    test rsi, rsi
a_104d11:
    .byte 0x74
    .byte (a_104d1f - . - 1) & 0xff
a_104d13:
    mov rdx, qword ptr [rsp]
a_104d17:
    mov rdi, rbp
a_104d1a:
    call a_103e16
a_104d1f:
    mov rsi, qword ptr [rsp + 0x30]
a_104d24:
    test rsi, rsi
a_104d27:
    .byte 0x74
    .byte (a_104d36 - . - 1) & 0xff
a_104d29:
    mov edx, 0x80000
a_104d2e:
    mov rdi, rbp
a_104d31:
    call a_103e16
a_104d36:
    add rsp, 0x218
a_104d3d:
    mov eax, r12d
a_104d40:
    pop rbx
a_104d41:
    pop rbp
a_104d42:
    pop r12
a_104d44:
    pop r13
a_104d46:
    pop r14
a_104d48:
    pop r15
a_104d4a:
    ret
