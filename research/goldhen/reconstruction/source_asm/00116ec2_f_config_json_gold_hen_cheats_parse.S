/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_116ec2, "ax"
    .globl f_config_json_gold_hen_cheats_parse
f_config_json_gold_hen_cheats_parse:
    .globl a_116ec2
a_116ec2:
    endbr64
a_116ec6:
    push r15
a_116ec8:
    push r14
a_116eca:
    push r13
a_116ecc:
    push r12
a_116ece:
    push rbp
a_116ecf:
    push rbx
a_116ed0:
    sub rsp, 0x248
a_116ed7:
    mov ebx, edi
a_116ed9:
    lea rbp, [rsp + 0x28]
a_116ede:
    mov r15d, edi
a_116ee1:
    mov rdi, rbp
a_116ee4:
    lea r14, [rsp + 0x128]
a_116eec:
    call a_1147fa
a_116ef1:
    mov rsi, rbp
a_116ef4:
    lea rcx, [rsp + 0x1c]
a_116ef9:
    lea rdx, [rip + d_185146]
a_116f00:
    lea rdi, [rip + d_18514c]
a_116f07:
    mov dword ptr [rsp + 0x1c], 0
a_116f0f:
    mov dword ptr [rsp + 0x20], 0
a_116f17:
    mov dword ptr [rsp + 0x24], 0
a_116f1f:
    call a_11468c
a_116f24:
    mov rsi, rbp
a_116f27:
    lea rcx, [rsp + 0x20]
a_116f2c:
    lea rdx, [rip + d_18516c]
a_116f33:
    lea rdi, [rip + d_185171]
a_116f3a:
    mov r13, rax
a_116f3d:
    call a_11468c
a_116f42:
    lea rcx, [rsp + 0x24]
a_116f47:
    mov rsi, rbp
a_116f4a:
    lea rdi, [rip + d_185195]
a_116f51:
    lea rdx, [rip + d_185190]
a_116f58:
    mov r12, rax
a_116f5b:
    call a_11468c
a_116f60:
    lea rdi, [rsp + 0x128]
a_116f68:
    mov ecx, 0x46
a_116f6d:
    mov rbp, rax
a_116f70:
    xor eax, eax
a_116f72:
    test bl, bl
a_116f74:
    .byte 0xf3, 0xab
a_116f76:
    .byte 0x74
    .byte (a_116f80 - . - 1) & 0xff
a_116f78:
    mov rdi, r14
a_116f7b:
    call a_1153be
a_116f80:
    mov word ptr [rip + d_18a2a0], 0
a_116f89:
    lea rax, [rip + d_189da4]
a_116f90:
    xor esi, esi
a_116f92:
    mov qword ptr [rsp], rax
a_116f96:
    mov rdi, rax
a_116f99:
    mov edx, 0x80
a_116f9e:
    call qword ptr [rip + d_18a650]
a_116fa4:
    mov rax, qword ptr [rsp]
a_116fa8:
    lea rsi, [rip + d_18a2a4]
a_116faf:
    add rax, 0xa0
a_116fb5:
    cmp rsi, rax
a_116fb8:
    .byte 0x75
    .byte (a_116f90 - . - 1) & 0xff
a_116fba:
    mov byte ptr [rsp], 0
a_116fbe:
    movzx eax, byte ptr [rsp]
a_116fc2:
    cmp eax, dword ptr [rsp + 0x1c]
a_116fc6:
    .byte 0x7d
    .byte (a_117022 - . - 1) & 0xff
a_116fc8:
    cmp byte ptr [rip + d_18a2a1], 7
a_116fcf:
    .byte 0x76
    .byte (a_116fe2 - . - 1) & 0xff
a_116fd1:
    xor r15d, r15d
a_116fd4:
    test r13, r13
a_116fd7:
    .byte 0x0f, 0x85
    .long a_1170d7 - . - 4
a_116fdd:
    .byte 0xe9
    .long a_1170fd - . - 4
a_116fe2:
    movzx eax, byte ptr [rsp]
a_116fe6:
    lea rdx, [r13 + rax*8]
a_116feb:
    mov rdi, qword ptr [rdx]
a_116fee:
    mov qword ptr [rsp + 8], rdx
a_116ff3:
    call a_1159f2
a_116ff8:
    test al, al
a_116ffa:
    .byte 0x74
    .byte (a_11701d - . - 1) & 0xff
a_116ffc:
    test r15b, r15b
a_116fff:
    mov rdx, qword ptr [rsp + 8]
a_117004:
    .byte 0x74
    .byte (a_117011 - . - 1) & 0xff
a_117006:
    mov rsi, qword ptr [rdx]
a_117009:
    mov rdi, r14
a_11700c:
    call a_1158c2
a_117011:
    inc byte ptr [rip + d_18a2a0]
a_117017:
    inc byte ptr [rip + d_18a2a1]
a_11701d:
    inc byte ptr [rsp]
a_117020:
    .byte 0xeb
    .byte (a_116fbe - . - 1) & 0xff
a_117022:
    mov byte ptr [rsp], 0
a_117026:
    movzx eax, byte ptr [rsp]
a_11702a:
    cmp eax, dword ptr [rsp + 0x20]
a_11702e:
    .byte 0x7d
    .byte (a_117078 - . - 1) & 0xff
a_117030:
    cmp byte ptr [rip + d_18a2a1], 7
a_117037:
    .byte 0x77
    .byte (a_116fd1 - . - 1) & 0xff
a_117039:
    movzx eax, byte ptr [rsp]
a_11703d:
    lea rdx, [r12 + rax*8]
a_117041:
    mov rdi, qword ptr [rdx]
a_117044:
    mov qword ptr [rsp + 8], rdx
a_117049:
    call a_11604e
a_11704e:
    test al, al
a_117050:
    .byte 0x74
    .byte (a_117073 - . - 1) & 0xff
a_117052:
    test r15b, r15b
a_117055:
    mov rdx, qword ptr [rsp + 8]
a_11705a:
    .byte 0x74
    .byte (a_117067 - . - 1) & 0xff
a_11705c:
    mov rsi, qword ptr [rdx]
a_11705f:
    mov rdi, r14
a_117062:
    call a_1158c2
a_117067:
    inc byte ptr [rip + d_18a2a0]
a_11706d:
    inc byte ptr [rip + d_18a2a1]
a_117073:
    inc byte ptr [rsp]
a_117076:
    .byte 0xeb
    .byte (a_117026 - . - 1) & 0xff
a_117078:
    mov byte ptr [rsp], 0
a_11707c:
    movzx eax, byte ptr [rsp]
a_117080:
    cmp eax, dword ptr [rsp + 0x24]
a_117084:
    .byte 0x0f, 0x8d
    .long a_116fd1 - . - 4
a_11708a:
    cmp byte ptr [rip + d_18a2a1], 7
a_117091:
    .byte 0x0f, 0x87
    .long a_116fd1 - . - 4
a_117097:
    movzx eax, byte ptr [rsp]
a_11709b:
    lea rdx, [rbp + rax*8]
a_1170a0:
    mov rdi, qword ptr [rdx]
a_1170a3:
    mov qword ptr [rsp + 8], rdx
a_1170a8:
    call a_1165e4
a_1170ad:
    test al, al
a_1170af:
    .byte 0x74
    .byte (a_1170d2 - . - 1) & 0xff
a_1170b1:
    test r15b, r15b
a_1170b4:
    mov rdx, qword ptr [rsp + 8]
a_1170b9:
    .byte 0x74
    .byte (a_1170c6 - . - 1) & 0xff
a_1170bb:
    mov rsi, qword ptr [rdx]
a_1170be:
    mov rdi, r14
a_1170c1:
    call a_1158c2
a_1170c6:
    inc byte ptr [rip + d_18a2a0]
a_1170cc:
    inc byte ptr [rip + d_18a2a1]
a_1170d2:
    inc byte ptr [rsp]
a_1170d5:
    .byte 0xeb
    .byte (a_11707c - . - 1) & 0xff
a_1170d7:
    movzx edx, r15b
a_1170db:
    cmp edx, dword ptr [rsp + 0x1c]
a_1170df:
    mov rax, qword ptr [rip + d_18a690]
a_1170e6:
    .byte 0x7d
    .byte (a_1170f8 - . - 1) & 0xff
a_1170e8:
    movzx edx, r15b
a_1170ec:
    inc r15d
a_1170ef:
    mov rdi, qword ptr [r13 + rdx*8]
a_1170f4:
    call rax
a_1170f6:
    .byte 0xeb
    .byte (a_1170d7 - . - 1) & 0xff
a_1170f8:
    mov rdi, r13
a_1170fb:
    call rax
a_1170fd:
    xor r13d, r13d
a_117100:
    test r12, r12
a_117103:
    .byte 0x74
    .byte (a_11712a - . - 1) & 0xff
a_117105:
    movzx edx, r13b
a_117109:
    cmp edx, dword ptr [rsp + 0x20]
a_11710d:
    mov rax, qword ptr [rip + d_18a690]
a_117114:
    .byte 0x7d
    .byte (a_117125 - . - 1) & 0xff
a_117116:
    movzx edx, r13b
a_11711a:
    inc r13d
a_11711d:
    mov rdi, qword ptr [r12 + rdx*8]
a_117121:
    call rax
a_117123:
    .byte 0xeb
    .byte (a_117105 - . - 1) & 0xff
a_117125:
    mov rdi, r12
a_117128:
    call rax
a_11712a:
    xor r12d, r12d
a_11712d:
    test rbp, rbp
a_117130:
    .byte 0x74
    .byte (a_117158 - . - 1) & 0xff
a_117132:
    movzx edx, r12b
a_117136:
    cmp edx, dword ptr [rsp + 0x24]
a_11713a:
    mov rax, qword ptr [rip + d_18a690]
a_117141:
    .byte 0x7d
    .byte (a_117153 - . - 1) & 0xff
a_117143:
    movzx edx, r12b
a_117147:
    inc r12d
a_11714a:
    mov rdi, qword ptr [rbp + rdx*8]
a_11714f:
    call rax
a_117151:
    .byte 0xeb
    .byte (a_117132 - . - 1) & 0xff
a_117153:
    mov rdi, rbp
a_117156:
    call rax
a_117158:
    call a_114dca
a_11715d:
    cmp al, 8
a_11715f:
    mov edx, eax
a_117161:
    mov al, 0
a_117163:
    cmovae edx, eax
a_117166:
    mov byte ptr [rip + d_18a2a0], dl
a_11716c:
    call a_114fe6
a_117171:
    test bl, bl
a_117173:
    mov byte ptr [rip + d_18a2a2], al
a_117179:
    .byte 0x74
    .byte (a_117183 - . - 1) & 0xff
a_11717b:
    mov rdi, r14
a_11717e:
    call a_115920
a_117183:
    cmp byte ptr [rip + d_18a2a1], 0
a_11718a:
    setne al
a_11718d:
    add rsp, 0x248
a_117194:
    pop rbx
a_117195:
    pop rbp
a_117196:
    pop r12
a_117198:
    pop r13
a_11719a:
    pop r14
a_11719c:
    pop r15
a_11719e:
    ret
