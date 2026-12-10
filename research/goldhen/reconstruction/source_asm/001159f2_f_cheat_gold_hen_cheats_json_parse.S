/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1159f2, "ax"
    .globl f_cheat_gold_hen_cheats_json_parse
f_cheat_gold_hen_cheats_json_parse:
    .globl a_1159f2
a_1159f2:
    endbr64
a_1159f6:
    push r15
a_1159f8:
    push r14
a_1159fa:
    push r13
a_1159fc:
    push r12
a_1159fe:
    push rbp
a_1159ff:
    push rbx
a_115a00:
    lea r11, [rsp - 0xa000]
a_115a08:
    sub rsp, 0x1000
a_115a0f:
    or dword ptr [rsp], 0
a_115a13:
    cmp rsp, r11
a_115a16:
    .byte 0x75
    .byte (a_115a08 - . - 1) & 0xff
a_115a18:
    sub rsp, 0x238
a_115a1f:
    movzx ecx, byte ptr [rip + d_18a2a0]
a_115a26:
    lea rbp, [rsp + 0x130]
a_115a2e:
    mov rsi, rdi
a_115a31:
    imul rax, rcx, 0xa0
a_115a38:
    mov dword ptr [rsp + 4], ecx
a_115a3c:
    lea rcx, [rip + d_189d48]
a_115a43:
    lea r12, [rcx + rax + 0x5c]
a_115a48:
    mov rdi, r12
a_115a4b:
    call qword ptr [rip + d_18a620]
a_115a51:
    mov rcx, r12
a_115a54:
    lea rdx, [rip + d_184f0b]
a_115a5b:
    lea rsi, [rip + d_185051]
a_115a62:
    mov rdi, rbp
a_115a65:
    xor eax, eax
a_115a67:
    call qword ptr [rip + d_18a670]
a_115a6d:
    xor ecx, ecx
a_115a6f:
    lea rdx, [rsp + 0x40]
a_115a74:
    lea rsi, [rsp + 0x38]
a_115a79:
    mov rdi, rbp
a_115a7c:
    call a_127b39
a_115a81:
    test eax, eax
a_115a83:
    .byte 0x0f, 0x85
    .long a_115eb4 - . - 4
a_115a89:
    mov rdi, qword ptr [rsp + 0x38]
a_115a8e:
    lea rsi, [rsp + 0x230]
a_115a96:
    mov edx, 0x400
a_115a9b:
    call a_1296b5
a_115aa0:
    test rax, rax
a_115aa3:
    mov r12, rax
a_115aa6:
    .byte 0x0f, 0x84
    .long a_115eb4 - . - 4
a_115aac:
    lea rsi, [rip + d_185057]
a_115ab3:
    mov rdi, rax
a_115ab6:
    call a_1292ba
a_115abb:
    test rax, rax
a_115abe:
    mov rbx, rax
a_115ac1:
    .byte 0x0f, 0x84
    .long a_115eb4 - . - 4
a_115ac7:
    cmp dword ptr [rax + 0x20], 1
a_115acb:
    .byte 0x0f, 0x85
    .long a_115eb4 - . - 4
a_115ad1:
    mov edi, 0x10
a_115ad6:
    call a_11c085
a_115adb:
    mov rbx, qword ptr [rbx + 0x10]
a_115adf:
    mov qword ptr [rax], 0
a_115ae6:
    mov qword ptr [rax + 8], 0
a_115aee:
    mov rbp, rax
a_115af1:
    test rbx, rbx
a_115af4:
    .byte 0x74
    .byte (a_115b10 - . - 1) & 0xff
a_115af6:
    mov rdi, qword ptr [rbx + 0x10]
a_115afa:
    call qword ptr [rip + d_18a5e8]
a_115b00:
    mov rdi, rbp
a_115b03:
    mov rsi, rax
a_115b06:
    call a_137eda
a_115b0b:
    mov rbx, qword ptr [rbx]
a_115b0e:
    .byte 0xeb
    .byte (a_115af1 - . - 1) & 0xff
a_115b10:
    movsxd rax, dword ptr [rsp + 4]
a_115b15:
    mov edi, 0x10
a_115b1a:
    imul r13, rax, 0xa0
a_115b21:
    mov qword ptr [rsp + 8], rax
a_115b26:
    lea rax, [rip + d_189d48]
a_115b2d:
    add r13, rax
a_115b30:
    mov qword ptr [r13 + 0xe8], rbp
a_115b37:
    call a_11c085
a_115b3c:
    mov dword ptr [r13 + 0xf0], 0
a_115b47:
    lea rsi, [rip + d_18505f]
a_115b4e:
    mov qword ptr [rax], 0
a_115b55:
    mov rdi, r12
a_115b58:
    mov qword ptr [rax + 8], 0
a_115b60:
    mov r15, rax
a_115b63:
    call a_1292ba
a_115b68:
    test rax, rax
a_115b6b:
    mov r13, rax
a_115b6e:
    .byte 0x0f, 0x84
    .long a_115d9e - . - 4
a_115b74:
    lea rsi, [rip + d_185066]
a_115b7b:
    mov rdi, rax
a_115b7e:
    call a_1292f3
a_115b83:
    lea rsi, [rip + d_18919f]
a_115b8a:
    mov rdi, r13
a_115b8d:
    call a_1292ba
a_115b92:
    test rax, rax
a_115b95:
    mov r14, rax
a_115b98:
    .byte 0x0f, 0x84
    .long a_115eb4 - . - 4
a_115b9e:
    cmp dword ptr [rax + 0x20], 1
a_115ba2:
    .byte 0x0f, 0x85
    .long a_115eb4 - . - 4
a_115ba8:
    lea rsi, [rip + d_185071]
a_115baf:
    mov rdi, r13
a_115bb2:
    call a_1292f3
a_115bb7:
    lea rsi, [rip + d_18507d]
a_115bbe:
    mov rdi, r13
a_115bc1:
    mov rbp, rax
a_115bc4:
    call a_1292ba
a_115bc9:
    test rax, rax
a_115bcc:
    .byte 0x74
    .byte (a_115bd5 - . - 1) & 0xff
a_115bce:
    cmp dword ptr [rax + 0x20], 6
a_115bd2:
    sete bl
a_115bd5:
    mov edi, 0x10
a_115bda:
    call a_11c085
a_115bdf:
    mov r14, qword ptr [r14 + 0x10]
a_115be3:
    mov qword ptr [rax], 0
a_115bea:
    mov qword ptr [rax + 8], 0
a_115bf2:
    mov r13, rax
a_115bf5:
    test r14, r14
a_115bf8:
    lea r11, [rip + d_185082]
a_115bff:
    lea r8, [rsp + 0xe0]
a_115c07:
    .byte 0x0f, 0x84
    .long a_115cd2 - . - 4
a_115c0d:
    mov rsi, r11
a_115c10:
    mov rdi, r14
a_115c13:
    mov qword ptr [rsp + 0x20], r8
a_115c18:
    call a_1292f3
a_115c1d:
    mov rdi, r14
a_115c20:
    lea rsi, [rip + d_1888ee]
a_115c27:
    mov qword ptr [rsp + 0x10], rax
a_115c2c:
    call a_1292f3
a_115c31:
    mov rdi, qword ptr [rsp + 0x10]
a_115c36:
    mov edx, 0x10
a_115c3b:
    mov qword ptr [rsp + 0x18], rax
a_115c40:
    xor esi, esi
a_115c42:
    call qword ptr [rip + d_18a5a8]
a_115c48:
    mov rsi, qword ptr [rsp + 0x20]
a_115c4d:
    mov rdi, qword ptr [rsp + 0x18]
a_115c52:
    mov qword ptr [rsp + 0x10], rax
a_115c57:
    call a_127894
a_115c5c:
    mov rdx, qword ptr [rsp + 0x10]
a_115c61:
    mov dword ptr [rsp + 0x70], 0
a_115c69:
    mov qword ptr [rsp + 0x98], rax
a_115c71:
    mov rax, qword ptr [rsp + 0xe0]
a_115c79:
    mov byte ptr [rsp + 0x80], bl
a_115c80:
    mov qword ptr [rsp + 0x88], 0
a_115c8c:
    sub rsp, 0x40
a_115c90:
    mov qword ptr [rsp + 0xb8], rdx
a_115c98:
    mov ecx, 0xe
a_115c9d:
    mov qword ptr [rsp + 0xd0], 0
a_115ca9:
    mov qword ptr [rsp + 0xe0], rax
a_115cb1:
    lea rsi, [rsp + 0xb0]
a_115cb9:
    mov rdi, rsp
a_115cbc:
    .byte 0xf3, 0xa5
a_115cbe:
    mov rdi, r13
a_115cc1:
    call a_137f5a
a_115cc6:
    mov r14, qword ptr [r14]
a_115cc9:
    add rsp, 0x40
a_115ccd:
    .byte 0xe9
    .long a_115bf5 - . - 4
a_115cd2:
    imul rbx, qword ptr [rsp + 8], 0xa0
a_115cdb:
    lea rax, [rip + d_189d48]
a_115ce2:
    mov rdi, r8
a_115ce5:
    mov qword ptr [rsp + 8], r8
a_115cea:
    lea rsi, [rip + d_185048]
a_115cf1:
    add rbx, rax
a_115cf4:
    mov edx, dword ptr [rbx + 0xf0]
a_115cfa:
    lea eax, [rdx + 1]
a_115cfd:
    mov dword ptr [rbx + 0xf0], eax
a_115d03:
    xor eax, eax
a_115d05:
    call qword ptr [rip + d_18a670]
a_115d0b:
    mov rdi, qword ptr [rsp + 8]
a_115d10:
    call qword ptr [rip + d_18a5e8]
a_115d16:
    mov dword ptr [rsp + 0x50], 0x65646f
a_115d1e:
    lea rdi, [rsp + 0x48]
a_115d23:
    mov qword ptr [rsp + 0xa8], rax
a_115d2b:
    movabs rax, 0x432072657473614d
a_115d35:
    mov qword ptr [rsp + 0x48], rax
a_115d3a:
    call qword ptr [rip + d_18a5e8]
a_115d40:
    test rbp, rbp
a_115d43:
    mov qword ptr [rsp + 0xb0], rax
a_115d4b:
    .byte 0x74
    .byte (a_115d59 - . - 1) & 0xff
a_115d4d:
    mov rdi, rbp
a_115d50:
    call qword ptr [rip + d_18a5e8]
a_115d56:
    mov rbp, rax
a_115d59:
    mov qword ptr [rsp + 0xb8], rbp
a_115d61:
    sub rsp, 0x30
a_115d65:
    mov byte ptr [rsp + 0xf0], 1
a_115d6d:
    mov ecx, 0xa
a_115d72:
    mov dword ptr [rsp + 0xf4], 0
a_115d7d:
    mov qword ptr [rsp + 0xf8], r13
a_115d85:
    lea rsi, [rsp + 0xd8]
a_115d8d:
    mov rdi, rsp
a_115d90:
    .byte 0xf3, 0xa5
a_115d92:
    mov rdi, r15
a_115d95:
    call a_137ff8
a_115d9a:
    add rsp, 0x30
a_115d9e:
    lea rsi, [rip + d_185089]
a_115da5:
    mov rdi, r12
a_115da8:
    call a_1292ba
a_115dad:
    test rax, rax
a_115db0:
    .byte 0x0f, 0x84
    .long a_115eb4 - . - 4
a_115db6:
    cmp dword ptr [rax + 0x20], 1
a_115dba:
    .byte 0x0f, 0x85
    .long a_115eb4 - . - 4
a_115dc0:
    mov rbx, qword ptr [rax + 0x10]
a_115dc4:
    movsxd rax, dword ptr [rsp + 4]
a_115dc9:
    mov qword ptr [rsp + 0x10], rax
a_115dce:
    .byte 0xe9
    .long a_115e80 - . - 4
a_115dd3:
    imul rax, qword ptr [rsp + 0x10], 0xa0
a_115ddc:
    lea rcx, [rip + d_189d48]
a_115de3:
    lea r13, [rsp + 0xe0]
a_115deb:
    lea rsi, [rip + d_185048]
a_115df2:
    mov rdi, r13
a_115df5:
    add rax, rcx
a_115df8:
    mov edx, dword ptr [rax + 0xf0]
a_115dfe:
    lea ecx, [rdx + 1]
a_115e01:
    mov dword ptr [rax + 0xf0], ecx
a_115e07:
    xor eax, eax
a_115e09:
    call qword ptr [rip + d_18a670]
a_115e0f:
    mov rdi, r13
a_115e12:
    call qword ptr [rip + d_18a5e8]
a_115e18:
    mov rdi, qword ptr [rsp + 8]
a_115e1d:
    mov qword ptr [rsp + 0x48], rax
a_115e22:
    call qword ptr [rip + d_18a5e8]
a_115e28:
    test rbp, rbp
a_115e2b:
    mov qword ptr [rsp + 0x50], rax
a_115e30:
    .byte 0x74
    .byte (a_115e3e - . - 1) & 0xff
a_115e32:
    mov rdi, rbp
a_115e35:
    call qword ptr [rip + d_18a5e8]
a_115e3b:
    mov rbp, rax
a_115e3e:
    mov qword ptr [rsp + 0x58], rbp
a_115e43:
    sub rsp, 0x30
a_115e47:
    mov byte ptr [rsp + 0x90], 0
a_115e4f:
    mov ecx, 0xa
a_115e54:
    mov dword ptr [rsp + 0x94], 0
a_115e5f:
    mov qword ptr [rsp + 0x98], r12
a_115e67:
    lea rsi, [rsp + 0x78]
a_115e6c:
    mov rdi, rsp
a_115e6f:
    .byte 0xf3, 0xa5
a_115e71:
    mov rdi, r15
a_115e74:
    call a_137ff8
a_115e79:
    mov rbx, qword ptr [rbx]
a_115e7c:
    add rsp, 0x30
a_115e80:
    test rbx, rbx
a_115e83:
    .byte 0x0f, 0x84
    .long a_116016 - . - 4
a_115e89:
    lea rsi, [rip + d_18610e]
a_115e90:
    mov rdi, rbx
a_115e93:
    call a_1292f3
a_115e98:
    lea rsi, [rip + d_18919f]
a_115e9f:
    mov rdi, rbx
a_115ea2:
    mov qword ptr [rsp + 8], rax
a_115ea7:
    call a_1292ba
a_115eac:
    test rax, rax
a_115eaf:
    mov r14, rax
a_115eb2:
    .byte 0x75
    .byte (a_115ebb - . - 1) & 0xff
a_115eb4:
    xor eax, eax
a_115eb6:
    .byte 0xe9
    .long a_11603c - . - 4
a_115ebb:
    cmp dword ptr [rax + 0x20], 1
a_115ebf:
    .byte 0x75
    .byte (a_115eb4 - . - 1) & 0xff
a_115ec1:
    lea rsi, [rip + d_185071]
a_115ec8:
    mov rdi, rbx
a_115ecb:
    call a_1292f3
a_115ed0:
    lea rsi, [rip + d_18507d]
a_115ed7:
    mov rdi, rbx
a_115eda:
    mov rbp, rax
a_115edd:
    xor r13d, r13d
a_115ee0:
    call a_1292ba
a_115ee5:
    test rax, rax
a_115ee8:
    .byte 0x74
    .byte (a_115ef2 - . - 1) & 0xff
a_115eea:
    cmp dword ptr [rax + 0x20], 6
a_115eee:
    sete r13b
a_115ef2:
    mov edi, 0x10
a_115ef7:
    call a_11c085
a_115efc:
    mov r14, qword ptr [r14 + 0x10]
a_115f00:
    mov qword ptr [rax], 0
a_115f07:
    mov qword ptr [rax + 8], 0
a_115f0f:
    mov r12, rax
a_115f12:
    test r14, r14
a_115f15:
    lea r10, [rip + d_185082]
a_115f1c:
    .byte 0x0f, 0x84
    .long a_115dd3 - . - 4
a_115f22:
    mov rsi, r10
a_115f25:
    mov rdi, r14
a_115f28:
    call a_1292f3
a_115f2d:
    mov rdi, r14
a_115f30:
    lea rsi, [rip + d_1888ee]
a_115f37:
    mov qword ptr [rsp + 0x20], rax
a_115f3c:
    call a_1292f3
a_115f41:
    mov rdi, r14
a_115f44:
    lea rsi, [rip + d_18508e]
a_115f4b:
    mov qword ptr [rsp + 0x28], rax
a_115f50:
    call a_1292f3
a_115f55:
    mov rdi, qword ptr [rsp + 0x20]
a_115f5a:
    mov edx, 0x10
a_115f5f:
    mov qword ptr [rsp + 0x18], rax
a_115f64:
    xor esi, esi
a_115f66:
    call qword ptr [rip + d_18a5a8]
a_115f6c:
    mov rdi, qword ptr [rsp + 0x18]
a_115f71:
    lea rsi, [rsp + 0x48]
a_115f76:
    mov qword ptr [rsp + 0x20], rax
a_115f7b:
    call a_127894
a_115f80:
    mov rdi, qword ptr [rsp + 0x28]
a_115f85:
    lea rsi, [rsp + 0xe0]
a_115f8d:
    mov qword ptr [rsp + 0x18], rax
a_115f92:
    call a_127894
a_115f97:
    mov rdx, qword ptr [rsp + 0x18]
a_115f9c:
    mov dword ptr [rsp + 0xa8], 0
a_115fa7:
    mov rcx, qword ptr [rsp + 0x20]
a_115fac:
    mov qword ptr [rsp + 0xd0], rax
a_115fb4:
    mov rax, qword ptr [rsp + 0xe0]
a_115fbc:
    mov byte ptr [rsp + 0xb8], r13b
a_115fc4:
    sub rsp, 0x40
a_115fc8:
    mov qword ptr [rsp + 0x100], rdx
a_115fd0:
    mov rdx, qword ptr [rsp + 0x88]
a_115fd8:
    mov qword ptr [rsp + 0xf0], rcx
a_115fe0:
    mov qword ptr [rsp + 0x118], rax
a_115fe8:
    mov ecx, 0xe
a_115fed:
    mov qword ptr [rsp + 0x108], rdx
a_115ff5:
    lea rsi, [rsp + 0xe8]
a_115ffd:
    mov rdi, rsp
a_116000:
    .byte 0xf3, 0xa5
a_116002:
    mov rdi, r12
a_116005:
    call a_137f5a
a_11600a:
    mov r14, qword ptr [r14]
a_11600d:
    add rsp, 0x40
a_116011:
    .byte 0xe9
    .long a_115f12 - . - 4
a_116016:
    movsxd rax, dword ptr [rsp + 4]
a_11601b:
    lea rcx, [rip + d_189d48]
a_116022:
    imul rax, rax, 0xa0
a_116029:
    add rax, rcx
a_11602c:
    mov dword ptr [rax + 0x58], 3
a_116033:
    mov qword ptr [rax + 0xe0], r15
a_11603a:
    mov al, 1
a_11603c:
    add rsp, 0xa238
a_116043:
    pop rbx
a_116044:
    pop rbp
a_116045:
    pop r12
a_116047:
    pop r13
a_116049:
    pop r14
a_11604b:
    pop r15
a_11604d:
    ret
