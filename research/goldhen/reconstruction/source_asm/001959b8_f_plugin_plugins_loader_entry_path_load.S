/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1959b8, "ax"
    .globl f_plugin_plugins_loader_entry_path_load
f_plugin_plugins_loader_entry_path_load:
    .globl a_1959b8
a_1959b8:
    endbr64
a_1959bc:
    push r15
a_1959be:
    push r14
a_1959c0:
    push r13
a_1959c2:
    push r12
a_1959c4:
    push rbp
a_1959c5:
    push rbx
a_1959c6:
    sub rsp, 0x1c8
a_1959cd:
    mov rbx, rsi
a_1959d0:
    mov qword ptr [rsp], rdi
a_1959d4:
    xor r14d, r14d
a_1959d7:
    xor r15d, r15d
a_1959da:
    mov rax, qword ptr [rsp]
a_1959de:
    cmp dword ptr [rax + 0x10], r14d
a_1959e2:
    .byte 0x0f, 0x86
    .long a_195df6 - . - 4
a_1959e8:
    mov rax, qword ptr [rsp]
a_1959ec:
    mov ebp, r14d
a_1959ef:
    shl rbp, 4
a_1959f3:
    lea rdi, [rip + d_1968ab]
a_1959fa:
    add rbp, qword ptr [rax + 8]
a_1959fe:
    xor eax, eax
a_195a00:
    mov rdx, qword ptr [rbp + 8]
a_195a04:
    mov rsi, qword ptr [rbp]
a_195a08:
    call qword ptr [rip + d_196a9c]
a_195a0e:
    mov rdi, qword ptr [rbp + 8]
a_195a12:
    call a_1958cf
a_195a17:
    test al, al
a_195a19:
    mov r13d, eax
a_195a1c:
    .byte 0x75
    .byte (a_195a2e - . - 1) & 0xff
a_195a1e:
    mov rsi, qword ptr [rbp + 8]
a_195a22:
    lea rdi, [rip + d_1961c0]
a_195a29:
    .byte 0xe9
    .long a_195b09 - . - 4
a_195a2e:
    mov rdi, qword ptr [rbp]
a_195a32:
    cmp byte ptr [rdi], 0x2f
a_195a35:
    .byte 0x0f, 0x84
    .long a_195ac0 - . - 4
a_195a3b:
    xor eax, eax
a_195a3d:
    lea rdi, [rsp + 0x28]
a_195a42:
    mov ecx, 0x26
a_195a47:
    mov qword ptr [rsp + 0x20], 0
a_195a50:
    lea r12, [rsp + 0x20]
a_195a55:
    lea rdx, [rip + d_1961f0]
a_195a5c:
    .byte 0xf3, 0xab
a_195a5e:
    mov esi, 0xa0
a_195a63:
    mov rdi, r12
a_195a66:
    mov rcx, qword ptr [rbp]
a_195a6a:
    call qword ptr [rip + d_196aa4]
a_195a70:
    test r15b, r15b
a_195a73:
    .byte 0x75
    .byte (a_195a9f - . - 1) & 0xff
a_195a75:
    lea rbp, [rsp + 0xc0]
a_195a7d:
    mov rdx, r12
a_195a80:
    mov rdi, rbp
a_195a83:
    mov esi, 0x100
a_195a88:
    xor eax, eax
a_195a8a:
    call qword ptr [rip + d_196aa4]
a_195a90:
    mov rsi, rbp
a_195a93:
    mov edi, 4
a_195a98:
    call a_1950f9
a_195a9d:
    .byte 0xeb
    .byte (a_195ab8 - . - 1) & 0xff
a_195a9f:
    mov rdx, r12
a_195aa2:
    lea rsi, [rip + d_19621b]
a_195aa9:
    lea rdi, [rip + d_196237]
a_195ab0:
    xor eax, eax
a_195ab2:
    call qword ptr [rip + d_196a9c]
a_195ab8:
    mov r15d, r13d
a_195abb:
    .byte 0xe9
    .long a_195dee - . - 4
a_195ac0:
    mov esi, 0x1ff
a_195ac5:
    call qword ptr [rip + 0x1061]
a_195acb:
    mov rsi, qword ptr [rbp]
a_195acf:
    lea rdi, [rip + d_19623e]
a_195ad6:
    xor eax, eax
a_195ad8:
    call qword ptr [rip + d_196a9c]
a_195ade:
    mov rdi, qword ptr [rbp]
a_195ae2:
    xor r9d, r9d
a_195ae5:
    xor r8d, r8d
a_195ae8:
    xor ecx, ecx
a_195aea:
    xor edx, edx
a_195aec:
    xor esi, esi
a_195aee:
    call qword ptr [rip + 0xff0]
a_195af4:
    cmp eax, 0x80020002
a_195af9:
    mov r12d, eax
a_195afc:
    .byte 0x75
    .byte (a_195b16 - . - 1) & 0xff
a_195afe:
    mov rsi, qword ptr [rbp]
a_195b02:
    lea rdi, [rip + d_196266]
a_195b09:
    xor eax, eax
a_195b0b:
    call qword ptr [rip + d_196a9c]
a_195b11:
    .byte 0xe9
    .long a_195dee - . - 4
a_195b16:
    test eax, eax
a_195b18:
    .byte 0x79
    .byte (a_195b36 - . - 1) & 0xff
a_195b1a:
    mov rsi, qword ptr [rbp]
a_195b1e:
    mov ecx, eax
a_195b20:
    mov edx, eax
a_195b22:
    lea rdi, [rip + d_196296]
a_195b29:
    xor eax, eax
a_195b2b:
    call qword ptr [rip + d_196a9c]
a_195b31:
    .byte 0xe9
    .long a_195dee - . - 4
a_195b36:
    mov qword ptr [rsp + 0x10], 0
a_195b3f:
    lea rdx, [rsp + 0x10]
a_195b44:
    mov qword ptr [rsp + 0x18], 0
a_195b4d:
    lea rsi, [rip + d_1962e2]
a_195b54:
    mov qword ptr [rsp + 0x20], 0
a_195b5d:
    mov edi, eax
a_195b5f:
    call qword ptr [rip + 0xf6f]
a_195b65:
    mov rsi, qword ptr [rbp]
a_195b69:
    lea rdi, [rip + d_1962ef]
a_195b70:
    mov dword ptr [rsp + 0xc], eax
a_195b74:
    xor eax, eax
a_195b76:
    call qword ptr [rip + d_196a9c]
a_195b7c:
    mov edx, dword ptr [rsp + 0xc]
a_195b80:
    mov esi, r12d
a_195b83:
    lea rdi, [rip + d_19631c]
a_195b8a:
    xor eax, eax
a_195b8c:
    call qword ptr [rip + d_196a9c]
a_195b92:
    lea rdx, [rsp + 0x18]
a_195b97:
    lea rsi, [rip + d_19635a]
a_195b9e:
    mov edi, r12d
a_195ba1:
    call qword ptr [rip + 0xf2d]
a_195ba7:
    mov rdx, qword ptr [rsp + 0x18]
a_195bac:
    lea rdi, [rip + d_196366]
a_195bb3:
    mov esi, eax
a_195bb5:
    xor eax, eax
a_195bb7:
    call qword ptr [rip + d_196a9c]
a_195bbd:
    lea rdx, [rsp + 0x20]
a_195bc2:
    lea rsi, [rip + d_1963a2]
a_195bc9:
    mov edi, r12d
a_195bcc:
    call qword ptr [rip + 0xf02]
a_195bd2:
    mov rdx, qword ptr [rsp + 0x20]
a_195bd7:
    lea rdi, [rip + d_1963b0]
a_195bde:
    mov esi, eax
a_195be0:
    xor eax, eax
a_195be2:
    call qword ptr [rip + d_196a9c]
a_195be8:
    cmp qword ptr [rsp + 0x18], 0
a_195bee:
    mov rdx, qword ptr [rip + d_196a9c]
a_195bf5:
    .byte 0x74
    .byte (a_195c62 - . - 1) & 0xff
a_195bf7:
    cmp qword ptr [rsp + 0x20], 0
a_195bfd:
    .byte 0x74
    .byte (a_195c62 - . - 1) & 0xff
a_195bff:
    lea rdi, [rip + d_1963ee]
a_195c06:
    xor eax, eax
a_195c08:
    call rdx
a_195c0a:
    call qword ptr [rsp + 0x18]
a_195c0e:
    lea rdi, [rip + d_19641d]
a_195c15:
    mov ebp, eax
a_195c17:
    mov esi, eax
a_195c19:
    xor eax, eax
a_195c1b:
    call qword ptr [rip + d_196a9c]
a_195c21:
    test ebp, ebp
a_195c23:
    mov rdx, qword ptr [rip + d_196a9c]
a_195c2a:
    .byte 0x74
    .byte (a_195c51 - . - 1) & 0xff
a_195c2c:
    lea rdi, [rip + d_19645a]
a_195c33:
    xor eax, eax
a_195c35:
    call rdx
a_195c37:
    call qword ptr [rsp + 0x20]
a_195c3b:
    xor r13d, r13d
a_195c3e:
    lea rdi, [rip + d_1964ab]
a_195c45:
    mov esi, eax
a_195c47:
    xor eax, eax
a_195c49:
    call qword ptr [rip + d_196a9c]
a_195c4f:
    .byte 0xeb
    .byte (a_195c72 - . - 1) & 0xff
a_195c51:
    xor esi, esi
a_195c53:
    lea rdi, [rip + d_1964ea]
a_195c5a:
    xor eax, eax
a_195c5c:
    call rdx
a_195c5e:
    inc dword ptr [rbx]
a_195c60:
    .byte 0xeb
    .byte (a_195c72 - . - 1) & 0xff
a_195c62:
    lea rdi, [rip + d_196529]
a_195c69:
    xor eax, eax
a_195c6b:
    call rdx
a_195c6d:
    .byte 0xe9
    .long a_195dee - . - 4
a_195c72:
    xor eax, eax
a_195c74:
    lea rdi, [rsp + 0xc8]
a_195c7c:
    mov ecx, 0x1e
a_195c81:
    mov qword ptr [rsp + 0xc0], 0
a_195c8d:
    lea rbp, [rsp + 0xc0]
a_195c95:
    lea r12, [rip + 0xeb8]
a_195c9c:
    .byte 0xf3, 0xab
a_195c9e:
    mov rax, qword ptr [rsp + 0x10]
a_195ca3:
    test rax, rax
a_195ca6:
    .byte 0x74
    .byte (a_195ccb - . - 1) & 0xff
a_195ca8:
    test r13b, r13b
a_195cab:
    .byte 0x74
    .byte (a_195cf5 - . - 1) & 0xff
a_195cad:
    mov r8, qword ptr [rax]
a_195cb0:
    lea rdx, [rip + d_196572]
a_195cb7:
    mov ecx, dword ptr [rbx]
a_195cb9:
    mov esi, 0x80
a_195cbe:
    mov rdi, rbp
a_195cc1:
    xor eax, eax
a_195cc3:
    call qword ptr [rip + d_196aa4]
a_195cc9:
    .byte 0xeb
    .byte (a_195d46 - . - 1) & 0xff
a_195ccb:
    lea rdi, [rip + d_19657a]
a_195cd2:
    xor eax, eax
a_195cd4:
    call qword ptr [rip + d_196a9c]
a_195cda:
    mov ecx, dword ptr [rbx]
a_195cdc:
    lea rdx, [rip + d_1965bd]
a_195ce3:
    mov esi, 0x80
a_195ce8:
    mov rdi, rbp
a_195ceb:
    xor eax, eax
a_195ced:
    call qword ptr [rip + d_196aa4]
a_195cf3:
    .byte 0xeb
    .byte (a_195d46 - . - 1) & 0xff
a_195cf5:
    mov rdi, r12
a_195cf8:
    call qword ptr [rip + 0xe46]
a_195cfe:
    cmp rax, 0xff
a_195d04:
    .byte 0x76
    .byte (a_195d46 - . - 1) & 0xff
a_195d06:
    lea rdi, [rip + d_1965ca]
a_195d0d:
    xor eax, eax
a_195d0f:
    call qword ptr [rip + d_196a9c]
a_195d15:
    mov rsi, r12
a_195d18:
    lea rdi, [rip + d_196613]
a_195d1f:
    xor eax, eax
a_195d21:
    call qword ptr [rip + d_196a9c]
a_195d27:
    mov rdi, r12
a_195d2a:
    mov r13, qword ptr [rip + d_196a9c]
a_195d31:
    call qword ptr [rip + 0xe0d]
a_195d37:
    lea rdi, [rip + d_196643]
a_195d3e:
    mov rsi, rax
a_195d41:
    xor eax, eax
a_195d43:
    call r13
a_195d46:
    mov rdi, rbp
a_195d49:
    call qword ptr [rip + 0xdf5]
a_195d4f:
    mov rdx, rbp
a_195d52:
    mov esi, 0x100
a_195d57:
    mov rcx, rax
a_195d5a:
    mov rdi, r12
a_195d5d:
    call a_195933
a_195d62:
    test rax, rax
a_195d65:
    .byte 0x0f, 0x85
    .long a_195dee - . - 4
a_195d6b:
    lea rdi, [rip + d_19667c]
a_195d72:
    call qword ptr [rip + d_196a9c]
a_195d78:
    mov rsi, r12
a_195d7b:
    lea rdi, [rip + d_196613]
a_195d82:
    xor eax, eax
a_195d84:
    call qword ptr [rip + d_196a9c]
a_195d8a:
    mov rdi, r12
a_195d8d:
    mov r13, qword ptr [rip + d_196a9c]
a_195d94:
    call qword ptr [rip + 0xdaa]
a_195d9a:
    lea rdi, [rip + d_196643]
a_195da1:
    mov rsi, rax
a_195da4:
    xor eax, eax
a_195da6:
    call r13
a_195da9:
    mov esi, 0x100
a_195dae:
    lea rdi, [rip + d_1966b6]
a_195db5:
    xor eax, eax
a_195db7:
    call qword ptr [rip + d_196a9c]
a_195dbd:
    mov rsi, rbp
a_195dc0:
    lea rdi, [rip + d_1966ef]
a_195dc7:
    xor eax, eax
a_195dc9:
    call qword ptr [rip + d_196a9c]
a_195dcf:
    mov rdi, rbp
a_195dd2:
    mov r12, qword ptr [rip + d_196a9c]
a_195dd9:
    call qword ptr [rip + 0xd65]
a_195ddf:
    lea rdi, [rip + d_19671c]
a_195de6:
    mov rsi, rax
a_195de9:
    xor eax, eax
a_195deb:
    call r12
a_195dee:
    inc r14d
a_195df1:
    .byte 0xe9
    .long a_1959da - . - 4
a_195df6:
    add rsp, 0x1c8
a_195dfd:
    pop rbx
a_195dfe:
    pop rbp
a_195dff:
    pop r12
a_195e01:
    pop r13
a_195e03:
    pop r14
a_195e05:
    pop r15
a_195e07:
    ret
