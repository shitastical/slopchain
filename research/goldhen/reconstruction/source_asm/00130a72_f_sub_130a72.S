/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_130a72, "ax"
    .globl f_sub_130a72
f_sub_130a72:
    .globl a_130a72
a_130a72:
    endbr64
a_130a76:
    test rsi, rsi
a_130a79:
    push r13
a_130a7b:
    push r12
a_130a7d:
    push rbp
a_130a7e:
    mov rbp, rdi
a_130a81:
    push rbx
a_130a82:
    push r8
a_130a84:
    .byte 0x75
    .byte (a_130a94 - . - 1) & 0xff
a_130a86:
    test rdi, rdi
a_130a89:
    .byte 0x74
    .byte (a_130aa9 - . - 1) & 0xff
a_130a8b:
    mov dword ptr [rdi + 0x1c], 0x18
a_130a92:
    .byte 0xeb
    .byte (a_130aa9 - . - 1) & 0xff
a_130a94:
    cmp rdx, 0x15
a_130a98:
    mov r12, rdx
a_130a9b:
    .byte 0x77
    .byte (a_130aae - . - 1) & 0xff
a_130a9d:
    test rdi, rdi
a_130aa0:
    .byte 0x74
    .byte (a_130aa9 - . - 1) & 0xff
a_130aa2:
    mov dword ptr [rdi + 0x1c], 8
a_130aa9:
    xor r12d, r12d
a_130aac:
    .byte 0xeb
    .byte (a_130b17 - . - 1) & 0xff
a_130aae:
    mov rbx, rsi
a_130ab1:
    mov esi, ecx
a_130ab3:
    mov r13d, ecx
a_130ab6:
    call a_12bf4b
a_130abb:
    test eax, eax
a_130abd:
    .byte 0x74
    .byte (a_130aa9 - . - 1) & 0xff
a_130abf:
    lea rax, [rip + d_12ba2a]
a_130ac6:
    mov qword ptr [rbp], r12
a_130aca:
    mov qword ptr [rbp + 0x48], rax
a_130ace:
    mov rax, qword ptr [rbp + 0x68]
a_130ad2:
    mov dword ptr [rbp + 0x18], 2
a_130ad9:
    mov qword ptr [rbp + 0x60], rbp
a_130add:
    mov esi, r13d
a_130ae0:
    mov qword ptr [rbp + 0x58], 0
a_130ae8:
    mov rdi, rbp
a_130aeb:
    mov qword ptr [rax + 0x88], r12
a_130af2:
    mov qword ptr [rax + 0x80], rbx
a_130af9:
    call a_12c58a
a_130afe:
    test eax, eax
a_130b00:
    mov r12d, eax
a_130b03:
    .byte 0x75
    .byte (a_130b11 - . - 1) & 0xff
a_130b05:
    xor esi, esi
a_130b07:
    mov rdi, rbp
a_130b0a:
    call a_12b92b
a_130b0f:
    .byte 0xeb
    .byte (a_130b17 - . - 1) & 0xff
a_130b11:
    mov r12d, 1
a_130b17:
    pop rdx
a_130b18:
    mov eax, r12d
a_130b1b:
    pop rbx
a_130b1c:
    pop rbp
a_130b1d:
    pop r12
a_130b1f:
    pop r13
a_130b21:
    ret
