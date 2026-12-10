/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_130c60, "ax"
    .globl f_sub_130c60
f_sub_130c60:
    .globl a_130c60
a_130c60:
    endbr64
a_130c64:
    test rdi, rdi
a_130c67:
    push r15
a_130c69:
    push r14
a_130c6b:
    push r13
a_130c6d:
    push r12
a_130c6f:
    push rbp
a_130c70:
    mov rbp, rdi
a_130c73:
    push rbx
a_130c74:
    push r9
a_130c76:
    .byte 0x74
    .byte (a_130c8f - . - 1) & 0xff
a_130c78:
    test rsi, rsi
a_130c7b:
    mov rdi, rsi
a_130c7e:
    .byte 0x74
    .byte (a_130c8f - . - 1) & 0xff
a_130c80:
    lea rax, [r8 - 1]
a_130c84:
    mov rbx, r8
a_130c87:
    cmp rax, 0x14
a_130c8b:
    .byte 0x76
    .byte (a_130c9b - . - 1) & 0xff
a_130c8d:
    .byte 0xeb
    .byte (a_130ca4 - . - 1) & 0xff
a_130c8f:
    xor r12d, r12d
a_130c92:
    test rbp, rbp
a_130c95:
    .byte 0x0f, 0x84
    .long a_130d81 - . - 4
a_130c9b:
    mov dword ptr [rbp + 0x1c], 0x18
a_130ca2:
    .byte 0xeb
    .byte (a_130cc6 - . - 1) & 0xff
a_130ca4:
    mov r13d, edx
a_130ca7:
    mov r14, rcx
a_130caa:
    lea rsi, [rip + d_188e8a]
a_130cb1:
    call qword ptr [rip + d_18a580]
a_130cb7:
    test rax, rax
a_130cba:
    mov r15, rax
a_130cbd:
    .byte 0x75
    .byte (a_130cce - . - 1) & 0xff
a_130cbf:
    mov dword ptr [rbp + 0x1c], 0x11
a_130cc6:
    xor r12d, r12d
a_130cc9:
    .byte 0xe9
    .long a_130d81 - . - 4
a_130cce:
    test rbx, rbx
a_130cd1:
    .byte 0x75
    .byte (a_130d02 - . - 1) & 0xff
a_130cd3:
    xor esi, esi
a_130cd5:
    mov rdi, rax
a_130cd8:
    mov edx, 2
a_130cdd:
    call qword ptr [rip + d_18a528]
a_130ce3:
    mov rdi, r15
a_130ce6:
    test eax, eax
a_130ce8:
    .byte 0x74
    .byte (a_130cf9 - . - 1) & 0xff
a_130cea:
    call qword ptr [rip + d_18a568]
a_130cf0:
    mov dword ptr [rbp + 0x1c], 0x16
a_130cf7:
    .byte 0xeb
    .byte (a_130cc6 - . - 1) & 0xff
a_130cf9:
    call qword ptr [rip + d_18a538]
a_130cff:
    mov rbx, rax
a_130d02:
    cmp rbx, 0x15
a_130d06:
    .byte 0x77
    .byte (a_130d1a - . - 1) & 0xff
a_130d08:
    mov rdi, r15
a_130d0b:
    call qword ptr [rip + d_18a568]
a_130d11:
    mov dword ptr [rbp + 0x1c], 8
a_130d18:
    .byte 0xeb
    .byte (a_130cc6 - . - 1) & 0xff
a_130d1a:
    mov esi, r13d
a_130d1d:
    mov rdi, rbp
a_130d20:
    call a_12bf4b
a_130d25:
    test eax, eax
a_130d27:
    mov r12d, eax
a_130d2a:
    .byte 0x75
    .byte (a_130d37 - . - 1) & 0xff
a_130d2c:
    mov rdi, r15
a_130d2f:
    call qword ptr [rip + d_18a568]
a_130d35:
    .byte 0xeb
    .byte (a_130d81 - . - 1) & 0xff
a_130d37:
    lea rax, [rip - 0x52d6]
a_130d3e:
    mov dword ptr [rbp + 0x18], 4
a_130d45:
    mov qword ptr [rbp + 0x48], rax
a_130d49:
    mov rax, qword ptr [rbp + 0x68]
a_130d4d:
    mov qword ptr [rbp + 0x60], rbp
a_130d51:
    mov esi, r13d
a_130d54:
    mov rdi, rbp
a_130d57:
    mov qword ptr [rax + 0x70], r15
a_130d5b:
    mov qword ptr [rbp], rbx
a_130d5f:
    mov qword ptr [rax + 0x78], r14
a_130d63:
    call a_12c58a
a_130d68:
    test eax, eax
a_130d6a:
    mov r12d, eax
a_130d6d:
    .byte 0x75
    .byte (a_130d7b - . - 1) & 0xff
a_130d6f:
    xor esi, esi
a_130d71:
    mov rdi, rbp
a_130d74:
    call a_12b92b
a_130d79:
    .byte 0xeb
    .byte (a_130d81 - . - 1) & 0xff
a_130d7b:
    mov r12d, 1
a_130d81:
    pop rdx
a_130d82:
    mov eax, r12d
a_130d85:
    pop rbx
a_130d86:
    pop rbp
a_130d87:
    pop r12
a_130d89:
    pop r13
a_130d8b:
    pop r14
a_130d8d:
    pop r15
a_130d8f:
    ret
