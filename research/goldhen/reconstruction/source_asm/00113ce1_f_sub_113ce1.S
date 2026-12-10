/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_113ce1, "ax"
    .globl f_sub_113ce1
f_sub_113ce1:
    .globl a_113ce1
a_113ce1:
    endbr64
a_113ce5:
    test rdi, rdi
a_113ce8:
    mov rdx, rsi
a_113ceb:
    .byte 0x0f, 0x84
    .long a_113dbc - . - 4
a_113cf1:
    mov rax, qword ptr [rdi + 0x40]
a_113cf5:
    mov rcx, qword ptr [rdi + 0x48]
a_113cf9:
    test rax, rax
a_113cfc:
    .byte 0x0f, 0x84
    .long a_113dbc - . - 4
a_113d02:
    test rcx, rcx
a_113d05:
    .byte 0x0f, 0x84
    .long a_113dbc - . - 4
a_113d0b:
    test rdx, rdx
a_113d0e:
    mov rsi, qword ptr [rax + 0x118]
a_113d15:
    .byte 0x74
    .byte (a_113d65 - . - 1) & 0xff
a_113d17:
    mov edi, dword ptr [rax + 4]
a_113d1a:
    mov dword ptr [rdx], edi
a_113d1c:
    mov edi, dword ptr [rax + 8]
a_113d1f:
    mov dword ptr [rdx + 4], edi
a_113d22:
    mov edi, dword ptr [rax + 0x14]
a_113d25:
    mov dword ptr [rdx + 8], edi
a_113d28:
    mov edi, dword ptr [rsi]
a_113d2a:
    mov dword ptr [rdx + 0xc], edi
a_113d2d:
    mov rdi, qword ptr [rax + 0x58]
a_113d31:
    mov qword ptr [rdx + 0x10], rdi
a_113d35:
    mov rdi, qword ptr [rax + 0x30]
a_113d39:
    mov qword ptr [rdx + 0x28], rdi
a_113d3d:
    mov rdi, qword ptr [rax + 0x60]
a_113d41:
    mov qword ptr [rdx + 0x18], rdi
a_113d45:
    mov rdi, qword ptr [rax + 0x68]
a_113d49:
    mov qword ptr [rdx + 0x20], rdi
a_113d4d:
    mov rdi, qword ptr [rcx + 0x10]
a_113d51:
    mov qword ptr [rdx + 0x30], rdi
a_113d55:
    mov rdi, qword ptr [rcx + 0x20]
a_113d59:
    mov qword ptr [rdx + 0x38], rdi
a_113d5d:
    mov rdi, qword ptr [rcx + 0x18]
a_113d61:
    mov qword ptr [rdx + 0x40], rdi
a_113d65:
    mov rdx, qword ptr [rip + 0x88a2c]
a_113d6c:
    mov qword ptr [rax + 4], 0
a_113d74:
    mov dword ptr [rax + 0x14], 0
a_113d7b:
    mov dword ptr [rsi], 0
a_113d81:
    movabs rsi, 0x3801000000000013
a_113d8b:
    mov qword ptr [rax + 0x58], rsi
a_113d8f:
    mov rdx, qword ptr [rdx]
a_113d92:
    mov qword ptr [rax + 0x60], 0xffffffffffffffff
a_113d9a:
    mov qword ptr [rax + 0x68], 0xffffffffffffffff
a_113da2:
    mov qword ptr [rax + 0x30], rdx
a_113da6:
    mov rax, qword ptr [rip + 0x889e3]
a_113dad:
    mov rax, qword ptr [rax]
a_113db0:
    mov qword ptr [rcx + 0x20], rax
a_113db4:
    mov qword ptr [rcx + 0x18], rax
a_113db8:
    mov qword ptr [rcx + 0x10], rax
a_113dbc:
    ret
