/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_130d90, "ax"
    .globl f_sub_130d90
f_sub_130d90:
    .globl a_130d90
a_130d90:
    endbr64
a_130d94:
    test rdi, rdi
a_130d97:
    push r15
a_130d99:
    push r14
a_130d9b:
    push r13
a_130d9d:
    push r12
a_130d9f:
    push rbp
a_130da0:
    push rbx
a_130da1:
    push r8
a_130da3:
    .byte 0x74
    .byte (a_130dbc - . - 1) & 0xff
a_130da5:
    test rsi, rsi
a_130da8:
    mov rbp, rdi
a_130dab:
    mov rbx, rsi
a_130dae:
    .byte 0x75
    .byte (a_130dc4 - . - 1) & 0xff
a_130db0:
    test rdi, rdi
a_130db3:
    .byte 0x74
    .byte (a_130dbc - . - 1) & 0xff
a_130db5:
    mov dword ptr [rdi + 0x1c], 0x11
a_130dbc:
    xor r12d, r12d
a_130dbf:
    .byte 0xe9
    .long a_130e72 - . - 4
a_130dc4:
    mov r15, rdx
a_130dc7:
    mov r13d, ecx
a_130dca:
    mov rdi, rsi
a_130dcd:
    call qword ptr [rip + d_18a538]
a_130dd3:
    test r15, r15
a_130dd6:
    mov r14, rax
a_130dd9:
    .byte 0x75
    .byte (a_130e19 - . - 1) & 0xff
a_130ddb:
    xor esi, esi
a_130ddd:
    mov edx, 2
a_130de2:
    mov rdi, rbx
a_130de5:
    call qword ptr [rip + d_18a528]
a_130deb:
    test eax, eax
a_130ded:
    mov r12d, eax
a_130df0:
    .byte 0x74
    .byte (a_130dfb - . - 1) & 0xff
a_130df2:
    mov dword ptr [rbp + 0x1c], 0x16
a_130df9:
    .byte 0xeb
    .byte (a_130dbc - . - 1) & 0xff
a_130dfb:
    mov rdi, rbx
a_130dfe:
    call qword ptr [rip + d_18a538]
a_130e04:
    sub rax, r14
a_130e07:
    cmp rax, 0x15
a_130e0b:
    mov r15, rax
a_130e0e:
    .byte 0x77
    .byte (a_130e19 - . - 1) & 0xff
a_130e10:
    mov dword ptr [rbp + 0x1c], 8
a_130e17:
    .byte 0xeb
    .byte (a_130e72 - . - 1) & 0xff
a_130e19:
    mov esi, r13d
a_130e1c:
    mov rdi, rbp
a_130e1f:
    call a_12bf4b
a_130e24:
    test eax, eax
a_130e26:
    .byte 0x74
    .byte (a_130dbc - . - 1) & 0xff
a_130e28:
    lea rax, [rip - 0x53c7]
a_130e2f:
    mov dword ptr [rbp + 0x18], 5
a_130e36:
    mov qword ptr [rbp + 0x48], rax
a_130e3a:
    mov rax, qword ptr [rbp + 0x68]
a_130e3e:
    mov qword ptr [rbp + 0x60], rbp
a_130e42:
    mov esi, r13d
a_130e45:
    mov rdi, rbp
a_130e48:
    mov qword ptr [rax + 0x70], rbx
a_130e4c:
    mov qword ptr [rbp], r15
a_130e50:
    mov qword ptr [rax + 0x78], r14
a_130e54:
    call a_12c58a
a_130e59:
    test eax, eax
a_130e5b:
    mov r12d, eax
a_130e5e:
    .byte 0x75
    .byte (a_130e6c - . - 1) & 0xff
a_130e60:
    xor esi, esi
a_130e62:
    mov rdi, rbp
a_130e65:
    call a_12b92b
a_130e6a:
    .byte 0xeb
    .byte (a_130e72 - . - 1) & 0xff
a_130e6c:
    mov r12d, 1
a_130e72:
    pop rdx
a_130e73:
    mov eax, r12d
a_130e76:
    pop rbx
a_130e77:
    pop rbp
a_130e78:
    pop r12
a_130e7a:
    pop r13
a_130e7c:
    pop r14
a_130e7e:
    pop r15
a_130e80:
    ret
