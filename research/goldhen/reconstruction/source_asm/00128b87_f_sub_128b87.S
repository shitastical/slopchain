/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_128b87, "ax"
    .globl f_sub_128b87
f_sub_128b87:
    .globl a_128b87
a_128b87:
    push r15
a_128b89:
    mov rdx, rsi
a_128b8c:
    push r14
a_128b8e:
    mov r10, rdi
a_128b91:
    push r13
a_128b93:
    mov r11, rsi
a_128b96:
    push r12
a_128b98:
    mov rsi, rdi
a_128b9b:
    push rbp
a_128b9c:
    xor edi, edi
a_128b9e:
    push rbx
a_128b9f:
    lea rbp, [rip + d_183968]
a_128ba6:
    call a_128b41
a_128bab:
    mov ebx, 1
a_128bb0:
    mov rcx, r10
a_128bb3:
    lea rdi, [r10 + 4]
a_128bb7:
    mov rdx, r10
a_128bba:
    mov rax, rdx
a_128bbd:
    xor esi, esi
a_128bbf:
    movzx r8d, byte ptr [rax]
a_128bc3:
    inc esi
a_128bc5:
    add rax, 4
a_128bc9:
    mov r8b, byte ptr [rbp + r8]
a_128bce:
    mov byte ptr [rax - 4], r8b
a_128bd2:
    cmp sil, 4
a_128bd6:
    .byte 0x75
    .byte (a_128bbf - . - 1) & 0xff
a_128bd8:
    inc rdx
a_128bdb:
    cmp rdi, rdx
a_128bde:
    .byte 0x75
    .byte (a_128bba - . - 1) & 0xff
a_128be0:
    mov dl, byte ptr [r10 + 5]
a_128be4:
    cmp ebx, 0xe
a_128be7:
    mov al, byte ptr [r10 + 1]
a_128beb:
    mov byte ptr [r10 + 1], dl
a_128bef:
    mov dl, byte ptr [r10 + 9]
a_128bf3:
    mov byte ptr [r10 + 5], dl
a_128bf7:
    mov dl, byte ptr [r10 + 0xd]
a_128bfb:
    mov byte ptr [r10 + 0xd], al
a_128bff:
    mov al, byte ptr [r10 + 2]
a_128c03:
    mov byte ptr [r10 + 9], dl
a_128c07:
    mov dl, byte ptr [r10 + 0xa]
a_128c0b:
    mov byte ptr [r10 + 0xa], al
a_128c0f:
    mov al, byte ptr [r10 + 6]
a_128c13:
    mov byte ptr [r10 + 2], dl
a_128c17:
    mov dl, byte ptr [r10 + 0xe]
a_128c1b:
    mov byte ptr [r10 + 0xe], al
a_128c1f:
    mov al, byte ptr [r10 + 3]
a_128c23:
    mov byte ptr [r10 + 6], dl
a_128c27:
    mov dl, byte ptr [r10 + 0xf]
a_128c2b:
    mov byte ptr [r10 + 3], dl
a_128c2f:
    mov dl, byte ptr [r10 + 0xb]
a_128c33:
    mov byte ptr [r10 + 0xf], dl
a_128c37:
    mov dl, byte ptr [r10 + 7]
a_128c3b:
    mov byte ptr [r10 + 7], al
a_128c3f:
    mov byte ptr [r10 + 0xb], dl
a_128c43:
    .byte 0x0f, 0x84
    .long a_128cde - . - 4
a_128c49:
    lea r9, [r10 + 0x10]
a_128c4d:
    mov r8b, byte ptr [rcx]
a_128c50:
    add rcx, 4
a_128c54:
    mov r14b, byte ptr [rcx - 3]
a_128c58:
    mov r13b, byte ptr [rcx - 2]
a_128c5c:
    mov sil, byte ptr [rcx - 1]
a_128c60:
    mov edi, r8d
a_128c63:
    xor edi, r14d
a_128c66:
    mov r12d, edi
a_128c69:
    movzx edi, dil
a_128c6d:
    call a_128b78
a_128c72:
    mov r15d, r13d
a_128c75:
    mov edi, r14d
a_128c78:
    xor r15d, esi
a_128c7b:
    xor eax, r8d
a_128c7e:
    xor r12d, r15d
a_128c81:
    xor edi, r13d
a_128c84:
    xor eax, r12d
a_128c87:
    movzx edi, dil
a_128c8b:
    mov byte ptr [rcx - 4], al
a_128c8e:
    xor r8d, esi
a_128c91:
    call a_128b78
a_128c96:
    movzx edi, r15b
a_128c9a:
    xor r14d, eax
a_128c9d:
    xor r14d, r12d
a_128ca0:
    mov byte ptr [rcx - 3], r14b
a_128ca4:
    call a_128b78
a_128ca9:
    movzx edi, r8b
a_128cad:
    xor r13d, eax
a_128cb0:
    xor r13d, r12d
a_128cb3:
    mov byte ptr [rcx - 2], r13b
a_128cb7:
    call a_128b78
a_128cbc:
    xor esi, eax
a_128cbe:
    xor esi, r12d
a_128cc1:
    mov byte ptr [rcx - 1], sil
a_128cc5:
    cmp r9, rcx
a_128cc8:
    .byte 0x75
    .byte (a_128c4d - . - 1) & 0xff
a_128cca:
    mov edi, ebx
a_128ccc:
    mov rdx, r11
a_128ccf:
    mov rsi, r10
a_128cd2:
    inc ebx
a_128cd4:
    call a_128b41
a_128cd9:
    .byte 0xe9
    .long a_128bb0 - . - 4
a_128cde:
    pop rbx
a_128cdf:
    mov rdx, r11
a_128ce2:
    pop rbp
a_128ce3:
    mov rsi, r10
a_128ce6:
    pop r12
a_128ce8:
    mov edi, 0xe
a_128ced:
    pop r13
a_128cef:
    pop r14
a_128cf1:
    pop r15
a_128cf3:
    jmp a_128b41
