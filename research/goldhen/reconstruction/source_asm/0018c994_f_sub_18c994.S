/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_18c994, "ax"
    .globl f_sub_18c994
f_sub_18c994:
    .globl a_18c994
a_18c994:
    endbr64
a_18c998:
    push r15
a_18c99a:
    push r14
a_18c99c:
    push r13
a_18c99e:
    push r12
a_18c9a0:
    push rbp
a_18c9a1:
    push rbx
a_18c9a2:
    sub rsp, 0x28
a_18c9a6:
    mov r13d, dword ptr [rsi]
a_18c9a9:
    mov qword ptr [rsp + 8], r8
a_18c9ae:
    test r13d, r13d
a_18c9b1:
    .byte 0x0f, 0x88
    .long a_18ca52 - . - 4
a_18c9b7:
    add r13d, 2
a_18c9bb:
    lea rax, [rip + 0x75d2]
a_18c9c2:
    mov r12, rdx
a_18c9c5:
    movsxd rdx, r13d
a_18c9c8:
    mov rbp, rdi
a_18c9cb:
    mov rbx, rdx
a_18c9ce:
    mov rdi, qword ptr [rdi]
a_18c9d1:
    shl rbx, 4
a_18c9d5:
    mov r14, rsi
a_18c9d8:
    mov r15, rcx
a_18c9db:
    mov rsi, rbx
a_18c9de:
    call qword ptr [rax]
a_18c9e0:
    test rax, rax
a_18c9e3:
    mov qword ptr [rbp], rax
a_18c9e7:
    .byte 0x0f, 0x84
    .long a_18ca8c - . - 4
a_18c9ed:
    lea rdx, [rbx - 0x20]
a_18c9f1:
    mov rdi, r12
a_18c9f4:
    add rax, rdx
a_18c9f7:
    mov qword ptr [rsp + 0x18], rdx
a_18c9fc:
    mov qword ptr [rsp + 0x10], rax
a_18ca01:
    lea rax, [rip + 0x75ac]
a_18ca08:
    call qword ptr [rax]
a_18ca0a:
    mov rcx, qword ptr [rsp + 0x10]
a_18ca0f:
    mov rdi, r12
a_18ca12:
    lea r12, [rbx - 0x10]
a_18ca16:
    mov qword ptr [rcx], rax
a_18ca19:
    lea rax, [rip + 0x763c]
a_18ca20:
    call qword ptr [rax]
a_18ca22:
    mov rsi, qword ptr [rbp]
a_18ca26:
    mov rdx, qword ptr [rsp + 0x18]
a_18ca2b:
    inc rax
a_18ca2e:
    mov qword ptr [rsi + rdx + 8], rax
a_18ca33:
    mov rax, qword ptr [rsp + 8]
a_18ca38:
    mov qword ptr [rsi + rbx - 0x10], r15
a_18ca3d:
    cmp rax, -1
a_18ca41:
    .byte 0x74
    .byte (a_18ca64 - . - 1) & 0xff
a_18ca43:
    movsxd rbx, eax
a_18ca46:
    mov rax, qword ptr [rbp]
a_18ca4a:
    mov qword ptr [rax + r12 + 8], rbx
a_18ca4f:
    mov dword ptr [r14], r13d
a_18ca52:
    add rsp, 0x28
a_18ca56:
    pop rbx
a_18ca57:
    pop rbp
a_18ca58:
    pop r12
a_18ca5a:
    pop r13
a_18ca5c:
    pop r14
a_18ca5e:
    pop r15
a_18ca60:
    ret
    .byte 0x0f, 0x1f, 0x00
a_18ca64:
    test r15, r15
a_18ca67:
    .byte 0x74
    .byte (a_18ca84 - . - 1) & 0xff
a_18ca69:
    lea rax, [rip + 0x75ec]
a_18ca70:
    mov rdi, r15
a_18ca73:
    call qword ptr [rax]
a_18ca75:
    lea rbx, [rax + 1]
a_18ca79:
    movsxd rbx, ebx
a_18ca7c:
    .byte 0xeb
    .byte (a_18ca46 - . - 1) & 0xff
    .byte 0x66, 0x0f, 0x1f, 0x44, 0x00, 0x00
a_18ca84:
    xor ebx, ebx
a_18ca86:
    .byte 0xeb
    .byte (a_18ca46 - . - 1) & 0xff
    .byte 0x0f, 0x1f, 0x40, 0x00
a_18ca8c:
    mov dword ptr [r14], 0xffffffff
a_18ca93:
    add rsp, 0x28
a_18ca97:
    pop rbx
a_18ca98:
    pop rbp
a_18ca99:
    pop r12
a_18ca9b:
    pop r13
a_18ca9d:
    pop r14
a_18ca9f:
    pop r15
a_18caa1:
    ret
