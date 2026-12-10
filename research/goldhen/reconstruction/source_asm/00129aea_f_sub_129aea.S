/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_129aea, "ax"
    .globl f_sub_129aea
f_sub_129aea:
    .globl a_129aea
a_129aea:
    endbr64
a_129aee:
    push r14
a_129af0:
    push r12
a_129af2:
    push rbx
a_129af3:
    mov r12, rdi
a_129af6:
    sub rsp, 0x50
a_129afa:
    mov rbx, rsi
a_129afd:
    lea rax, [rsp + 0x70]
a_129b02:
    mov qword ptr [rsp + 0x30], rdx
a_129b07:
    mov qword ptr [rsp + 0x10], rax
a_129b0c:
    lea rax, [rsp + 0x20]
a_129b11:
    mov qword ptr [rsp + 0x38], rcx
a_129b16:
    mov qword ptr [rsp + 0x40], r8
a_129b1b:
    mov qword ptr [rsp + 0x48], r9
a_129b20:
    mov dword ptr [rsp + 8], 0x10
a_129b28:
    mov qword ptr [rsp + 0x18], rax
a_129b2d:
    test rbx, rbx
a_129b30:
    .byte 0x0f, 0x84
    .long a_129bcc - . - 4
a_129b36:
    mov rdi, rbx
a_129b39:
    call qword ptr [rip + d_18a628]
a_129b3f:
    mov rdi, r12
a_129b42:
    xor esi, esi
a_129b44:
    mov r9, rax
a_129b47:
    xor ecx, ecx
a_129b49:
    call a_129a61
a_129b4e:
    mov r10, rax
a_129b51:
    cmp r10, rsi
a_129b54:
    .byte 0x74
    .byte (a_129b90 - . - 1) & 0xff
a_129b56:
    mov rdi, r12
a_129b59:
    call a_129a78
a_129b5e:
    xor edx, edx
a_129b60:
    mov r8, qword ptr [rax]
a_129b63:
    mov rdi, qword ptr [r8 + 8]
a_129b67:
    cmp r9, rdi
a_129b6a:
    .byte 0x75
    .byte (a_129b8b - . - 1) & 0xff
a_129b6c:
    cmp rdi, rdx
a_129b6f:
    .byte 0x74
    .byte (a_129b83 - . - 1) & 0xff
a_129b71:
    mov r11, qword ptr [r8]
a_129b74:
    mov r14b, byte ptr [rbx + rdx]
a_129b78:
    cmp byte ptr [r11 + rdx], r14b
a_129b7c:
    .byte 0x75
    .byte (a_129b8b - . - 1) & 0xff
a_129b7e:
    inc rdx
a_129b81:
    .byte 0xeb
    .byte (a_129b6c - . - 1) & 0xff
a_129b83:
    test rcx, rcx
a_129b86:
    .byte 0x75
    .byte (a_129b95 - . - 1) & 0xff
a_129b88:
    mov rcx, rax
a_129b8b:
    inc rsi
a_129b8e:
    .byte 0xeb
    .byte (a_129b51 - . - 1) & 0xff
a_129b90:
    test rcx, rcx
a_129b93:
    .byte 0x75
    .byte (a_129b9a - . - 1) & 0xff
a_129b95:
    xor r12d, r12d
a_129b98:
    .byte 0xeb
    .byte (a_129bcc - . - 1) & 0xff
a_129b9a:
    mov edx, dword ptr [rsp + 8]
a_129b9e:
    cmp edx, 0x2f
a_129ba1:
    .byte 0x77
    .byte (a_129bb3 - . - 1) & 0xff
a_129ba3:
    mov eax, edx
a_129ba5:
    add edx, 8
a_129ba8:
    add rax, qword ptr [rsp + 0x18]
a_129bad:
    mov dword ptr [rsp + 8], edx
a_129bb1:
    .byte 0xeb
    .byte (a_129bc1 - . - 1) & 0xff
a_129bb3:
    mov rax, qword ptr [rsp + 0x10]
a_129bb8:
    lea rdx, [rax + 8]
a_129bbc:
    mov qword ptr [rsp + 0x10], rdx
a_129bc1:
    mov rbx, qword ptr [rax]
a_129bc4:
    mov r12, rcx
a_129bc7:
    .byte 0xe9
    .long a_129b2d - . - 4
a_129bcc:
    add rsp, 0x50
a_129bd0:
    mov rax, r12
a_129bd3:
    pop rbx
a_129bd4:
    pop r12
a_129bd6:
    pop r14
a_129bd8:
    ret
