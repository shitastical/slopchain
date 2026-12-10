/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_128cf8, "ax"
    .globl f_sub_128cf8
f_sub_128cf8:
    .globl a_128cf8
a_128cf8:
    push r15
a_128cfa:
    push r14
a_128cfc:
    push r13
a_128cfe:
    push r12
a_128d00:
    push rbp
a_128d01:
    push rbx
a_128d02:
    sub rsp, 0x18
a_128d06:
    mov rdx, rsi
a_128d09:
    mov qword ptr [rsp], rsi
a_128d0d:
    mov r10, rdi
a_128d10:
    mov rsi, rdi
a_128d13:
    mov edi, 0xe
a_128d18:
    call a_128b41
a_128d1d:
    mov ebx, 0xd
a_128d22:
    mov dl, byte ptr [r10 + 9]
a_128d26:
    mov r11, r10
a_128d29:
    mov al, byte ptr [r10 + 0xd]
a_128d2d:
    lea rsi, [r10 + 4]
a_128d31:
    mov byte ptr [r10 + 0xd], dl
a_128d35:
    mov dl, byte ptr [r10 + 5]
a_128d39:
    mov byte ptr [r10 + 9], dl
a_128d3d:
    mov dl, byte ptr [r10 + 1]
a_128d41:
    mov byte ptr [r10 + 1], al
a_128d45:
    mov al, byte ptr [r10 + 2]
a_128d49:
    mov byte ptr [r10 + 5], dl
a_128d4d:
    mov dl, byte ptr [r10 + 0xa]
a_128d51:
    mov byte ptr [r10 + 0xa], al
a_128d55:
    mov al, byte ptr [r10 + 6]
a_128d59:
    mov byte ptr [r10 + 2], dl
a_128d5d:
    mov dl, byte ptr [r10 + 0xe]
a_128d61:
    mov byte ptr [r10 + 0xe], al
a_128d65:
    mov al, byte ptr [r10 + 3]
a_128d69:
    mov byte ptr [r10 + 6], dl
a_128d6d:
    mov dl, byte ptr [r10 + 7]
a_128d71:
    mov byte ptr [r10 + 3], dl
a_128d75:
    mov dl, byte ptr [r10 + 0xb]
a_128d79:
    mov byte ptr [r10 + 7], dl
a_128d7d:
    mov dl, byte ptr [r10 + 0xf]
a_128d81:
    mov byte ptr [r10 + 0xf], al
a_128d85:
    mov byte ptr [r10 + 0xb], dl
a_128d89:
    mov rdx, r10
a_128d8c:
    mov rax, rdx
a_128d8f:
    xor ecx, ecx
a_128d91:
    movzx edi, byte ptr [rax]
a_128d94:
    lea r8, [rip + d_183868]
a_128d9b:
    inc ecx
a_128d9d:
    add rax, 4
a_128da1:
    mov dil, byte ptr [r8 + rdi]
a_128da5:
    mov byte ptr [rax - 4], dil
a_128da9:
    cmp cl, 4
a_128dac:
    .byte 0x75
    .byte (a_128d91 - . - 1) & 0xff
a_128dae:
    inc rdx
a_128db1:
    cmp rsi, rdx
a_128db4:
    .byte 0x75
    .byte (a_128d8c - . - 1) & 0xff
a_128db6:
    mov rdx, qword ptr [rsp]
a_128dba:
    mov rsi, r10
a_128dbd:
    mov edi, ebx
a_128dbf:
    call a_128b41
a_128dc4:
    test ebx, ebx
a_128dc6:
    .byte 0x0f, 0x84
    .long a_128f17 - . - 4
a_128dcc:
    lea rax, [r10 + 0x10]
a_128dd0:
    mov qword ptr [rsp + 8], rax
a_128dd5:
    movzx edi, byte ptr [r11]
a_128dd9:
    mov r14b, byte ptr [r11 + 1]
a_128ddd:
    mov cl, byte ptr [r11 + 2]
a_128de1:
    mov bpl, byte ptr [r11 + 3]
a_128de5:
    mov r15d, edi
a_128de8:
    call a_128b78
a_128ded:
    movzx edi, al
a_128df0:
    mov byte ptr [rsp + 0x12], al
a_128df4:
    call a_128b78
a_128df9:
    movzx edi, al
a_128dfc:
    mov byte ptr [rsp + 0x13], al
a_128e00:
    call a_128b78
a_128e05:
    movzx edi, r14b
a_128e09:
    mov r9d, eax
a_128e0c:
    call a_128b78
a_128e11:
    movzx edi, al
a_128e14:
    mov byte ptr [rsp + 0x14], al
a_128e18:
    call a_128b78
a_128e1d:
    movzx edi, al
a_128e20:
    mov byte ptr [rsp + 0x15], al
a_128e24:
    call a_128b78
a_128e29:
    movzx edi, cl
a_128e2c:
    mov r8d, eax
a_128e2f:
    call a_128b78
a_128e34:
    movzx edi, al
a_128e37:
    mov r13d, edi
a_128e3a:
    call a_128b78
a_128e3f:
    movzx edi, al
a_128e42:
    mov r12d, edi
a_128e45:
    call a_128b78
a_128e4a:
    movzx edi, bpl
a_128e4e:
    mov esi, eax
a_128e50:
    call a_128b78
a_128e55:
    movzx edi, al
a_128e58:
    mov byte ptr [rsp + 0x16], al
a_128e5c:
    call a_128b78
a_128e61:
    movzx edi, al
a_128e64:
    mov byte ptr [rsp + 0x17], dil
a_128e69:
    call a_128b78
a_128e6e:
    mov dl, byte ptr [rsp + 0x17]
a_128e72:
    mov edi, eax
a_128e74:
    mov al, byte ptr [rsp + 0x12]
a_128e78:
    xor al, byte ptr [rsp + 0x13]
a_128e7c:
    xor eax, r9d
a_128e7f:
    xor eax, dword ptr [rsp + 0x14]
a_128e83:
    xor eax, r8d
a_128e86:
    xor eax, r12d
a_128e89:
    xor eax, esi
a_128e8b:
    xor eax, edi
a_128e8d:
    xor eax, r14d
a_128e90:
    xor eax, ecx
a_128e92:
    xor eax, ebp
a_128e94:
    mov byte ptr [r11], al
a_128e97:
    mov al, byte ptr [rsp + 0x14]
a_128e9b:
    xor eax, r9d
a_128e9e:
    xor al, byte ptr [rsp + 0x15]
a_128ea2:
    xor eax, r8d
a_128ea5:
    xor eax, r13d
a_128ea8:
    xor eax, esi
a_128eaa:
    xor eax, edx
a_128eac:
    xor eax, edi
a_128eae:
    xor eax, r15d
a_128eb1:
    xor eax, ecx
a_128eb3:
    xor eax, ebp
a_128eb5:
    mov byte ptr [r11 + 1], al
a_128eb9:
    mov al, byte ptr [rsp + 0x13]
a_128ebd:
    xor eax, r9d
a_128ec0:
    add r11, 4
a_128ec4:
    xor eax, r8d
a_128ec7:
    xor eax, r13d
a_128eca:
    xor eax, r12d
a_128ecd:
    xor eax, esi
a_128ecf:
    xor al, byte ptr [rsp + 0x16]
a_128ed3:
    xor eax, edi
a_128ed5:
    xor eax, r15d
a_128ed8:
    xor eax, r14d
a_128edb:
    xor eax, ebp
a_128edd:
    mov byte ptr [r11 - 2], al
a_128ee1:
    mov al, byte ptr [rsp + 0x12]
a_128ee5:
    xor eax, r9d
a_128ee8:
    xor al, byte ptr [rsp + 0x15]
a_128eec:
    xor eax, r8d
a_128eef:
    xor eax, esi
a_128ef1:
    xor al, byte ptr [rsp + 0x16]
a_128ef5:
    xor eax, edx
a_128ef7:
    xor eax, edi
a_128ef9:
    xor eax, r15d
a_128efc:
    xor eax, r14d
a_128eff:
    xor eax, ecx
a_128f01:
    mov byte ptr [r11 - 1], al
a_128f05:
    cmp qword ptr [rsp + 8], r11
a_128f0a:
    .byte 0x0f, 0x85
    .long a_128dd5 - . - 4
a_128f10:
    dec ebx
a_128f12:
    .byte 0xe9
    .long a_128d22 - . - 4
a_128f17:
    add rsp, 0x18
a_128f1b:
    pop rbx
a_128f1c:
    pop rbp
a_128f1d:
    pop r12
a_128f1f:
    pop r13
a_128f21:
    pop r14
a_128f23:
    pop r15
a_128f25:
    ret
