/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_118b70, "ax"
    .globl f_rel
f_rel:
    .globl a_118b70
a_118b70:
    endbr64
a_118b74:
    test rsi, rsi
a_118b77:
    .byte 0x0f, 0x84
    .long a_118c64 - . - 4
a_118b7d:
    push r14
a_118b7f:
    push r13
a_118b81:
    push r12
a_118b83:
    push rbp
a_118b84:
    push rbx
a_118b85:
    xor r12d, r12d
a_118b88:
    sub rsp, 0x30
a_118b8c:
    test rdx, rdx
a_118b8f:
    mov rbx, rdi
a_118b92:
    mov rbp, rsi
a_118b95:
    mov r13, rdx
a_118b98:
    lea r14, [rsp + 0xb]
a_118b9d:
    .byte 0x74
    .byte (a_118bb4 - . - 1) & 0xff
a_118b9f:
    mov edi, r12d
a_118ba2:
    mov rsi, r14
a_118ba5:
    add rdi, rbp
a_118ba8:
    call a_11b5c9
a_118bad:
    test byte ptr [rsp + 0x2d], 0x10
a_118bb2:
    .byte 0x74
    .byte (a_118bbb - . - 1) & 0xff
a_118bb4:
    xor eax, eax
a_118bb6:
    .byte 0xe9
    .long a_118c57 - . - 4
a_118bbb:
    add r12d, eax
a_118bbe:
    cmp r12d, 0xd
a_118bc2:
    .byte 0x76
    .byte (a_118b9f - . - 1) & 0xff
a_118bc4:
    mov qword ptr [rbx + 0x18], rbp
a_118bc8:
    mov edx, 7
a_118bcd:
    mov qword ptr [rbx + 0x20], r13
a_118bd1:
    mov rsi, r12
a_118bd4:
    mov rdi, rbp
a_118bd7:
    call qword ptr [rip + d_18a900]
a_118bdd:
    lea rsi, [r12 + 0xe]
a_118be2:
    xor r9d, r9d
a_118be5:
    mov qword ptr [rbx + 0x10], rsi
a_118be9:
    push rax
a_118bea:
    lea rax, [rbx + 8]
a_118bee:
    or r8d, 0xffffffff
a_118bf2:
    push rax
a_118bf3:
    mov ecx, 0x1002
a_118bf8:
    mov edx, 7
a_118bfd:
    xor edi, edi
a_118bff:
    call qword ptr [rip + d_18a8f8]
a_118c05:
    pop rdx
a_118c06:
    test eax, eax
a_118c08:
    pop rcx
a_118c09:
    .byte 0x78
    .byte (a_118bb4 - . - 1) & 0xff
a_118c0b:
    mov rdi, qword ptr [rbx + 8]
a_118c0f:
    test rdi, rdi
a_118c12:
    .byte 0x74
    .byte (a_118bb4 - . - 1) & 0xff
a_118c14:
    mov rdx, r12
a_118c17:
    mov rsi, rbp
a_118c1a:
    call qword ptr [rip + d_18a658]
a_118c20:
    mov rsi, qword ptr [rbx + 8]
a_118c24:
    lea rdx, [rbp + r12]
a_118c29:
    mov rdi, rbx
a_118c2c:
    add rsi, r12
a_118c2f:
    call a_118af8
a_118c34:
    mov rdx, r12
a_118c37:
    mov esi, 0x90
a_118c3c:
    mov rdi, rbp
a_118c3f:
    call qword ptr [rip + d_18a650]
a_118c45:
    mov rdx, r13
a_118c48:
    mov rsi, rbp
a_118c4b:
    mov rdi, rbx
a_118c4e:
    call a_118af8
a_118c53:
    mov rax, qword ptr [rbx + 8]
a_118c57:
    add rsp, 0x30
a_118c5b:
    pop rbx
a_118c5c:
    pop rbp
a_118c5d:
    pop r12
a_118c5f:
    pop r13
a_118c61:
    pop r14
a_118c63:
    ret
a_118c64:
    xor eax, eax
a_118c66:
    ret
