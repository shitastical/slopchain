/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_138dee, "ax"
    .globl f_get
f_get:
a_138dee:
    endbr64
a_138df2:
    cmp qword ptr [rdi + 8], 0
a_138df7:
    .byte 0x0f, 0x84
    .long a_138ee7 - . - 4
a_138dfd:
    push r12
a_138dff:
    push rbp
a_138e00:
    push rbx
a_138e01:
    mov rbx, rdi
a_138e04:
    sub rsp, 0x10
a_138e08:
    cmp qword ptr [rdi + 0x10], 0
a_138e0d:
    .byte 0x75
    .byte (a_138e16 - . - 1) & 0xff
a_138e0f:
    xor eax, eax
a_138e11:
    .byte 0xe9
    .long a_138ede - . - 4
a_138e16:
    mov rdi, qword ptr [rdi]
a_138e19:
    test rdi, rdi
a_138e1c:
    .byte 0x74
    .byte (a_138e0f - . - 1) & 0xff
a_138e1e:
    mov rbp, rsi
a_138e21:
    call a_11e56c
a_138e26:
    mov rdi, rbp
a_138e29:
    mov qword ptr [rsp + 8], rax
a_138e2e:
    xor eax, eax
a_138e30:
    call a_11e5a2
a_138e35:
    mov rsi, qword ptr [rbx + 8]
a_138e39:
    mov ecx, 2
a_138e3e:
    mov rdi, qword ptr [rip + d_18a980]
a_138e45:
    lea rdx, [rip + d_18701e]
a_138e4c:
    mov r12, qword ptr [rbx + 0x10]
a_138e50:
    mov rbp, rax
a_138e53:
    call a_11e7be
a_138e58:
    test rax, rax
a_138e5b:
    .byte 0x74
    .byte (a_138e79 - . - 1) & 0xff
a_138e5d:
    test r12, r12
a_138e60:
    lea rdx, [rsp + 8]
a_138e65:
    .byte 0x74
    .byte (a_138e71 - . - 1) & 0xff
a_138e67:
    mov rsi, rbp
a_138e6a:
    mov rdi, r12
a_138e6d:
    call rax
a_138e6f:
    .byte 0xeb
    .byte (a_138e79 - . - 1) & 0xff
a_138e71:
    mov rsi, rdx
a_138e74:
    mov rdi, rbp
a_138e77:
    call rax
a_138e79:
    mov rbp, qword ptr [rsp + 8]
a_138e7e:
    test rbp, rbp
a_138e81:
    .byte 0x74
    .byte (a_138e0f - . - 1) & 0xff
a_138e83:
    mov rax, qword ptr [rbp]
a_138e87:
    test rax, rax
a_138e8a:
    .byte 0x74
    .byte (a_138e0f - . - 1) & 0xff
a_138e8c:
    mov rdi, qword ptr [rax]
a_138e8f:
    test rdi, rdi
a_138e92:
    .byte 0x0f, 0x84
    .long a_138e0f - . - 4
a_138e98:
    lea rsi, [rip + d_18578d]
a_138e9f:
    call qword ptr [rip + d_18a4a0]
a_138ea5:
    test rax, rax
a_138ea8:
    mov rdi, rax
a_138eab:
    .byte 0x0f, 0x84
    .long a_138e0f - . - 4
a_138eb1:
    call qword ptr [rip + d_18a490]
a_138eb7:
    test rax, rax
a_138eba:
    mov rsi, rax
a_138ebd:
    .byte 0x0f, 0x84
    .long a_138e0f - . - 4
a_138ec3:
    mov rdi, qword ptr [rip + d_18a9d0]
a_138eca:
    call qword ptr [rip + d_18a4c8]
a_138ed0:
    test rax, rax
a_138ed3:
    .byte 0x0f, 0x84
    .long a_138e0f - . - 4
a_138ed9:
    mov rdi, rbp
a_138edc:
    call rax
a_138ede:
    add rsp, 0x10
a_138ee2:
    pop rbx
a_138ee3:
    pop rbp
a_138ee4:
    pop r12
a_138ee6:
    ret
a_138ee7:
    xor eax, eax
a_138ee9:
    ret
