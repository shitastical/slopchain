/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_136cb4, "ax"
    .globl f_sub_136cb4
f_sub_136cb4:
    .globl a_136cb4
a_136cb4:
    push r15
a_136cb6:
    push r14
a_136cb8:
    push r13
a_136cba:
    push r12
a_136cbc:
    push rbp
a_136cbd:
    push rbx
a_136cbe:
    sub rsp, 0x488
a_136cc5:
    test rsi, rsi
a_136cc8:
    sete al
a_136ccb:
    test rcx, rcx
a_136cce:
    mov qword ptr [rsp + 8], rdx
a_136cd3:
    sete dl
a_136cd6:
    or al, dl
a_136cd8:
    mov qword ptr [rsp + 0x10], r8
a_136cdd:
    .byte 0x75
    .byte (a_136d5e - . - 1) & 0xff
a_136cdf:
    test rdi, rdi
a_136ce2:
    mov r12, rdi
a_136ce5:
    .byte 0x74
    .byte (a_136d5e - . - 1) & 0xff
a_136ce7:
    lea rax, [rsp + 0x28]
a_136cec:
    mov rbx, rsi
a_136cef:
    mov qword ptr [rsp + 0x18], rax
a_136cf4:
    mov r14, rcx
a_136cf7:
    mov r15, rsi
a_136cfa:
    or r13, 0xffffffffffffffff
a_136cfe:
    xor ebp, ebp
a_136d00:
    cmp rbp, qword ptr [rsp + 8]
a_136d05:
    .byte 0x74
    .byte (a_136d33 - . - 1) & 0xff
a_136d07:
    mov rsi, rbp
a_136d0a:
    mov rdi, r12
a_136d0d:
    call a_136940
a_136d12:
    cdqe
a_136d14:
    test rax, rax
a_136d17:
    .byte 0x0f, 0x85
    .long a_136dcc - . - 4
a_136d1d:
    cmp rax, qword ptr [rsp + 0x10]
a_136d22:
    .byte 0x0f, 0x84
    .long a_136dc2 - . - 4
a_136d28:
    cmp qword ptr [r14 + rax*8], rbp
a_136d2c:
    .byte 0x74
    .byte (a_136d64 - . - 1) & 0xff
a_136d2e:
    inc rax
a_136d31:
    .byte 0xeb
    .byte (a_136d1d - . - 1) & 0xff
a_136d33:
    add rbx, 8
a_136d37:
    xor eax, eax
a_136d39:
    cmp qword ptr [rsp + 8], rax
a_136d3e:
    .byte 0x74
    .byte (a_136d5a - . - 1) & 0xff
a_136d40:
    cmp r13, qword ptr [rbx + 8]
a_136d44:
    .byte 0x73
    .byte (a_136d51 - . - 1) & 0xff
a_136d46:
    cmp dword ptr [rbx], 1
a_136d49:
    .byte 0x74
    .byte (a_136d51 - . - 1) & 0xff
a_136d4b:
    mov dword ptr [rbx], 2
a_136d51:
    inc rax
a_136d54:
    add rbx, 0x20
a_136d58:
    .byte 0xeb
    .byte (a_136d39 - . - 1) & 0xff
a_136d5a:
    xor eax, eax
a_136d5c:
    .byte 0xeb
    .byte (a_136dcc - . - 1) & 0xff
a_136d5e:
    or rax, 0xffffffffffffffff
a_136d62:
    .byte 0xeb
    .byte (a_136dcc - . - 1) & 0xff
a_136d64:
    mov dword ptr [r15 + 8], 1
a_136d6c:
    mov rdx, qword ptr [rsp + 0x18]
a_136d71:
    mov esi, ebp
a_136d73:
    mov rdi, r12
a_136d76:
    call a_134588
a_136d7b:
    test eax, eax
a_136d7d:
    .byte 0x74
    .byte (a_136db9 - . - 1) & 0xff
a_136d7f:
    mov rdi, r12
a_136d82:
    call a_136a77
a_136d87:
    mov rax, qword ptr [rsp + 0x60]
a_136d8c:
    mov qword ptr [r15], 0xffffffffffffffff
a_136d93:
    cmp dword ptr [r15 + 8], 1
a_136d98:
    mov qword ptr [r15 + 0x18], 0
a_136da0:
    mov qword ptr [r15 + 0x10], rax
a_136da4:
    .byte 0x75
    .byte (a_136dad - . - 1) & 0xff
a_136da6:
    cmp r13, rax
a_136da9:
    cmova r13, rax
a_136dad:
    inc rbp
a_136db0:
    add r15, 0x20
a_136db4:
    .byte 0xe9
    .long a_136d00 - . - 4
a_136db9:
    mov rax, 0xfffffffffffffffd
a_136dc0:
    .byte 0xeb
    .byte (a_136dcc - . - 1) & 0xff
a_136dc2:
    mov dword ptr [r15 + 8], 0
a_136dca:
    .byte 0xeb
    .byte (a_136d6c - . - 1) & 0xff
a_136dcc:
    add rsp, 0x488
a_136dd3:
    pop rbx
a_136dd4:
    pop rbp
a_136dd5:
    pop r12
a_136dd7:
    pop r13
a_136dd9:
    pop r14
a_136ddb:
    pop r15
a_136ddd:
    ret
