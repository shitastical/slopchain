/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_124df8, "ax"
    .globl f_config_key_event_goldhen_cheat_load
f_config_key_event_goldhen_cheat_load:
a_124df8:
    endbr64
a_124dfc:
    push r15
a_124dfe:
    push r14
a_124e00:
    push r13
a_124e02:
    push r12
a_124e04:
    push rbp
a_124e05:
    push rbx
a_124e06:
    sub rsp, 0x18
a_124e0a:
    mov r13, rdx
a_124e0d:
    mov qword ptr [rsp], rdi
a_124e11:
    mov rdi, rdx
a_124e14:
    mov qword ptr [rsp + 8], rsi
a_124e19:
    lea rsi, [rip + d_1886df]
a_124e20:
    call a_1383dc
a_124e25:
    lea rsi, [rip + d_1886e7]
a_124e2c:
    mov rdi, r13
a_124e2f:
    mov ebx, eax
a_124e31:
    lea r15, [rip + d_187d6e]
a_124e38:
    call a_1383dc
a_124e3d:
    mov rdi, qword ptr [rsp]
a_124e41:
    lea rsi, [rip + d_1886f4]
a_124e48:
    mov r14d, eax
a_124e4b:
    call a_1380ed
a_124e50:
    mov rsi, r15
a_124e53:
    mov r12, qword ptr [rip + d_18a3f8]
a_124e5a:
    mov rdi, rax
a_124e5d:
    mov rbp, rax
a_124e60:
    call a_138095
a_124e65:
    mov rdi, rax
a_124e68:
    call r12
a_124e6b:
    test rax, rax
a_124e6e:
    mov r12, rax
a_124e71:
    .byte 0x0f, 0x84
    .long a_125098 - . - 4
a_124e77:
    lea rsi, [rip + d_1885ae]
a_124e7e:
    mov rdi, rax
a_124e81:
    call qword ptr [rip + d_18a638]
a_124e87:
    test eax, eax
a_124e89:
    .byte 0x75
    .byte (a_124e9e - . - 1) & 0xff
a_124e8b:
    cmp byte ptr [rip + d_18aad8], 0
a_124e92:
    .byte 0x75
    .byte (a_124e9e - . - 1) & 0xff
a_124e94:
    test r14d, r14d
a_124e97:
    .byte 0x74
    .byte (a_124eb7 - . - 1) & 0xff
a_124e99:
    .byte 0xe9
    .long a_125098 - . - 4
a_124e9e:
    lea rsi, [rip + d_188589]
a_124ea5:
    mov rdi, r12
a_124ea8:
    call qword ptr [rip + d_18a638]
a_124eae:
    test eax, eax
a_124eb0:
    .byte 0x74
    .byte (a_124f29 - . - 1) & 0xff
a_124eb2:
    .byte 0xe9
    .long a_124fa1 - . - 4
a_124eb7:
    cmp ebx, 0xb
a_124eba:
    .byte 0x74
    .byte (a_124ecc - . - 1) & 0xff
a_124ebc:
    cmp ebx, 0xc
a_124ebf:
    .byte 0x0f, 0x85
    .long a_125098 - . - 4
a_124ec5:
    call a_115842
a_124eca:
    .byte 0xeb
    .byte (a_124ed1 - . - 1) & 0xff
a_124ecc:
    call a_1157ee
a_124ed1:
    test al, al
a_124ed3:
    .byte 0x0f, 0x84
    .long a_125098 - . - 4
a_124ed9:
    sub rsp, 0x560
a_124ee0:
    mov byte ptr [rip + d_18aad8], 1
a_124ee7:
    mov rdi, rsp
a_124eea:
    lea rsi, [rip + d_189d48]
a_124ef1:
    mov ecx, 0x158
a_124ef6:
    .byte 0xf3, 0xa5
a_124ef8:
    call a_115998
a_124efd:
    mov rdi, rsp
a_124f00:
    lea rsi, [rip + d_189d48]
a_124f07:
    mov ecx, 0x158
a_124f0c:
    .byte 0xf3, 0xa5
a_124f0e:
    mov rdi, rbp
a_124f11:
    call a_1175aa
a_124f16:
    mov byte ptr [rip + d_18aad8], 0
a_124f1d:
    add rsp, 0x560
a_124f24:
    .byte 0xe9
    .long a_125098 - . - 4
a_124f29:
    test r14d, r14d
a_124f2c:
    .byte 0x0f, 0x85
    .long a_125098 - . - 4
a_124f32:
    cmp ebx, 7
a_124f35:
    .byte 0x0f, 0x85
    .long a_125098 - . - 4
a_124f3b:
    mov rdi, qword ptr [rip + d_18a9c0]
a_124f42:
    lea rdx, [rip + d_1876ad]
a_124f49:
    lea rsi, [rip + d_1876b9]
a_124f50:
    call a_11e562
a_124f55:
    mov rdi, qword ptr [rip + d_18a9c0]
a_124f5c:
    lea rcx, [rip + d_1876d7]
a_124f63:
    mov rsi, rax
a_124f66:
    mov rdx, rbp
a_124f69:
    call a_138f8a
a_124f6e:
    test rax, rax
a_124f71:
    mov rdi, rax
a_124f74:
    .byte 0x0f, 0x84
    .long a_125098 - . - 4
a_124f7a:
    mov rsi, r15
a_124f7d:
    mov rbx, qword ptr [rip + d_18a3f8]
a_124f84:
    call a_138095
a_124f89:
    mov rdi, rax
a_124f8c:
    call rbx
a_124f8e:
    mov rbp, rax
a_124f91:
    mov rdi, rax
a_124f94:
    call a_11fc0a
a_124f99:
    mov rdi, rbp
a_124f9c:
    .byte 0xe9
    .long a_125077 - . - 4
a_124fa1:
    lea rsi, [rip + d_188548]
a_124fa8:
    mov rdi, r12
a_124fab:
    call qword ptr [rip + d_18a638]
a_124fb1:
    or eax, r14d
a_124fb4:
    .byte 0x0f, 0x85
    .long a_125098 - . - 4
a_124fba:
    cmp ebx, 7
a_124fbd:
    .byte 0x0f, 0x85
    .long a_12507f - . - 4
a_124fc3:
    mov rdi, qword ptr [rip + d_18a9c0]
a_124fca:
    lea rdx, [rip + d_1876ad]
a_124fd1:
    lea rsi, [rip + d_1876b9]
a_124fd8:
    call a_11e562
a_124fdd:
    mov rdi, qword ptr [rip + d_18a9c0]
a_124fe4:
    lea rcx, [rip + d_1876d7]
a_124feb:
    mov rsi, rax
a_124fee:
    mov rdx, rbp
a_124ff1:
    call a_138f8a
a_124ff6:
    test rax, rax
a_124ff9:
    mov rdi, rax
a_124ffc:
    .byte 0x0f, 0x84
    .long a_125098 - . - 4
a_125002:
    mov rsi, r15
a_125005:
    call a_138095
a_12500a:
    mov rdi, rax
a_12500d:
    call qword ptr [rip + d_18a3f8]
a_125013:
    mov r14, rax
a_125016:
    mov rdi, rax
a_125019:
    call a_11f7c8
a_12501e:
    mov rdi, r14
a_125021:
    call a_126694
a_125026:
    test rax, rax
a_125029:
    .byte 0x74
    .byte (a_125033 - . - 1) & 0xff
a_12502b:
    mov rdi, r14
a_12502e:
    call a_127352
a_125033:
    mov rdi, rbp
a_125036:
    call a_11eba0
a_12503b:
    mov rdi, qword ptr [rip + d_18a9c0]
a_125042:
    xor ecx, ecx
a_125044:
    mov rsi, rax
a_125047:
    lea rdx, [rip + d_1886fc]
a_12504e:
    call a_11e7be
a_125053:
    test rax, rax
a_125056:
    .byte 0x75
    .byte (a_125062 - . - 1) & 0xff
a_125058:
    mov rdi, rbp
a_12505b:
    call a_11ffaa
a_125060:
    .byte 0xeb
    .byte (a_125074 - . - 1) & 0xff
a_125062:
    test rbp, rbp
a_125065:
    .byte 0x74
    .byte (a_12506e - . - 1) & 0xff
a_125067:
    mov rdi, rbp
a_12506a:
    call rax
a_12506c:
    .byte 0xeb
    .byte (a_125070 - . - 1) & 0xff
a_12506e:
    call rax
a_125070:
    test eax, eax
a_125072:
    .byte 0x74
    .byte (a_125058 - . - 1) & 0xff
a_125074:
    mov rdi, r14
a_125077:
    call qword ptr [rip + d_18a3c8]
a_12507d:
    .byte 0xeb
    .byte (a_125098 - . - 1) & 0xff
a_12507f:
    cmp ebx, 0xb
a_125082:
    mov esi, 1
a_125087:
    .byte 0x74
    .byte (a_125090 - . - 1) & 0xff
a_125089:
    cmp ebx, 0xc
a_12508c:
    .byte 0x75
    .byte (a_125098 - . - 1) & 0xff
a_12508e:
    xor esi, esi
a_125090:
    mov rdi, rbp
a_125093:
    call a_12014e
a_125098:
    mov rdi, r12
a_12509b:
    call qword ptr [rip + d_18a3c8]
a_1250a1:
    mov rax, qword ptr [rip + d_18ab08]
a_1250a8:
    mov rcx, r13
a_1250ab:
    mov rdx, qword ptr [rsp + 8]
a_1250b0:
    mov rsi, qword ptr [rsp]
a_1250b4:
    mov rdi, qword ptr [rax + 8]
a_1250b8:
    add rsp, 0x18
a_1250bc:
    pop rbx
a_1250bd:
    pop rbp
a_1250be:
    pop r12
a_1250c0:
    pop r13
a_1250c2:
    pop r14
a_1250c4:
    pop r15
a_1250c6:
    jmp a_122f14
