/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_118c68, "ax"
    .globl f_rel_118c68
f_rel_118c68:
    .globl a_118c68
a_118c68:
    endbr64
a_118c6c:
    test rsi, rsi
a_118c6f:
    .byte 0x0f, 0x84
    .long a_118dcc - . - 4
a_118c75:
    push r14
a_118c77:
    push r13
a_118c79:
    push r12
a_118c7b:
    push rbp
a_118c7c:
    push rbx
a_118c7d:
    mov r13, rdx
a_118c80:
    sub rsp, 0x30
a_118c84:
    test rdx, rdx
a_118c87:
    .byte 0x0f, 0x84
    .long a_118dbd - . - 4
a_118c8d:
    mov rbp, rdi
a_118c90:
    mov r12, rsi
a_118c93:
    xor ebx, ebx
a_118c95:
    lea r14, [rsp + 8]
a_118c9a:
    mov edi, ebx
a_118c9c:
    mov rsi, r14
a_118c9f:
    add rdi, r12
a_118ca2:
    call a_11b5c9
a_118ca7:
    test byte ptr [rsp + 0x2a], 0x10
a_118cac:
    .byte 0x0f, 0x85
    .long a_118dbd - . - 4
a_118cb2:
    add ebx, eax
a_118cb4:
    cmp ebx, 4
a_118cb7:
    .byte 0x76
    .byte (a_118c9a - . - 1) & 0xff
a_118cb9:
    mov al, byte ptr [rbp + 0x36]
a_118cbc:
    cmp byte ptr [r12], al
a_118cc0:
    .byte 0x75
    .byte (a_118cef - . - 1) & 0xff
a_118cc2:
    cmp ebx, 5
a_118cc5:
    .byte 0x75
    .byte (a_118cef - . - 1) & 0xff
a_118cc7:
    mov eax, dword ptr [r12 + 1]
a_118ccc:
    mov dword ptr [rbp], 0
a_118cd3:
    add rsp, 0x30
a_118cd7:
    pop rbx
a_118cd8:
    mov rdx, r13
a_118cdb:
    mov rdi, rbp
a_118cde:
    pop rbp
a_118cdf:
    lea rsi, [r12 + rax + 5]
a_118ce4:
    pop r12
a_118ce6:
    pop r13
a_118ce8:
    pop r14
a_118cea:
    jmp a_118b70
a_118cef:
    mov rdx, r14
a_118cf2:
    mov esi, 0xe
a_118cf7:
    mov rdi, r12
a_118cfa:
    call a_11b522
a_118cff:
    test eax, eax
a_118d01:
    .byte 0x0f, 0x88
    .long a_118dbd - . - 4
a_118d07:
    mov rsi, qword ptr [rsp + 8]
a_118d0c:
    test rsi, rsi
a_118d0f:
    .byte 0x0f, 0x84
    .long a_118dbd - . - 4
a_118d15:
    mov rdx, r13
a_118d18:
    mov rdi, rbp
a_118d1b:
    call a_118af8
a_118d20:
    mov rax, qword ptr [rsp + 8]
a_118d25:
    mov r13d, ebx
a_118d28:
    mov qword ptr [rbp + 0x18], r12
a_118d2c:
    mov edx, 7
a_118d31:
    mov rsi, r13
a_118d34:
    mov rdi, r12
a_118d37:
    mov qword ptr [rbp + 0x20], rax
a_118d3b:
    call qword ptr [rip + d_18a900]
a_118d41:
    lea rsi, [r13 + 0xe]
a_118d45:
    xor r9d, r9d
a_118d48:
    mov qword ptr [rbp + 0x10], rsi
a_118d4c:
    push rax
a_118d4d:
    lea rax, [rbp + 8]
a_118d51:
    or r8d, 0xffffffff
a_118d55:
    push rax
a_118d56:
    mov ecx, 0x1002
a_118d5b:
    mov edx, 7
a_118d60:
    xor edi, edi
a_118d62:
    call qword ptr [rip + d_18a8f8]
a_118d68:
    pop rdx
a_118d69:
    test eax, eax
a_118d6b:
    pop rcx
a_118d6c:
    .byte 0x78
    .byte (a_118dbd - . - 1) & 0xff
a_118d6e:
    mov rdi, qword ptr [rbp + 8]
a_118d72:
    test rdi, rdi
a_118d75:
    .byte 0x74
    .byte (a_118dbd - . - 1) & 0xff
a_118d77:
    mov rdx, r13
a_118d7a:
    mov rsi, r12
a_118d7d:
    call qword ptr [rip + d_18a658]
a_118d83:
    mov rsi, qword ptr [rbp + 8]
a_118d87:
    lea rdx, [r12 + r13]
a_118d8b:
    mov rdi, rbp
a_118d8e:
    add rsi, r13
a_118d91:
    call a_118af8
a_118d96:
    mov rdx, r13
a_118d99:
    mov esi, 0x90
a_118d9e:
    mov rdi, r12
a_118da1:
    call qword ptr [rip + d_18a650]
a_118da7:
    mov rdx, qword ptr [rsp + 8]
a_118dac:
    mov rsi, r12
a_118daf:
    mov rdi, rbp
a_118db2:
    call a_118b32
a_118db7:
    mov rax, qword ptr [rbp + 8]
a_118dbb:
    .byte 0xeb
    .byte (a_118dbf - . - 1) & 0xff
a_118dbd:
    xor eax, eax
a_118dbf:
    add rsp, 0x30
a_118dc3:
    pop rbx
a_118dc4:
    pop rbp
a_118dc5:
    pop r12
a_118dc7:
    pop r13
a_118dc9:
    pop r14
a_118dcb:
    ret
a_118dcc:
    xor eax, eax
a_118dce:
    ret
