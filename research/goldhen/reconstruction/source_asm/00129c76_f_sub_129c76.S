/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_129c76, "ax"
    .globl f_sub_129c76
f_sub_129c76:
    .globl a_129c76
a_129c76:
    push r15
a_129c78:
    push r14
a_129c7a:
    push r13
a_129c7c:
    push r12
a_129c7e:
    push rbp
a_129c7f:
    push rbx
a_129c80:
    sub rsp, 0x48
a_129c84:
    mov rbp, rdi
a_129c87:
    mov esi, 8
a_129c8c:
    mov edi, 1
a_129c91:
    call qword ptr [rip + d_18a688]
a_129c97:
    mov rdi, rbp
a_129c9a:
    mov qword ptr [rax], 0
a_129ca1:
    mov r13, rax
a_129ca4:
    call a_12981c
a_129ca9:
    mov rdi, rbp
a_129cac:
    call a_1297ee
a_129cb1:
    xor esi, esi
a_129cb3:
    mov rdi, rbp
a_129cb6:
    call a_129794
a_129cbb:
    cmp al, 0x3c
a_129cbd:
    .byte 0x0f, 0x85
    .long a_12a14f - . - 4
a_129cc3:
    mov esi, 1
a_129cc8:
    mov rdi, rbp
a_129ccb:
    call a_1297d5
a_129cd0:
    call a_1298ee
a_129cd5:
    test rax, rax
a_129cd8:
    mov r12, rax
a_129cdb:
    .byte 0x0f, 0x84
    .long a_12a14f - . - 4
a_129ce1:
    mov rax, qword ptr [rax + 8]
a_129ce5:
    mov qword ptr [rsp + 0x38], 0
a_129cee:
    mov esi, 8
a_129cf3:
    mov edi, 1
a_129cf8:
    mov qword ptr [rsp + 0x10], rax
a_129cfd:
    call qword ptr [rip + d_18a688]
a_129d03:
    test rax, rax
a_129d06:
    mov rbx, rax
a_129d09:
    .byte 0x0f, 0x84
    .long a_129f29 - . - 4
a_129d0f:
    mov qword ptr [rax], 0
a_129d16:
    mov rdi, r12
a_129d19:
    call a_129c0d
a_129d1e:
    test rax, rax
a_129d21:
    mov r15, rax
a_129d24:
    .byte 0x0f, 0x84
    .long a_129f29 - . - 4
a_129d2a:
    lea rax, [rsp + 0x38]
a_129d2f:
    mov rdi, r15
a_129d32:
    mov rdx, rax
a_129d35:
    lea rsi, [rip + d_188e69]
a_129d3c:
    mov qword ptr [rsp], rax
a_129d40:
    call a_12972c
a_129d45:
    test rax, rax
a_129d48:
    mov rdi, rax
a_129d4b:
    .byte 0x0f, 0x84
    .long a_129f20 - . - 4
a_129d51:
    call qword ptr [rip + d_18a628]
a_129d57:
    mov qword ptr [r12 + 8], rax
a_129d5c:
    mov rdx, qword ptr [rsp]
a_129d60:
    xor edi, edi
a_129d62:
    lea rsi, [rip + d_188e6e]
a_129d69:
    call a_12972c
a_129d6e:
    test rax, rax
a_129d71:
    mov qword ptr [rsp + 8], rax
a_129d76:
    .byte 0x0f, 0x84
    .long a_129f20 - . - 4
a_129d7c:
    mov rax, qword ptr [rsp + 0x38]
a_129d81:
    test rax, rax
a_129d84:
    .byte 0x74
    .byte (a_129d93 - . - 1) & 0xff
a_129d86:
    cmp byte ptr [rax], 0x3d
a_129d89:
    .byte 0x75
    .byte (a_129d93 - . - 1) & 0xff
a_129d8b:
    inc rax
a_129d8e:
    mov qword ptr [rsp + 0x38], rax
a_129d93:
    mov rax, qword ptr [rsp + 0x38]
a_129d98:
    test rax, rax
a_129d9b:
    .byte 0x74
    .byte (a_129db6 - . - 1) & 0xff
a_129d9d:
    movsx edi, byte ptr [rax]
a_129da0:
    test dil, dil
a_129da3:
    .byte 0x74
    .byte (a_129db6 - . - 1) & 0xff
a_129da5:
    call qword ptr [rip + d_18a4e0]
a_129dab:
    test eax, eax
a_129dad:
    .byte 0x74
    .byte (a_129db6 - . - 1) & 0xff
a_129daf:
    inc qword ptr [rsp + 0x38]
a_129db4:
    .byte 0xeb
    .byte (a_129d93 - . - 1) & 0xff
a_129db6:
    mov rax, qword ptr [rsp + 0x38]
a_129dbb:
    test rax, rax
a_129dbe:
    .byte 0x74
    .byte (a_129df0 - . - 1) & 0xff
a_129dc0:
    cmp byte ptr [rax], 0x22
a_129dc3:
    .byte 0x75
    .byte (a_129df0 - . - 1) & 0xff
a_129dc5:
    inc rax
a_129dc8:
    mov rdx, qword ptr [rsp]
a_129dcc:
    mov qword ptr [rsp + 0x38], rax
a_129dd1:
    lea rsi, [rip + d_1850a6]
a_129dd8:
    xor edi, edi
a_129dda:
    call a_12972c
a_129ddf:
    test rax, rax
a_129de2:
    mov r8, rax
a_129de5:
    .byte 0x75
    .byte (a_129dfd - . - 1) & 0xff
a_129de7:
    lea r8, [rip + d_188e82]
a_129dee:
    .byte 0xeb
    .byte (a_129dfd - . - 1) & 0xff
a_129df0:
    mov rdx, qword ptr [rsp]
a_129df4:
    lea rsi, [rip + d_188e69]
a_129dfb:
    .byte 0xeb
    .byte (a_129dd8 - . - 1) & 0xff
a_129dfd:
    mov rdx, qword ptr [rsp + 8]
a_129e02:
    mov qword ptr [rsp + 0x28], r8
a_129e07:
    mov rax, qword ptr [r12]
a_129e0b:
    mov edi, 0x10
a_129e10:
    sub rdx, r15
a_129e13:
    lea rcx, [rax + rdx]
a_129e17:
    mov rdx, r8
a_129e1a:
    sub rdx, r15
a_129e1d:
    mov qword ptr [rsp + 0x18], rcx
a_129e22:
    add rax, rdx
a_129e25:
    mov qword ptr [rsp + 0x20], rax
a_129e2a:
    call qword ptr [rip + d_18a698]
a_129e30:
    test rax, rax
a_129e33:
    mov r14, rax
a_129e36:
    .byte 0x0f, 0x84
    .long a_129f20 - . - 4
a_129e3c:
    mov edi, 0x10
a_129e41:
    call qword ptr [rip + d_18a698]
a_129e47:
    mov r8, qword ptr [rsp + 0x28]
a_129e4c:
    test rax, rax
a_129e4f:
    mov qword ptr [r14], rax
a_129e52:
    mov rdx, rax
a_129e55:
    .byte 0x74
    .byte (a_129ea2 - . - 1) & 0xff
a_129e57:
    mov rax, qword ptr [rsp + 0x18]
a_129e5c:
    mov qword ptr [rsp + 0x28], r8
a_129e61:
    mov rdi, qword ptr [rsp + 8]
a_129e66:
    mov qword ptr [rsp + 0x18], rdx
a_129e6b:
    mov qword ptr [rdx], rax
a_129e6e:
    call qword ptr [rip + d_18a628]
a_129e74:
    mov rdx, qword ptr [rsp + 0x18]
a_129e79:
    mov edi, 0x10
a_129e7e:
    mov qword ptr [rdx + 8], rax
a_129e82:
    call qword ptr [rip + d_18a698]
a_129e88:
    mov r8, qword ptr [rsp + 0x28]
a_129e8d:
    test rax, rax
a_129e90:
    mov qword ptr [r14 + 8], rax
a_129e94:
    mov rdx, rax
a_129e97:
    .byte 0x75
    .byte (a_129ead - . - 1) & 0xff
a_129e99:
    mov rdi, qword ptr [r14]
a_129e9c:
    call qword ptr [rip + d_18a690]
a_129ea2:
    mov rdi, r14
a_129ea5:
    call qword ptr [rip + d_18a690]
a_129eab:
    .byte 0xeb
    .byte (a_129f20 - . - 1) & 0xff
a_129ead:
    mov rax, qword ptr [rsp + 0x20]
a_129eb2:
    mov qword ptr [rsp + 8], rdx
a_129eb7:
    mov rdi, r8
a_129eba:
    mov qword ptr [rdx], rax
a_129ebd:
    call qword ptr [rip + d_18a628]
a_129ec3:
    mov rdx, qword ptr [rsp + 8]
a_129ec8:
    mov qword ptr [rdx + 8], rax
a_129ecc:
    xor eax, eax
a_129ece:
    mov rcx, qword ptr [rbx + rax*8]
a_129ed2:
    mov rdx, rax
a_129ed5:
    inc rax
a_129ed8:
    test rcx, rcx
a_129edb:
    .byte 0x75
    .byte (a_129ece - . - 1) & 0xff
a_129edd:
    lea rdx, [rdx*8 + 0x10]
a_129ee5:
    mov rdi, rbx
a_129ee8:
    mov qword ptr [rsp + 8], rdx
a_129eed:
    mov rsi, rdx
a_129ef0:
    call qword ptr [rip + d_18a680]
a_129ef6:
    mov rdx, qword ptr [rsp + 8]
a_129efb:
    test rax, rax
a_129efe:
    .byte 0x75
    .byte (a_129f0a - . - 1) & 0xff
a_129f00:
    mov rdi, r14
a_129f03:
    call a_1298cf
a_129f08:
    .byte 0xeb
    .byte (a_129f20 - . - 1) & 0xff
a_129f0a:
    mov qword ptr [rax + rdx - 0x10], r14
a_129f0f:
    mov rbx, rax
a_129f12:
    mov qword ptr [rax + rdx - 8], 0
a_129f1b:
    .byte 0xe9
    .long a_129d5c - . - 4
a_129f20:
    mov rdi, r15
a_129f23:
    call qword ptr [rip + d_18a690]
a_129f29:
    cmp qword ptr [r12 + 8], 0
a_129f2f:
    .byte 0x74
    .byte (a_129f45 - . - 1) & 0xff
a_129f31:
    mov rax, qword ptr [r12]
a_129f35:
    mov rcx, qword ptr [rsp + 0x10]
a_129f3a:
    cmp byte ptr [rax + rcx - 1], 0x2f
a_129f3f:
    .byte 0x0f, 0x84
    .long a_12a0ea - . - 4
a_129f45:
    mov rdi, rbp
a_129f48:
    call a_12981c
a_129f4d:
    xor esi, esi
a_129f4f:
    mov rdi, rbp
a_129f52:
    call a_129794
a_129f57:
    cmp al, 0x3c
a_129f59:
    .byte 0x0f, 0x84
    .long a_12a047 - . - 4
a_129f5f:
    mov rdi, rbp
a_129f62:
    xor r14d, r14d
a_129f65:
    call a_1297ee
a_129f6a:
    mov r15, qword ptr [rbp + 8]
a_129f6e:
    lea rax, [r15 + r14]
a_129f72:
    cmp rax, qword ptr [rbp + 0x10]
a_129f76:
    .byte 0x73
    .byte (a_129f86 - . - 1) & 0xff
a_129f78:
    xor esi, esi
a_129f7a:
    mov rdi, rbp
a_129f7d:
    call a_129794
a_129f82:
    cmp al, 0x3c
a_129f84:
    .byte 0x75
    .byte (a_129f9c - . - 1) & 0xff
a_129f86:
    xor esi, esi
a_129f88:
    mov rdi, rbp
a_129f8b:
    call a_129794
a_129f90:
    dec r14
a_129f93:
    cmp al, 0x3c
a_129f95:
    .byte 0x74
    .byte (a_129fc7 - . - 1) & 0xff
a_129f97:
    .byte 0xe9
    .long a_12a127 - . - 4
a_129f9c:
    mov esi, 1
a_129fa1:
    mov rdi, rbp
a_129fa4:
    call a_1297d5
a_129fa9:
    inc r14
a_129fac:
    .byte 0xeb
    .byte (a_129f6e - . - 1) & 0xff
a_129fae:
    mov rax, qword ptr [rbp]
a_129fb2:
    add rax, r14
a_129fb5:
    dec r14
a_129fb8:
    movzx edi, byte ptr [rax + r15]
a_129fbd:
    call qword ptr [rip + d_18a4e0]
a_129fc3:
    test eax, eax
a_129fc5:
    .byte 0x74
    .byte (a_129fdd - . - 1) & 0xff
a_129fc7:
    lea rax, [r14 + 1]
a_129fcb:
    cmp r14, -1
a_129fcf:
    mov qword ptr [rsp], rax
a_129fd3:
    .byte 0x75
    .byte (a_129fae - . - 1) & 0xff
a_129fd5:
    mov qword ptr [rsp], 0
a_129fdd:
    mov edi, 0x10
a_129fe2:
    call qword ptr [rip + d_18a698]
a_129fe8:
    add r15, qword ptr [rbp]
a_129fec:
    mov r14, rax
a_129fef:
    mov qword ptr [rax], r15
a_129ff2:
    mov rax, qword ptr [rsp]
a_129ff6:
    mov qword ptr [r14 + 8], rax
a_129ffa:
    .byte 0xeb
    .byte (a_12a063 - . - 1) & 0xff
a_129ffc:
    mov rdi, rbp
a_129fff:
    .byte 0xe8
    .long a_129c76 - . - 4
a_12a004:
    test rax, rax
a_12a007:
    mov r15, rax
a_12a00a:
    .byte 0x0f, 0x84
    .long a_12a17b - . - 4
a_12a010:
    xor eax, eax
a_12a012:
    mov rcx, qword ptr [r13 + rax*8]
a_12a017:
    mov rdx, rax
a_12a01a:
    inc rax
a_12a01d:
    test rcx, rcx
a_12a020:
    .byte 0x75
    .byte (a_12a012 - . - 1) & 0xff
a_12a022:
    lea r14, [rdx*8 + 0x10]
a_12a02a:
    mov rdi, r13
a_12a02d:
    mov rsi, r14
a_12a030:
    call qword ptr [rip + d_18a680]
a_12a036:
    mov qword ptr [rax + r14 - 0x10], r15
a_12a03b:
    mov r13, rax
a_12a03e:
    mov qword ptr [rax + r14 - 8], 0
a_12a047:
    mov rdi, rbp
a_12a04a:
    call a_12981c
a_12a04f:
    mov esi, 1
a_12a054:
    mov rdi, rbp
a_12a057:
    call a_129794
a_12a05c:
    cmp al, 0x2f
a_12a05e:
    .byte 0x75
    .byte (a_129ffc - . - 1) & 0xff
a_12a060:
    xor r14d, r14d
a_12a063:
    mov rdi, rbp
a_12a066:
    call a_1297ee
a_12a06b:
    xor esi, esi
a_12a06d:
    mov rdi, rbp
a_12a070:
    call a_129794
a_12a075:
    cmp al, 0x3c
a_12a077:
    .byte 0x74
    .byte (a_12a095 - . - 1) & 0xff
a_12a079:
    xor esi, esi
a_12a07b:
    mov rdi, rbp
a_12a07e:
    call a_129794
a_12a083:
    mov esi, 1
a_12a088:
    mov rdi, rbp
a_12a08b:
    call a_129794
a_12a090:
    .byte 0xe9
    .long a_12a12a - . - 4
a_12a095:
    mov esi, 1
a_12a09a:
    mov rdi, rbp
a_12a09d:
    call a_129794
a_12a0a2:
    cmp al, 0x2f
a_12a0a4:
    .byte 0x75
    .byte (a_12a079 - . - 1) & 0xff
a_12a0a6:
    mov esi, 2
a_12a0ab:
    mov rdi, rbp
a_12a0ae:
    call a_1297d5
a_12a0b3:
    call a_1298ee
a_12a0b8:
    test rax, rax
a_12a0bb:
    mov r15, rax
a_12a0be:
    .byte 0x74
    .byte (a_12a12d - . - 1) & 0xff
a_12a0c0:
    mov rdx, qword ptr [r12 + 8]
a_12a0c5:
    xor eax, eax
a_12a0c7:
    cmp rdx, qword ptr [r15 + 8]
a_12a0cb:
    .byte 0x75
    .byte (a_12a12d - . - 1) & 0xff
a_12a0cd:
    cmp rdx, rax
a_12a0d0:
    .byte 0x0f, 0x84
    .long a_12a180 - . - 4
a_12a0d6:
    mov rcx, qword ptr [r15]
a_12a0d9:
    mov rsi, qword ptr [r12]
a_12a0dd:
    mov cl, byte ptr [rcx + rax]
a_12a0e0:
    cmp byte ptr [rsi + rax], cl
a_12a0e3:
    .byte 0x75
    .byte (a_12a12d - . - 1) & 0xff
a_12a0e5:
    inc rax
a_12a0e8:
    .byte 0xeb
    .byte (a_12a0cd - . - 1) & 0xff
a_12a0ea:
    xor r14d, r14d
a_12a0ed:
    mov rax, qword ptr [r12 + 8]
a_12a0f2:
    test rax, rax
a_12a0f5:
    .byte 0x74
    .byte (a_12a10b - . - 1) & 0xff
a_12a0f7:
    mov rcx, qword ptr [r12]
a_12a0fb:
    lea rdx, [rax - 1]
a_12a0ff:
    cmp byte ptr [rcx + rax - 1], 0x2f
a_12a104:
    .byte 0x75
    .byte (a_12a10b - . - 1) & 0xff
a_12a106:
    mov qword ptr [r12 + 8], rdx
a_12a10b:
    mov edi, 0x20
a_12a110:
    call qword ptr [rip + d_18a698]
a_12a116:
    mov qword ptr [rax], r12
a_12a119:
    mov qword ptr [rax + 8], r14
a_12a11d:
    mov qword ptr [rax + 0x10], rbx
a_12a121:
    mov qword ptr [rax + 0x18], r13
a_12a125:
    .byte 0xeb
    .byte (a_12a18d - . - 1) & 0xff
a_12a127:
    xor r14d, r14d
a_12a12a:
    xor r15d, r15d
a_12a12d:
    mov rdi, r12
a_12a130:
    call a_129788
a_12a135:
    test r15, r15
a_12a138:
    .byte 0x74
    .byte (a_12a142 - . - 1) & 0xff
a_12a13a:
    mov rdi, r15
a_12a13d:
    call a_129788
a_12a142:
    test r14, r14
a_12a145:
    .byte 0x74
    .byte (a_12a14f - . - 1) & 0xff
a_12a147:
    mov rdi, r14
a_12a14a:
    call a_129788
a_12a14f:
    mov rbx, r13
a_12a152:
    mov rax, qword ptr [rbx]
a_12a155:
    test rax, rax
a_12a158:
    .byte 0x74
    .byte (a_12a168 - . - 1) & 0xff
a_12a15a:
    mov rdi, rax
a_12a15d:
    add rbx, 8
a_12a161:
    call a_12999e
a_12a166:
    .byte 0xeb
    .byte (a_12a152 - . - 1) & 0xff
a_12a168:
    mov qword ptr [rsp], rax
a_12a16c:
    mov rdi, r13
a_12a16f:
    call qword ptr [rip + d_18a690]
a_12a175:
    mov rax, qword ptr [rsp]
a_12a179:
    .byte 0xeb
    .byte (a_12a18d - . - 1) & 0xff
a_12a17b:
    xor r14d, r14d
a_12a17e:
    .byte 0xeb
    .byte (a_12a12d - . - 1) & 0xff
a_12a180:
    mov rdi, r15
a_12a183:
    call a_129788
a_12a188:
    .byte 0xe9
    .long a_12a0ed - . - 4
a_12a18d:
    add rsp, 0x48
a_12a191:
    pop rbx
a_12a192:
    pop rbp
a_12a193:
    pop r12
a_12a195:
    pop r13
a_12a197:
    pop r14
a_12a199:
    pop r15
a_12a19b:
    ret
