/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_131b76, "ax"
    .globl f_sub_131b76
f_sub_131b76:
    .globl a_131b76
a_131b76:
    endbr64
a_131b7a:
    xor eax, eax
a_131b7c:
    test rdi, rdi
a_131b7f:
    push rbp
a_131b80:
    push rbx
a_131b81:
    mov rbx, rdi
a_131b84:
    push rcx
a_131b85:
    .byte 0x0f, 0x84
    .long a_131cbc - . - 4
a_131b8b:
    mov rbp, qword ptr [rdi + 0x68]
a_131b8f:
    test rbp, rbp
a_131b92:
    .byte 0x74
    .byte (a_131b9a - . - 1) & 0xff
a_131b94:
    cmp dword ptr [rdi + 0x14], 1
a_131b98:
    .byte 0x74
    .byte (a_131ba3 - . - 1) & 0xff
a_131b9a:
    mov dword ptr [rbx + 0x1c], 0x18
a_131ba1:
    .byte 0xeb
    .byte (a_131bc6 - . - 1) & 0xff
a_131ba3:
    bt edx, 0xe
a_131ba7:
    mov eax, dword ptr [rbp + 0x64]
a_131baa:
    mov rdi, rsi
a_131bad:
    .byte 0x73
    .byte (a_131bb5 - . - 1) & 0xff
a_131baf:
    test eax, eax
a_131bb1:
    .byte 0x74
    .byte (a_131b9a - . - 1) & 0xff
a_131bb3:
    .byte 0xeb
    .byte (a_131bb9 - . - 1) & 0xff
a_131bb5:
    test eax, eax
a_131bb7:
    .byte 0x74
    .byte (a_131bcd - . - 1) & 0xff
a_131bb9:
    cmp dword ptr [rbx + 0x10], -1
a_131bbd:
    .byte 0x75
    .byte (a_131bf3 - . - 1) & 0xff
a_131bbf:
    mov dword ptr [rbx + 0x1c], 2
a_131bc6:
    xor eax, eax
a_131bc8:
    .byte 0xe9
    .long a_131cbc - . - 4
a_131bcd:
    cmp dword ptr [rbx + 0x10], 0xffff
a_131bd4:
    .byte 0x74
    .byte (a_131bbf - . - 1) & 0xff
a_131bd6:
    mov rcx, qword ptr [rbx]
a_131bd9:
    lea rdx, [rcx + 0x4c]
a_131bdd:
    mov ecx, 0xffffffff
a_131be2:
    cmp rdx, rcx
a_131be5:
    .byte 0x76
    .byte (a_131bf3 - . - 1) & 0xff
a_131be7:
    mov dword ptr [rbx + 0x1c], 3
a_131bee:
    .byte 0xe9
    .long a_131cbc - . - 4
a_131bf3:
    mov rdx, qword ptr [rbp + 0x70]
a_131bf7:
    test rdx, rdx
a_131bfa:
    .byte 0x74
    .byte (a_131c3f - . - 1) & 0xff
a_131bfc:
    cmp qword ptr [rbx + 0x60], rbx
a_131c00:
    .byte 0x75
    .byte (a_131b9a - . - 1) & 0xff
a_131c02:
    cmp dword ptr [rbx + 0x18], 4
a_131c06:
    .byte 0x75
    .byte (a_131c36 - . - 1) & 0xff
a_131c08:
    test rdi, rdi
a_131c0b:
    .byte 0x74
    .byte (a_131b9a - . - 1) & 0xff
a_131c0d:
    lea rsi, [rip + d_188e8a]
a_131c14:
    call qword ptr [rip + d_18a578]
a_131c1a:
    test rax, rax
a_131c1d:
    mov qword ptr [rbp + 0x70], rax
a_131c21:
    .byte 0x75
    .byte (a_131c36 - . - 1) & 0xff
a_131c23:
    xor esi, esi
a_131c25:
    mov rdi, rbx
a_131c28:
    call a_12b92b
a_131c2d:
    mov dword ptr [rbx + 0x1c], 0x11
a_131c34:
    .byte 0xeb
    .byte (a_131bc6 - . - 1) & 0xff
a_131c36:
    lea rax, [rip - 0x5f42]
a_131c3d:
    .byte 0xeb
    .byte (a_131c68 - . - 1) & 0xff
a_131c3f:
    cmp qword ptr [rbp + 0x80], 0
a_131c47:
    .byte 0x74
    .byte (a_131c76 - . - 1) & 0xff
a_131c49:
    cmp qword ptr [rbx + 0x60], rbx
a_131c4d:
    .byte 0x0f, 0x85
    .long a_131b9a - . - 4
a_131c53:
    mov rax, qword ptr [rbp + 0x88]
a_131c5a:
    mov qword ptr [rbp + 0x90], rax
a_131c61:
    lea rax, [rip + d_12baf6]
a_131c68:
    mov qword ptr [rbx + 0x50], rax
a_131c6c:
    mov qword ptr [rbx + 0x58], 0
a_131c74:
    .byte 0xeb
    .byte (a_131c81 - . - 1) & 0xff
a_131c76:
    cmp qword ptr [rbx + 0x50], 0
a_131c7b:
    .byte 0x0f, 0x84
    .long a_131b9a - . - 4
a_131c81:
    mov rax, qword ptr [rbx + 8]
a_131c85:
    mov qword ptr [rbx + 8], 0
a_131c8d:
    mov rbp, qword ptr [rbx + 0x68]
a_131c91:
    mov rdi, qword ptr [rbx + 0x40]
a_131c95:
    mov qword ptr [rbx], rax
a_131c98:
    mov rsi, qword ptr [rbp + 0x40]
a_131c9c:
    call qword ptr [rbx + 0x30]
a_131c9f:
    lea rdi, [rbp + 0x40]
a_131ca3:
    mov edx, 0x20
a_131ca8:
    xor esi, esi
a_131caa:
    call qword ptr [rip + d_18a650]
a_131cb0:
    mov dword ptr [rbx + 0x14], 2
a_131cb7:
    mov eax, 1
a_131cbc:
    pop rdx
a_131cbd:
    pop rbx
a_131cbe:
    pop rbp
a_131cbf:
    ret
