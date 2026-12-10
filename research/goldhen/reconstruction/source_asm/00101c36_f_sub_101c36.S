/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_101c36, "ax"
    .globl f_sub_101c36
f_sub_101c36:
a_101c36:
    endbr64
a_101c3a:
    push r14
a_101c3c:
    push r13
a_101c3e:
    push r12
a_101c40:
    push rbp
a_101c41:
    push rbx
a_101c42:
    lea rcx, [rsi + 0x14]
a_101c46:
    sub rsp, 0x10
a_101c4a:
    mov r12, qword ptr [rsi + 4]
a_101c4e:
    xor r8d, r8d
a_101c51:
    mov rbx, rsi
a_101c54:
    mov edx, 0x38
a_101c59:
    mov rbp, rdi
a_101c5c:
    lea rsi, [r12 + 0xc]
a_101c61:
    call a_103d36
a_101c66:
    test eax, eax
a_101c68:
    .byte 0x74
    .byte (a_101c74 - . - 1) & 0xff
a_101c6a:
    mov eax, 1
a_101c6f:
    .byte 0xe9
    .long a_101d31 - . - 4
a_101c74:
    xor r8d, r8d
a_101c77:
    lea rcx, [rsp + 6]
a_101c7c:
    lea rsi, [r12 + 0x4c]
a_101c81:
    mov edx, 1
a_101c86:
    mov rdi, rbp
a_101c89:
    mov byte ptr [rsp + 6], 1
a_101c8e:
    call a_103d36
a_101c93:
    test eax, eax
a_101c95:
    .byte 0x75
    .byte (a_101c6a - . - 1) & 0xff
a_101c97:
    cmp byte ptr [rbx + 0x4c], 0
a_101c9b:
    .byte 0x74
    .byte (a_101caa - . - 1) & 0xff
a_101c9d:
    mov qword ptr [rbx + 0xc], 0
a_101ca5:
    .byte 0xe9
    .long a_101d31 - . - 4
a_101caa:
    mov byte ptr [rsp + 7], 0
a_101caf:
    lea r13, [r12 + 0x4d]
a_101cb4:
    lea r14, [rsp + 7]
a_101cb9:
    xor r8d, r8d
a_101cbc:
    mov rcx, r14
a_101cbf:
    mov edx, 1
a_101cc4:
    mov rsi, r13
a_101cc7:
    mov rdi, rbp
a_101cca:
    call a_103d2a
a_101ccf:
    test eax, eax
a_101cd1:
    .byte 0x75
    .byte (a_101c6a - . - 1) & 0xff
a_101cd3:
    cmp byte ptr [rsp + 7], 0
a_101cd8:
    .byte 0x74
    .byte (a_101cb4 - . - 1) & 0xff
a_101cda:
    xor r8d, r8d
a_101cdd:
    mov rcx, r14
a_101ce0:
    mov edx, 1
a_101ce5:
    mov rsi, r13
a_101ce8:
    mov rdi, rbp
a_101ceb:
    mov byte ptr [rsp + 7], 0
a_101cf0:
    call a_103d36
a_101cf5:
    test eax, eax
a_101cf7:
    .byte 0x0f, 0x85
    .long a_101c6a - . - 4
a_101cfd:
    xor r8d, r8d
a_101d00:
    lea rcx, [rsp + 8]
a_101d05:
    lea rsi, [r12 + 0x44]
a_101d0a:
    mov edx, 8
a_101d0f:
    mov rdi, rbp
a_101d12:
    mov qword ptr [rsp + 8], 0
a_101d1b:
    call a_103d2a
a_101d20:
    test eax, eax
a_101d22:
    .byte 0x0f, 0x85
    .long a_101c6a - . - 4
a_101d28:
    mov rdx, qword ptr [rsp + 8]
a_101d2d:
    mov qword ptr [rbx + 0xc], rdx
a_101d31:
    add rsp, 0x10
a_101d35:
    pop rbx
a_101d36:
    pop rbp
a_101d37:
    pop r12
a_101d39:
    pop r13
a_101d3b:
    pop r14
a_101d3d:
    ret
