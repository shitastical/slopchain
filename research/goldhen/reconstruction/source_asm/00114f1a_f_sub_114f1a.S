/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_114f1a, "ax"
    .globl f_sub_114f1a
f_sub_114f1a:
a_114f1a:
    endbr64
a_114f1e:
    test rdi, rdi
a_114f21:
    .byte 0x0f, 0x84
    .long a_114fc3 - . - 4
a_114f27:
    movzx eax, byte ptr [rip + d_18a2a0]
a_114f2e:
    lea rdx, [rip + d_189d48]
a_114f35:
    imul rax, rax, 0xa0
a_114f3c:
    mov rax, qword ptr [rdx + rax + 0xe0]
a_114f44:
    test rax, rax
a_114f47:
    .byte 0x74
    .byte (a_114fc3 - . - 1) & 0xff
a_114f49:
    push r12
a_114f4b:
    push rbp
a_114f4c:
    push rbx
a_114f4d:
    mov rbp, qword ptr [rax]
a_114f50:
    mov r12, rdi
a_114f53:
    test rbp, rbp
a_114f56:
    .byte 0x75
    .byte (a_114f5c - . - 1) & 0xff
a_114f58:
    mov al, 1
a_114f5a:
    .byte 0xeb
    .byte (a_114fbe - . - 1) & 0xff
a_114f5c:
    mov rdi, qword ptr [rbp + 0x10]
a_114f60:
    mov rsi, r12
a_114f63:
    call qword ptr [rip + d_18a638]
a_114f69:
    test eax, eax
a_114f6b:
    mov ebx, eax
a_114f6d:
    .byte 0x74
    .byte (a_114f75 - . - 1) & 0xff
a_114f6f:
    mov rbp, qword ptr [rbp]
a_114f73:
    .byte 0xeb
    .byte (a_114f53 - . - 1) & 0xff
a_114f75:
    mov rax, qword ptr [rbp + 0x30]
a_114f79:
    test rax, rax
a_114f7c:
    .byte 0x74
    .byte (a_114f58 - . - 1) & 0xff
a_114f7e:
    mov rbp, qword ptr [rax]
a_114f81:
    test rbp, rbp
a_114f84:
    .byte 0x75
    .byte (a_114f8d - . - 1) & 0xff
a_114f86:
    test ebx, ebx
a_114f88:
    sete al
a_114f8b:
    .byte 0xeb
    .byte (a_114fbe - . - 1) & 0xff
a_114f8d:
    cmp qword ptr [rbp + 0x18], 0
a_114f92:
    .byte 0x74
    .byte (a_114f86 - . - 1) & 0xff
a_114f94:
    sub rsp, 0x40
a_114f98:
    lea rsi, [rbp + 0x10]
a_114f9c:
    mov rdi, rsp
a_114f9f:
    mov ecx, 0xe
a_114fa4:
    .byte 0xf3, 0xa5
a_114fa6:
    mov rdi, r12
a_114fa9:
    call a_114e9c
a_114fae:
    add rsp, 0x40
a_114fb2:
    mov rbp, qword ptr [rbp]
a_114fb6:
    cmp eax, 1
a_114fb9:
    sbb ebx, -1
a_114fbc:
    .byte 0xeb
    .byte (a_114f81 - . - 1) & 0xff
a_114fbe:
    pop rbx
a_114fbf:
    pop rbp
a_114fc0:
    pop r12
a_114fc2:
    ret
a_114fc3:
    mov al, 1
a_114fc5:
    ret
