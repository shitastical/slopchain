/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_131cc0, "ax"
    .globl f_sub_131cc0
f_sub_131cc0:
    .globl a_131cc0
a_131cc0:
    endbr64
a_131cc4:
    xor eax, eax
a_131cc6:
    test rdi, rdi
a_131cc9:
    .byte 0x0f, 0x84
    .long a_131dd8 - . - 4
a_131ccf:
    push rbp
a_131cd0:
    push rbx
a_131cd1:
    push rcx
a_131cd2:
    mov rbp, qword ptr [rdi + 0x68]
a_131cd6:
    mov rbx, rdi
a_131cd9:
    test rbp, rbp
a_131cdc:
    .byte 0x74
    .byte (a_131ce4 - . - 1) & 0xff
a_131cde:
    cmp dword ptr [rdi + 0x14], 1
a_131ce2:
    .byte 0x74
    .byte (a_131ced - . - 1) & 0xff
a_131ce4:
    mov dword ptr [rbx + 0x1c], 0x18
a_131ceb:
    .byte 0xeb
    .byte (a_131d0d - . - 1) & 0xff
a_131ced:
    bt edx, 0xe
a_131cf1:
    mov eax, dword ptr [rbp + 0x64]
a_131cf4:
    .byte 0x73
    .byte (a_131cfc - . - 1) & 0xff
a_131cf6:
    test eax, eax
a_131cf8:
    .byte 0x74
    .byte (a_131ce4 - . - 1) & 0xff
a_131cfa:
    .byte 0xeb
    .byte (a_131d00 - . - 1) & 0xff
a_131cfc:
    test eax, eax
a_131cfe:
    .byte 0x74
    .byte (a_131d14 - . - 1) & 0xff
a_131d00:
    cmp dword ptr [rbx + 0x10], -1
a_131d04:
    .byte 0x75
    .byte (a_131d3a - . - 1) & 0xff
a_131d06:
    mov dword ptr [rbx + 0x1c], 2
a_131d0d:
    xor eax, eax
a_131d0f:
    .byte 0xe9
    .long a_131dd4 - . - 4
a_131d14:
    cmp dword ptr [rdi + 0x10], 0xffff
a_131d1b:
    .byte 0x74
    .byte (a_131d06 - . - 1) & 0xff
a_131d1d:
    mov rcx, qword ptr [rdi]
a_131d20:
    lea rdx, [rcx + 0x4c]
a_131d24:
    mov ecx, 0xffffffff
a_131d29:
    cmp rdx, rcx
a_131d2c:
    .byte 0x76
    .byte (a_131d3a - . - 1) & 0xff
a_131d2e:
    mov dword ptr [rdi + 0x1c], 3
a_131d35:
    .byte 0xe9
    .long a_131dd4 - . - 4
a_131d3a:
    cmp qword ptr [rbp + 0x70], 0
a_131d3f:
    .byte 0x74
    .byte (a_131d5b - . - 1) & 0xff
a_131d41:
    cmp qword ptr [rbx + 0x60], rbx
a_131d45:
    .byte 0x75
    .byte (a_131ce4 - . - 1) & 0xff
a_131d47:
    cmp dword ptr [rbx + 0x18], 4
a_131d4b:
    .byte 0x75
    .byte (a_131d52 - . - 1) & 0xff
a_131d4d:
    test rsi, rsi
a_131d50:
    .byte 0x74
    .byte (a_131ce4 - . - 1) & 0xff
a_131d52:
    lea rax, [rip - 0x605e]
a_131d59:
    .byte 0xeb
    .byte (a_131d84 - . - 1) & 0xff
a_131d5b:
    cmp qword ptr [rbp + 0x80], 0
a_131d63:
    .byte 0x74
    .byte (a_131d92 - . - 1) & 0xff
a_131d65:
    cmp qword ptr [rbx + 0x60], rbx
a_131d69:
    .byte 0x0f, 0x85
    .long a_131ce4 - . - 4
a_131d6f:
    mov rax, qword ptr [rbp + 0x88]
a_131d76:
    mov qword ptr [rbp + 0x90], rax
a_131d7d:
    lea rax, [rip + d_12baf6]
a_131d84:
    mov qword ptr [rbx + 0x50], rax
a_131d88:
    mov qword ptr [rbx + 0x58], 0
a_131d90:
    .byte 0xeb
    .byte (a_131d9d - . - 1) & 0xff
a_131d92:
    cmp qword ptr [rbx + 0x50], 0
a_131d97:
    .byte 0x0f, 0x84
    .long a_131ce4 - . - 4
a_131d9d:
    mov rax, qword ptr [rbx + 8]
a_131da1:
    mov qword ptr [rbx + 8], 0
a_131da9:
    mov rsi, qword ptr [rbp + 0x40]
a_131dad:
    mov rdi, qword ptr [rbx + 0x40]
a_131db1:
    mov qword ptr [rbx], rax
a_131db4:
    call qword ptr [rbx + 0x30]
a_131db7:
    lea rdi, [rbp + 0x40]
a_131dbb:
    mov edx, 0x20
a_131dc0:
    xor esi, esi
a_131dc2:
    call qword ptr [rip + d_18a650]
a_131dc8:
    mov dword ptr [rbx + 0x14], 2
a_131dcf:
    mov eax, 1
a_131dd4:
    pop rdx
a_131dd5:
    pop rbx
a_131dd6:
    pop rbp
a_131dd7:
    ret
a_131dd8:
    ret
