/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_131b0a, "ax"
    .globl f_sub_131b0a
f_sub_131b0a:
    .globl a_131b0a
a_131b0a:
    endbr64
a_131b0e:
    lea rax, [rip - 0x5e1a]
a_131b15:
    bt edx, 0xf
a_131b19:
    push rbp
a_131b1a:
    push rbx
a_131b1b:
    mov rbp, rsi
a_131b1e:
    push rcx
a_131b1f:
    mov rbx, rdi
a_131b22:
    mov qword ptr [rdi + 0x50], rax
a_131b26:
    mov qword ptr [rdi + 0x58], 0
a_131b2e:
    .byte 0x73
    .byte (a_131b3b - . - 1) & 0xff
a_131b30:
    lea rax, [rip - 0x60cf]
a_131b37:
    mov qword ptr [rdi + 0x48], rax
a_131b3b:
    mov qword ptr [rbx + 0x60], rbx
a_131b3f:
    xor esi, esi
a_131b41:
    mov rdi, rbx
a_131b44:
    call a_131933
a_131b49:
    test eax, eax
a_131b4b:
    .byte 0x74
    .byte (a_131b72 - . - 1) & 0xff
a_131b4d:
    mov rax, qword ptr [rbx + 0x68]
a_131b51:
    mov rdi, rbp
a_131b54:
    mov qword ptr [rax + 0x70], rbp
a_131b58:
    call qword ptr [rip + d_18a538]
a_131b5e:
    mov rdx, qword ptr [rbx + 0x68]
a_131b62:
    mov qword ptr [rdx + 0x78], rax
a_131b66:
    mov eax, 1
a_131b6b:
    mov dword ptr [rbx + 0x18], 5
a_131b72:
    pop rdx
a_131b73:
    pop rbx
a_131b74:
    pop rbp
a_131b75:
    ret
