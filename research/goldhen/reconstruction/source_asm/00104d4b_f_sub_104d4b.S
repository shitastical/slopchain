/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_104d4b, "ax"
    .globl f_sub_104d4b
f_sub_104d4b:
    .globl a_104d4b
a_104d4b:
    endbr64
a_104d4f:
    push r13
a_104d51:
    push r12
a_104d53:
    push rbp
a_104d54:
    push rbx
a_104d55:
    push rcx
a_104d56:
    mov rax, qword ptr [rsi + 0x20]
a_104d5a:
    xor r13d, r13d
a_104d5d:
    mov rbp, rdi
a_104d60:
    mov rbx, rsi
a_104d63:
    mov r12, rdx
a_104d66:
    test rax, rax
a_104d69:
    .byte 0x0f, 0x84
    .long a_104df9 - . - 4
a_104d6f:
    add rax, rsi
a_104d72:
    .byte 0x0f, 0x84
    .long a_104df9 - . - 4
a_104d78:
    movzx eax, word ptr [rbx + 0x38]
a_104d7c:
    cmp eax, r13d
a_104d7f:
    .byte 0x0f, 0x8e
    .long a_104e3c - . - 4
a_104d85:
    mov rax, qword ptr [rbx + 0x20]
a_104d89:
    test rax, rax
a_104d8c:
    .byte 0x0f, 0x84
    .long a_104e28 - . - 4
a_104d92:
    add rax, rbx
a_104d95:
    mov rdx, rax
a_104d98:
    .byte 0x0f, 0x84
    .long a_104e28 - . - 4
a_104d9e:
    movzx eax, word ptr [rbx + 0x36]
a_104da2:
    imul eax, r13d
a_104da6:
    cdqe
a_104da8:
    add rax, rdx
a_104dab:
    mov rdx, qword ptr [rax + 0x20]
a_104daf:
    test rdx, rdx
a_104db2:
    .byte 0x74
    .byte (a_104dcd - . - 1) & 0xff
a_104db4:
    mov rcx, qword ptr [rax + 8]
a_104db8:
    xor r8d, r8d
a_104dbb:
    mov rsi, qword ptr [rax + 0x18]
a_104dbf:
    mov rdi, rbp
a_104dc2:
    add rcx, rbx
a_104dc5:
    add rsi, r12
a_104dc8:
    call a_103d36
a_104dcd:
    inc r13d
a_104dd0:
    .byte 0xeb
    .byte (a_104d78 - . - 1) & 0xff
a_104dd2:
    mov rax, qword ptr [rbx + 0x28]
a_104dd6:
    test rax, rax
a_104dd9:
    .byte 0x74
    .byte (a_104e32 - . - 1) & 0xff
a_104ddb:
    add rax, rbx
a_104dde:
    mov rdx, rax
a_104de1:
    .byte 0x74
    .byte (a_104e32 - . - 1) & 0xff
a_104de3:
    movzx eax, word ptr [rbx + 0x3a]
a_104de7:
    imul eax, r13d
a_104deb:
    cdqe
a_104ded:
    add rax, rdx
a_104df0:
    test byte ptr [rax + 8], 2
a_104df4:
    .byte 0x75
    .byte (a_104e04 - . - 1) & 0xff
a_104df6:
    inc r13d
a_104df9:
    movzx eax, word ptr [rbx + 0x3c]
a_104dfd:
    cmp eax, r13d
a_104e00:
    .byte 0x7f
    .byte (a_104dd2 - . - 1) & 0xff
a_104e02:
    .byte 0xeb
    .byte (a_104e3c - . - 1) & 0xff
a_104e04:
    mov rdx, qword ptr [rax + 0x20]
a_104e08:
    test rdx, rdx
a_104e0b:
    .byte 0x74
    .byte (a_104df6 - . - 1) & 0xff
a_104e0d:
    mov rcx, qword ptr [rax + 0x18]
a_104e11:
    xor r8d, r8d
a_104e14:
    mov rsi, qword ptr [rax + 0x10]
a_104e18:
    mov rdi, rbp
a_104e1b:
    add rcx, rbx
a_104e1e:
    add rsi, r12
a_104e21:
    call a_103d36
a_104e26:
    .byte 0xeb
    .byte (a_104df6 - . - 1) & 0xff
a_104e28:
    mov rax, qword ptr [0x20]
a_104e30:
    .byte 0xeb
    .byte (a_104e3a - . - 1) & 0xff
a_104e32:
    mov rax, qword ptr [8]
a_104e3a:
    ud2
a_104e3c:
    pop rdx
a_104e3d:
    xor eax, eax
a_104e3f:
    pop rbx
a_104e40:
    pop rbp
a_104e41:
    pop r12
a_104e43:
    pop r13
a_104e45:
    ret
