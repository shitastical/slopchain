/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_119a4c, "ax"
    .globl f_cheat_top_label_gold
f_cheat_top_label_gold:
a_119a4c:
    endbr64
a_119a50:
    push r15
a_119a52:
    push r14
a_119a54:
    push r13
a_119a56:
    push r12
a_119a58:
    push rbp
a_119a59:
    push rbx
a_119a5a:
    sub rsp, 0x688
a_119a61:
    mov r12, qword ptr [rsp + 0x6c0]
a_119a69:
    mov rax, qword ptr [rsp + 0x6c8]
a_119a71:
    test r12, r12
a_119a74:
    mov qword ptr [rsp + 0x28], rax
a_119a79:
    .byte 0x0f, 0x84
    .long a_119f1f - . - 4
a_119a7f:
    mov rcx, qword ptr [rsp + 0x6d0]
a_119a87:
    lea rbp, [rsp + 0x280]
a_119a8f:
    mov r9, rax
a_119a92:
    mov r8, r12
a_119a95:
    mov rdi, rbp
a_119a98:
    lea rdx, [rip + d_18521d]
a_119a9f:
    mov esi, 0x200
a_119aa4:
    xor eax, eax
a_119aa6:
    call qword ptr [rip + d_18a668]
a_119aac:
    mov rsi, rbp
a_119aaf:
    mov edx, 0x1e
a_119ab4:
    lea rdi, [rip + d_185232]
a_119abb:
    lea rbp, [rsp + 0x80]
a_119ac3:
    call a_1276ce
a_119ac8:
    mov rdi, rax
a_119acb:
    call a_127450
a_119ad0:
    mov rcx, r12
a_119ad3:
    lea rdx, [rip + d_185763]
a_119ada:
    mov esi, 0x100
a_119adf:
    mov rdi, rbp
a_119ae2:
    xor eax, eax
a_119ae4:
    call qword ptr [rip + d_18a668]
a_119aea:
    xor ecx, ecx
a_119aec:
    lea rdx, [rsp + 0x60]
a_119af1:
    lea rsi, [rsp + 0x58]
a_119af6:
    mov rdi, rbp
a_119af9:
    mov qword ptr [rsp + 0x58], 0
a_119b02:
    mov qword ptr [rsp + 0x60], 0
a_119b0b:
    call a_127b39
a_119b10:
    test eax, eax
a_119b12:
    mov ebx, eax
a_119b14:
    .byte 0x74
    .byte (a_119b20 - . - 1) & 0xff
a_119b16:
    call a_119a2a
a_119b1b:
    .byte 0xe9
    .long a_119f1f - . - 4
a_119b20:
    mov rsi, qword ptr [rsp + 0x60]
a_119b25:
    mov rdi, qword ptr [rsp + 0x58]
a_119b2a:
    call a_12a19c
a_119b2f:
    test rax, rax
a_119b32:
    mov qword ptr [rsp + 0x18], rax
a_119b37:
    .byte 0x75
    .byte (a_119b43 - . - 1) & 0xff
a_119b39:
    call a_119a2a
a_119b3e:
    .byte 0xe9
    .long a_119f14 - . - 4
a_119b43:
    mov rcx, qword ptr [rsp + 0x6d8]
a_119b4b:
    lea rdi, [rsp + 0x180]
a_119b53:
    lea rdx, [rip + d_185229]
a_119b5a:
    mov esi, 0x100
a_119b5f:
    xor eax, eax
a_119b61:
    call qword ptr [rip + d_18a668]
a_119b67:
    mov rdi, qword ptr [rsp + 0x18]
a_119b6c:
    call a_129a47
a_119b71:
    test rax, rax
a_119b74:
    mov qword ptr [rsp + 0x20], rax
a_119b79:
    .byte 0x75
    .byte (a_119b85 - . - 1) & 0xff
a_119b7b:
    call a_119a2a
a_119b80:
    .byte 0xe9
    .long a_119f08 - . - 4
a_119b85:
    mov rdi, qword ptr [rsp + 0x20]
a_119b8a:
    call a_129a61
a_119b8f:
    mov qword ptr [rsp + 0x38], 0
a_119b98:
    mov dword ptr [rsp + 0x44], eax
a_119b9c:
    mov ecx, dword ptr [rsp + 0x38]
a_119ba0:
    cmp dword ptr [rsp + 0x44], ecx
a_119ba4:
    .byte 0x0f, 0x8e
    .long a_119f00 - . - 4
a_119baa:
    mov rsi, qword ptr [rsp + 0x38]
a_119baf:
    mov rdi, qword ptr [rsp + 0x20]
a_119bb4:
    call a_129a78
a_119bb9:
    mov rdi, rax
a_119bbc:
    mov r13, rax
a_119bbf:
    call a_129a50
a_119bc4:
    lea rsi, [rip + d_185789]
a_119bcb:
    mov rdx, qword ptr [rax + 8]
a_119bcf:
    mov rdi, qword ptr [rax]
a_119bd2:
    call qword ptr [rip + d_18a630]
a_119bd8:
    test eax, eax
a_119bda:
    .byte 0x0f, 0x85
    .long a_119ef6 - . - 4
a_119be0:
    lea rsi, [rip + d_188777]
a_119be7:
    mov rdi, r13
a_119bea:
    call a_12a323
a_119bef:
    lea rsi, [rip + d_185d39]
a_119bf6:
    mov rdi, r13
a_119bf9:
    mov qword ptr [rsp], rax
a_119bfd:
    call a_12a323
a_119c02:
    lea rsi, [rip + d_185792]
a_119c09:
    mov rdi, r13
a_119c0c:
    mov r12, rax
a_119c0f:
    call a_12a323
a_119c14:
    lea rsi, [rip + d_185799]
a_119c1b:
    mov rdi, r13
a_119c1e:
    mov rbp, rax
a_119c21:
    call a_12a323
a_119c26:
    lea rsi, [rip + d_1857a0]
a_119c2d:
    mov rdi, r13
a_119c30:
    mov qword ptr [rsp + 8], rax
a_119c35:
    call a_12a323
a_119c3a:
    lea rsi, [rip + d_1857a7]
a_119c41:
    mov rdi, r13
a_119c44:
    mov r15, rax
a_119c47:
    call a_12a323
a_119c4c:
    test rbp, rbp
a_119c4f:
    mov qword ptr [rsp + 0x10], rax
a_119c54:
    .byte 0x75
    .byte (a_119c69 - . - 1) & 0xff
a_119c56:
    cmp qword ptr [rsp], 0
a_119c5b:
    .byte 0x74
    .byte (a_119c7f - . - 1) & 0xff
a_119c5d:
    mov rdi, qword ptr [rsp]
a_119c61:
    call qword ptr [rip + d_18a690]
a_119c67:
    .byte 0xeb
    .byte (a_119c7f - . - 1) & 0xff
a_119c69:
    lea rsi, [rip + d_1857ac]
a_119c70:
    mov rdi, rbp
a_119c73:
    call qword ptr [rip + d_18a608]
a_119c79:
    test eax, eax
a_119c7b:
    .byte 0x74
    .byte (a_119cf4 - . - 1) & 0xff
a_119c7d:
    .byte 0xeb
    .byte (a_119cd2 - . - 1) & 0xff
a_119c7f:
    test r12, r12
a_119c82:
    .byte 0x74
    .byte (a_119c8d - . - 1) & 0xff
a_119c84:
    mov rdi, r12
a_119c87:
    call qword ptr [rip + d_18a690]
a_119c8d:
    test rbp, rbp
a_119c90:
    .byte 0x74
    .byte (a_119c9b - . - 1) & 0xff
a_119c92:
    mov rdi, rbp
a_119c95:
    call qword ptr [rip + d_18a690]
a_119c9b:
    cmp qword ptr [rsp + 8], 0
a_119ca1:
    .byte 0x74
    .byte (a_119cae - . - 1) & 0xff
a_119ca3:
    mov rdi, qword ptr [rsp + 8]
a_119ca8:
    call qword ptr [rip + d_18a690]
a_119cae:
    test r15, r15
a_119cb1:
    .byte 0x74
    .byte (a_119cbc - . - 1) & 0xff
a_119cb3:
    mov rdi, r15
a_119cb6:
    call qword ptr [rip + d_18a690]
a_119cbc:
    cmp qword ptr [rsp + 0x10], 0
a_119cc2:
    .byte 0x0f, 0x84
    .long a_119ef6 - . - 4
a_119cc8:
    mov rdi, qword ptr [rsp + 0x10]
a_119ccd:
    .byte 0xe9
    .long a_119ef0 - . - 4
a_119cd2:
    cmp qword ptr [rsp + 0x28], 0
a_119cd8:
    .byte 0x0f, 0x84
    .long a_119c56 - . - 4
a_119cde:
    mov rsi, qword ptr [rsp + 0x28]
a_119ce3:
    mov rdi, rbp
a_119ce6:
    call qword ptr [rip + d_18a638]
a_119cec:
    test eax, eax
a_119cee:
    .byte 0x0f, 0x85
    .long a_119c56 - . - 4
a_119cf4:
    mov rdi, qword ptr [rsp]
a_119cf8:
    lea rcx, [rsp + 0x80]
a_119d00:
    mov r8, r15
a_119d03:
    mov rdx, rbp
a_119d06:
    mov rsi, r12
a_119d09:
    call a_119990
a_119d0e:
    mov rdi, r12
a_119d11:
    mov qword ptr [rsp + 0x48], rax
a_119d16:
    call a_11985e
a_119d1b:
    mov rdi, qword ptr [rsp + 0x10]
a_119d20:
    mov qword ptr [rsp + 0x30], rax
a_119d25:
    call a_11985e
a_119d2a:
    mov rdi, qword ptr [rsp + 8]
a_119d2f:
    mov r14, rax
a_119d32:
    call a_11985e
a_119d37:
    mov rcx, qword ptr [rsp + 0x48]
a_119d3c:
    lea rdi, [rsp + 0x6d]
a_119d41:
    mov r13, rax
a_119d44:
    lea rdx, [rip + d_1857b1]
a_119d4b:
    xor eax, eax
a_119d4d:
    mov esi, 0x13
a_119d52:
    call qword ptr [rip + d_18a668]
a_119d58:
    xor eax, eax
a_119d5a:
    lea rdi, [rsp + 0x488]
a_119d62:
    test r14, r14
a_119d65:
    mov ecx, 0x7e
a_119d6a:
    .byte 0xf3, 0xab
a_119d6c:
    setne al
a_119d6f:
    test r13, r13
a_119d72:
    setne dl
a_119d75:
    test al, al
a_119d77:
    mov qword ptr [rsp + 0x480], 0
a_119d83:
    .byte 0x74
    .byte (a_119dad - . - 1) & 0xff
a_119d85:
    test dl, dl
a_119d87:
    .byte 0x74
    .byte (a_119dad - . - 1) & 0xff
a_119d89:
    lea rdi, [rsp + 0x480]
a_119d91:
    mov r8, r13
a_119d94:
    mov rcx, r14
a_119d97:
    lea rdx, [rip + d_1857ba]
a_119d9e:
    mov esi, 0x200
a_119da3:
    xor eax, eax
a_119da5:
    call qword ptr [rip + d_18a668]
a_119dab:
    .byte 0xeb
    .byte (a_119df2 - . - 1) & 0xff
a_119dad:
    test r14, r14
a_119db0:
    .byte 0x75
    .byte (a_119dca - . - 1) & 0xff
a_119db2:
    test dl, dl
a_119db4:
    .byte 0x74
    .byte (a_119dca - . - 1) & 0xff
a_119db6:
    lea rdi, [rsp + 0x480]
a_119dbe:
    mov rcx, r13
a_119dc1:
    lea rdx, [rip + d_1857bd]
a_119dc8:
    .byte 0xeb
    .byte (a_119de5 - . - 1) & 0xff
a_119dca:
    test r13, r13
a_119dcd:
    .byte 0x75
    .byte (a_119df2 - . - 1) & 0xff
a_119dcf:
    test al, al
a_119dd1:
    .byte 0x74
    .byte (a_119df2 - . - 1) & 0xff
a_119dd3:
    lea rdi, [rsp + 0x480]
a_119ddb:
    mov rcx, r14
a_119dde:
    lea rdx, [rip + d_18529b]
a_119de5:
    mov esi, 0x200
a_119dea:
    xor eax, eax
a_119dec:
    call qword ptr [rip + d_18a668]
a_119df2:
    mov rsi, qword ptr [rsp + 0x30]
a_119df7:
    lea r9, [rsp + 0x6d]
a_119dfc:
    xor edx, edx
a_119dfe:
    mov rdi, r9
a_119e01:
    lea rcx, [rsp + 0x480]
a_119e09:
    lea r8, [rsp + 0x180]
a_119e11:
    mov qword ptr [rsp + 0x48], r9
a_119e16:
    call a_126eec
a_119e1b:
    inc ebx
a_119e1d:
    mov rdi, rax
a_119e20:
    call a_127450
a_119e25:
    mov edi, 0x30
a_119e2a:
    call a_11c085
a_119e2f:
    mov rsi, qword ptr [rsp + 0x48]
a_119e34:
    mov dword ptr [rax], 0
a_119e3a:
    mov rdi, qword ptr [rip + d_18a948]
a_119e41:
    mov byte ptr [rax + 0x10], 1
a_119e45:
    mov rdx, rax
a_119e48:
    lea rax, [rip + d_11a129]
a_119e4f:
    mov qword ptr [rdx + 0x18], rax
a_119e53:
    lea rax, [rip + d_11a03f]
a_119e5a:
    mov qword ptr [rdx + 0x20], 0
a_119e62:
    mov qword ptr [rdx + 0x28], rax
a_119e66:
    call a_11bd1f
a_119e6b:
    cmp qword ptr [rsp], 0
a_119e70:
    .byte 0x74
    .byte (a_119e7c - . - 1) & 0xff
a_119e72:
    mov rdi, qword ptr [rsp]
a_119e76:
    call qword ptr [rip + d_18a690]
a_119e7c:
    test r12, r12
a_119e7f:
    .byte 0x74
    .byte (a_119e8a - . - 1) & 0xff
a_119e81:
    mov rdi, r12
a_119e84:
    call qword ptr [rip + d_18a690]
a_119e8a:
    mov rdi, rbp
a_119e8d:
    call qword ptr [rip + d_18a690]
a_119e93:
    cmp qword ptr [rsp + 8], 0
a_119e99:
    .byte 0x74
    .byte (a_119ea6 - . - 1) & 0xff
a_119e9b:
    mov rdi, qword ptr [rsp + 8]
a_119ea0:
    call qword ptr [rip + d_18a690]
a_119ea6:
    test r15, r15
a_119ea9:
    .byte 0x74
    .byte (a_119eb4 - . - 1) & 0xff
a_119eab:
    mov rdi, r15
a_119eae:
    call qword ptr [rip + d_18a690]
a_119eb4:
    cmp qword ptr [rsp + 0x10], 0
a_119eba:
    .byte 0x74
    .byte (a_119ec7 - . - 1) & 0xff
a_119ebc:
    mov rdi, qword ptr [rsp + 0x10]
a_119ec1:
    call qword ptr [rip + d_18a690]
a_119ec7:
    cmp qword ptr [rsp + 0x30], 0
a_119ecd:
    .byte 0x74
    .byte (a_119eda - . - 1) & 0xff
a_119ecf:
    mov rdi, qword ptr [rsp + 0x30]
a_119ed4:
    call qword ptr [rip + d_18a690]
a_119eda:
    test r14, r14
a_119edd:
    .byte 0x74
    .byte (a_119ee8 - . - 1) & 0xff
a_119edf:
    mov rdi, r14
a_119ee2:
    call qword ptr [rip + d_18a690]
a_119ee8:
    test r13, r13
a_119eeb:
    .byte 0x74
    .byte (a_119ef6 - . - 1) & 0xff
a_119eed:
    mov rdi, r13
a_119ef0:
    call qword ptr [rip + d_18a690]
a_119ef6:
    inc qword ptr [rsp + 0x38]
a_119efb:
    .byte 0xe9
    .long a_119b9c - . - 4
a_119f00:
    test ebx, ebx
a_119f02:
    .byte 0x0f, 0x84
    .long a_119b7b - . - 4
a_119f08:
    mov rdi, qword ptr [rsp + 0x18]
a_119f0d:
    xor esi, esi
a_119f0f:
    call a_129a18
a_119f14:
    mov rdi, qword ptr [rsp + 0x58]
a_119f19:
    call qword ptr [rip + d_18a690]
a_119f1f:
    add rsp, 0x688
a_119f26:
    pop rbx
a_119f27:
    pop rbp
a_119f28:
    pop r12
a_119f2a:
    pop r13
a_119f2c:
    pop r14
a_119f2e:
    pop r15
a_119f30:
    ret
