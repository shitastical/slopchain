/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_102a4d, "ax"
    .globl f_shellcore_sce_shell_core_patches
f_shellcore_sce_shell_core_patches:
    .globl a_102a4d
a_102a4d:
    endbr64
a_102a51:
    push r15
a_102a53:
    push r14
a_102a55:
    push r13
a_102a57:
    push r12
a_102a59:
    push rbp
a_102a5a:
    push rbx
a_102a5b:
    sub rsp, 0x248
a_102a62:
    xor eax, eax
a_102a64:
    call a_113620
a_102a69:
    lea rdi, [rsp + 0x78]
a_102a6e:
    movzx esi, ax
a_102a71:
    call a_105ffe
a_102a76:
    mov eax, dword ptr [rsp + 0x134]
a_102a7d:
    mov rdx, qword ptr [rip + 0x99d3c]
a_102a84:
    mov r14d, dword ptr [rsp + 0x130]
a_102a8c:
    mov dword ptr [rsp], eax
a_102a8f:
    mov eax, dword ptr [rsp + 0x138]
a_102a96:
    test rdx, rdx
a_102a99:
    mov dword ptr [rsp + 4], eax
a_102a9d:
    mov eax, dword ptr [rsp + 0x13c]
a_102aa4:
    mov dword ptr [rsp + 8], eax
a_102aa8:
    mov eax, dword ptr [rsp + 0x140]
a_102aaf:
    mov dword ptr [rsp + 0xc], eax
a_102ab3:
    mov eax, dword ptr [rsp + 0x144]
a_102aba:
    mov dword ptr [rsp + 0x10], eax
a_102abe:
    mov eax, dword ptr [rsp + 0x148]
a_102ac5:
    mov dword ptr [rsp + 0x14], eax
a_102ac9:
    mov eax, dword ptr [rsp + 0x14c]
a_102ad0:
    mov dword ptr [rsp + 0x18], eax
a_102ad4:
    mov eax, dword ptr [rsp + 0x150]
a_102adb:
    mov dword ptr [rsp + 0x1c], eax
a_102adf:
    mov eax, dword ptr [rsp + 0x154]
a_102ae6:
    mov dword ptr [rsp + 0x20], eax
a_102aea:
    .byte 0x75
    .byte (a_102b60 - . - 1) & 0xff
a_102aec:
    mov rax, qword ptr [rsp + 0xe8]
a_102af4:
    lea rdi, [rip + d_19ad44]
a_102afb:
    mov qword ptr [rsp + 0x40], 0
a_102b04:
    mov qword ptr [rsp + 0x48], 0
a_102b0d:
    mov dword ptr [rsp + 0x33], 0xc0ffc031
a_102b15:
    mov qword ptr [rsp + 0x58], rax
a_102b1a:
    mov rax, qword ptr [rsp + 0xf0]
a_102b22:
    mov byte ptr [rsp + 0x37], 0x90
a_102b27:
    mov qword ptr [rsp + 0x60], rax
a_102b2c:
    mov rax, qword ptr [rsp + 0xf8]
a_102b34:
    mov qword ptr [rsp + 0x68], rax
a_102b39:
    mov rax, qword ptr [rsp + 0x100]
a_102b41:
    mov qword ptr [rsp + 0x70], rax
a_102b46:
    mov eax, dword ptr [rsp + 0x12c]
a_102b4d:
    mov dword ptr [rsp + 0x24], eax
a_102b51:
    call a_103965
a_102b56:
    test rax, rax
a_102b59:
    mov rbp, rax
a_102b5c:
    .byte 0x75
    .byte (a_102b70 - . - 1) & 0xff
a_102b5e:
    .byte 0xeb
    .byte (a_102bbf - . - 1) & 0xff
a_102b60:
    xor eax, eax
a_102b62:
    xor r12d, r12d
a_102b65:
    call rdx
a_102b67:
    test eax, eax
a_102b69:
    .byte 0x74
    .byte (a_102aec - . - 1) & 0xff
a_102b6b:
    .byte 0xe9
    .long a_102ed9 - . - 4
a_102b70:
    lea rdx, [rsp + 0x48]
a_102b75:
    lea rsi, [rsp + 0x40]
a_102b7a:
    mov rdi, rax
a_102b7d:
    call a_1039ef
a_102b82:
    test eax, eax
a_102b84:
    mov r12d, eax
a_102b87:
    .byte 0x0f, 0x85
    .long a_102eca - . - 4
a_102b8d:
    mov rcx, qword ptr [rsp + 0x48]
a_102b92:
    xor edx, edx
a_102b94:
    mov rax, qword ptr [rsp + 0x40]
a_102b99:
    cmp rcx, rdx
a_102b9c:
    .byte 0x74
    .byte (a_102bbf - . - 1) & 0xff
a_102b9e:
    mov rsi, rax
a_102ba1:
    add rax, 0x3a
a_102ba5:
    cmp word ptr [rax - 2], 5
a_102baa:
    .byte 0x75
    .byte (a_102bc8 - . - 1) & 0xff
a_102bac:
    mov rbx, qword ptr [rsi + 0x20]
a_102bb0:
    xor r10d, r10d
a_102bb3:
    lea r15, [rip + d_19ad51]
a_102bba:
    test rbx, rbx
a_102bbd:
    .byte 0x75
    .byte (a_102bdb - . - 1) & 0xff
a_102bbf:
    or r12d, 0xffffffff
a_102bc3:
    .byte 0xe9
    .long a_102eca - . - 4
a_102bc8:
    inc rdx
a_102bcb:
    .byte 0xeb
    .byte (a_102b99 - . - 1) & 0xff
a_102bcd:
    mov r10, qword ptr [rsp + 0x28]
a_102bd2:
    inc r10
a_102bd5:
    cmp r10, 8
a_102bd9:
    .byte 0x74
    .byte (a_102c0c - . - 1) & 0xff
a_102bdb:
    mov esi, dword ptr [rsp + r10*4 + 0x58]
a_102be0:
    lea r13, [rsp + 0x38]
a_102be5:
    mov r8, r13
a_102be8:
    mov rcx, r15
a_102beb:
    mov edx, 5
a_102bf0:
    mov rdi, rbp
a_102bf3:
    mov qword ptr [rsp + 0x28], r10
a_102bf8:
    add rsi, rbx
a_102bfb:
    call a_103d36
a_102c00:
    test eax, eax
a_102c02:
    mov r12d, eax
a_102c05:
    .byte 0x74
    .byte (a_102bcd - . - 1) & 0xff
a_102c07:
    .byte 0xe9
    .long a_102eca - . - 4
a_102c0c:
    mov esi, dword ptr [rsp + 0x108]
a_102c13:
    lea rcx, [rsp + 0x33]
a_102c18:
    mov r8, r13
a_102c1b:
    mov edx, 5
a_102c20:
    mov rdi, rbp
a_102c23:
    add rsi, rbx
a_102c26:
    call a_103d36
a_102c2b:
    test eax, eax
a_102c2d:
    mov r12d, eax
a_102c30:
    .byte 0x0f, 0x85
    .long a_102eca - . - 4
a_102c36:
    mov esi, dword ptr [rsp + 0x10c]
a_102c3d:
    mov r8, r13
a_102c40:
    lea rcx, [rip + d_19ad57]
a_102c47:
    mov edx, 4
a_102c4c:
    mov rdi, rbp
a_102c4f:
    add rsi, rbx
a_102c52:
    call a_103d36
a_102c57:
    test eax, eax
a_102c59:
    mov r12d, eax
a_102c5c:
    .byte 0x0f, 0x85
    .long a_102eca - . - 4
a_102c62:
    mov esi, dword ptr [rsp + 0x124]
a_102c69:
    mov r8, r13
a_102c6c:
    lea rcx, [rip + d_19a980]
a_102c73:
    mov edx, 5
a_102c78:
    mov rdi, rbp
a_102c7b:
    add rsi, rbx
a_102c7e:
    call a_103d36
a_102c83:
    test eax, eax
a_102c85:
    mov r12d, eax
a_102c88:
    .byte 0x0f, 0x85
    .long a_102eca - . - 4
a_102c8e:
    mov esi, dword ptr [rsp + 0x128]
a_102c95:
    mov r8, r13
a_102c98:
    lea rcx, [rip + d_19a986]
a_102c9f:
    mov edx, 1
a_102ca4:
    mov rdi, rbp
a_102ca7:
    add rsi, rbx
a_102caa:
    call a_103d36
a_102caf:
    test eax, eax
a_102cb1:
    mov r12d, eax
a_102cb4:
    .byte 0x0f, 0x85
    .long a_102eca - . - 4
a_102cba:
    mov esi, dword ptr [rsp + 0x24]
a_102cbe:
    mov r8, r13
a_102cc1:
    lea rcx, [rip + d_19ad5c]
a_102cc8:
    mov edx, 1
a_102ccd:
    mov rdi, rbp
a_102cd0:
    add rsi, rbx
a_102cd3:
    call a_103d36
a_102cd8:
    test eax, eax
a_102cda:
    mov r12d, eax
a_102cdd:
    .byte 0x0f, 0x85
    .long a_102eca - . - 4
a_102ce3:
    test r14d, r14d
a_102ce6:
    .byte 0x75
    .byte (a_102cf0 - . - 1) & 0xff
a_102ce8:
    cmp dword ptr [rsp], 0
a_102cec:
    .byte 0x74
    .byte (a_102d39 - . - 1) & 0xff
a_102cee:
    .byte 0xeb
    .byte (a_102d12 - . - 1) & 0xff
a_102cf0:
    mov esi, r14d
a_102cf3:
    mov r8, r13
a_102cf6:
    add rsi, rbx
a_102cf9:
    mov rcx, r15
a_102cfc:
    mov edx, 5
a_102d01:
    mov rdi, rbp
a_102d04:
    call a_103d36
a_102d09:
    test eax, eax
a_102d0b:
    .byte 0x74
    .byte (a_102ce8 - . - 1) & 0xff
a_102d0d:
    .byte 0xe9
    .long a_102ec7 - . - 4
a_102d12:
    mov esi, dword ptr [rsp]
a_102d15:
    lea r8, [rsp + 0x38]
a_102d1a:
    lea rcx, [rip + d_19ad5e]
a_102d21:
    mov edx, 5
a_102d26:
    mov rdi, rbp
a_102d29:
    add rsi, rbx
a_102d2c:
    call a_103d36
a_102d31:
    test eax, eax
a_102d33:
    .byte 0x0f, 0x85
    .long a_102ec7 - . - 4
a_102d39:
    cmp dword ptr [rsp + 4], 0
a_102d3e:
    .byte 0x74
    .byte (a_102d68 - . - 1) & 0xff
a_102d40:
    mov esi, dword ptr [rsp + 4]
a_102d44:
    lea r8, [rsp + 0x38]
a_102d49:
    lea rcx, [rip + d_19ad65]
a_102d50:
    mov edx, 3
a_102d55:
    mov rdi, rbp
a_102d58:
    add rsi, rbx
a_102d5b:
    call a_103d36
a_102d60:
    test eax, eax
a_102d62:
    .byte 0x0f, 0x85
    .long a_102ec7 - . - 4
a_102d68:
    cmp dword ptr [rsp + 8], 0
a_102d6d:
    .byte 0x74
    .byte (a_102d97 - . - 1) & 0xff
a_102d6f:
    mov esi, dword ptr [rsp + 8]
a_102d73:
    lea r8, [rsp + 0x38]
a_102d78:
    lea rcx, [rip + d_19ad64]
a_102d7f:
    mov edx, 4
a_102d84:
    mov rdi, rbp
a_102d87:
    add rsi, rbx
a_102d8a:
    call a_103d36
a_102d8f:
    test eax, eax
a_102d91:
    .byte 0x0f, 0x85
    .long a_102ec7 - . - 4
a_102d97:
    cmp dword ptr [rsp + 0xc], 0
a_102d9c:
    .byte 0x74
    .byte (a_102dc6 - . - 1) & 0xff
a_102d9e:
    mov esi, dword ptr [rsp + 0xc]
a_102da2:
    lea r8, [rsp + 0x38]
a_102da7:
    lea rcx, [rip + d_19ad64]
a_102dae:
    mov edx, 4
a_102db3:
    mov rdi, rbp
a_102db6:
    add rsi, rbx
a_102db9:
    call a_103d36
a_102dbe:
    test eax, eax
a_102dc0:
    .byte 0x0f, 0x85
    .long a_102ec7 - . - 4
a_102dc6:
    cmp dword ptr [rsp + 0x10], 0
a_102dcb:
    .byte 0x74
    .byte (a_102e02 - . - 1) & 0xff
a_102dcd:
    mov esi, dword ptr [rsp + 0x10]
a_102dd1:
    movabs rax, 0xc3ffffffffc0c748
a_102ddb:
    lea rcx, [rsp + 0x50]
a_102de0:
    lea r8, [rsp + 0x38]
a_102de5:
    mov edx, 8
a_102dea:
    mov rdi, rbp
a_102ded:
    mov qword ptr [rsp + 0x50], rax
a_102df2:
    add rsi, rbx
a_102df5:
    call a_103d36
a_102dfa:
    test eax, eax
a_102dfc:
    .byte 0x0f, 0x85
    .long a_102ec7 - . - 4
a_102e02:
    cmp dword ptr [rsp + 0x14], 0
a_102e07:
    .byte 0x75
    .byte (a_102e12 - . - 1) & 0xff
a_102e09:
    cmp dword ptr [rsp + 0x18], 0
a_102e0e:
    .byte 0x74
    .byte (a_102e5f - . - 1) & 0xff
a_102e10:
    .byte 0xeb
    .byte (a_102e3b - . - 1) & 0xff
a_102e12:
    mov esi, dword ptr [rsp + 0x14]
a_102e16:
    lea r8, [rsp + 0x38]
a_102e1b:
    lea rcx, [rip + d_19ad64]
a_102e22:
    mov edx, 4
a_102e27:
    mov rdi, rbp
a_102e2a:
    add rsi, rbx
a_102e2d:
    call a_103d36
a_102e32:
    test eax, eax
a_102e34:
    .byte 0x74
    .byte (a_102e09 - . - 1) & 0xff
a_102e36:
    .byte 0xe9
    .long a_102ec7 - . - 4
a_102e3b:
    mov esi, dword ptr [rsp + 0x18]
a_102e3f:
    lea r8, [rsp + 0x38]
a_102e44:
    lea rcx, [rip + d_19ad59]
a_102e4b:
    mov edx, 2
a_102e50:
    mov rdi, rbp
a_102e53:
    add rsi, rbx
a_102e56:
    call a_103d36
a_102e5b:
    test eax, eax
a_102e5d:
    .byte 0x75
    .byte (a_102ec7 - . - 1) & 0xff
a_102e5f:
    cmp dword ptr [rsp + 0x1c], 0
a_102e64:
    .byte 0x74
    .byte (a_102e8a - . - 1) & 0xff
a_102e66:
    mov esi, dword ptr [rsp + 0x1c]
a_102e6a:
    lea r8, [rsp + 0x38]
a_102e6f:
    lea rcx, [rip + d_19ad5c]
a_102e76:
    mov edx, 1
a_102e7b:
    mov rdi, rbp
a_102e7e:
    add rsi, rbx
a_102e81:
    call a_103d36
a_102e86:
    test eax, eax
a_102e88:
    .byte 0x75
    .byte (a_102ec7 - . - 1) & 0xff
a_102e8a:
    cmp dword ptr [rsp + 0x20], 0
a_102e8f:
    .byte 0x74
    .byte (a_102eb6 - . - 1) & 0xff
a_102e91:
    mov eax, dword ptr [rsp + 0x20]
a_102e95:
    lea r8, [rsp + 0x38]
a_102e9a:
    lea rcx, [rip + d_19ad5c]
a_102ea1:
    mov edx, 1
a_102ea6:
    mov rdi, rbp
a_102ea9:
    lea rsi, [rbx + rax]
a_102ead:
    call a_103d36
a_102eb2:
    test eax, eax
a_102eb4:
    .byte 0x75
    .byte (a_102ec7 - . - 1) & 0xff
a_102eb6:
    lea rdi, [rip + d_19ad69]
a_102ebd:
    xor eax, eax
a_102ebf:
    call qword ptr [rip + 0x99acb]
a_102ec5:
    .byte 0xeb
    .byte (a_102eca - . - 1) & 0xff
a_102ec7:
    mov r12d, eax
a_102eca:
    mov rdi, qword ptr [rsp + 0x40]
a_102ecf:
    test rdi, rdi
a_102ed2:
    .byte 0x74
    .byte (a_102ed9 - . - 1) & 0xff
a_102ed4:
    call a_113eb1
a_102ed9:
    add rsp, 0x248
a_102ee0:
    mov eax, r12d
a_102ee3:
    pop rbx
a_102ee4:
    pop rbp
a_102ee5:
    pop r12
a_102ee7:
    pop r13
a_102ee9:
    pop r14
a_102eeb:
    pop r15
a_102eed:
    ret
