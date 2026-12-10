/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_18ff74, "ax"
    .globl f_open_connection_closing_action
f_open_connection_closing_action:
    .globl a_18ff74
a_18ff74:
    push r15
a_18ff76:
    push r14
a_18ff78:
    push r13
a_18ff7a:
    push r12
a_18ff7c:
    push rbp
a_18ff7d:
    push rbx
a_18ff7e:
    sub rsp, 0x4d8
a_18ff85:
    mov rbp, rsi
a_18ff88:
    mov rbx, rdi
a_18ff8b:
    lea rsi, [rsp + 0x50]
a_18ff90:
    mov rdi, rbp
a_18ff93:
    call a_18c8c0
a_18ff98:
    test eax, eax
a_18ff9a:
    .byte 0x0f, 0x88
    .long a_19007e - . - 4
a_18ffa0:
    movzx eax, word ptr [rsp + 0x58]
a_18ffa5:
    and ax, 0xf000
a_18ffa9:
    cmp ax, 0x4000
a_18ffad:
    .byte 0x0f, 0x84
    .long a_190094 - . - 4
a_18ffb3:
    lea rax, [rip + 0x3f82]
a_18ffba:
    lea r12, [rip + d_1936ec]
a_18ffc1:
    mov rdi, r12
a_18ffc4:
    mov r13, qword ptr [rax]
a_18ffc7:
    mov qword ptr [rsp], rax
a_18ffcb:
    lea rax, [rip + 0x408a]
a_18ffd2:
    mov qword ptr [rsp + 8], rax
a_18ffd7:
    call qword ptr [rax]
a_18ffd9:
    mov edi, dword ptr [rbx + 8]
a_18ffdc:
    mov ecx, 0x20000
a_18ffe1:
    mov rdx, rax
a_18ffe4:
    mov rsi, r12
a_18ffe7:
    call r13
a_18ffea:
    mov rdi, rbx
a_18ffed:
    call a_18eca4
a_18fff2:
    test eax, eax
a_18fff4:
    .byte 0x0f, 0x88
    .long a_19018d - . - 4
a_18fffa:
    lea rax, [rip + 0x3fdb]
a_190001:
    lea r12, [rsp + 0x18]
a_190006:
    mov rdi, r12
a_190009:
    call qword ptr [rax]
a_19000b:
    lea rax, [rip + 0x3fea]
a_190012:
    lea rsi, [rsp + 0x20]
a_190017:
    mov rdi, r12
a_19001a:
    call qword ptr [rax]
a_19001c:
    mov ecx, dword ptr [rsp + 0x34]
a_190020:
    mov rdx, rbp
a_190023:
    mov rsi, rbp
a_190026:
    mov rdi, rbx
a_190029:
    call a_18eea4
a_19002e:
    mov rax, qword ptr [rsp]
a_190032:
    lea rbp, [rip + d_1936a4]
a_190039:
    mov rdi, rbp
a_19003c:
    mov r12, qword ptr [rax]
a_19003f:
    mov rax, qword ptr [rsp + 8]
a_190044:
    call qword ptr [rax]
a_190046:
    mov edi, dword ptr [rbx + 8]
a_190049:
    mov ecx, 0x20000
a_19004e:
    mov rdx, rax
a_190051:
    mov rsi, rbp
a_190054:
    call r12
a_190057:
    mov eax, dword ptr [rbx + 0x34]
a_19005a:
    test eax, eax
a_19005c:
    .byte 0x74
    .byte (a_19007e - . - 1) & 0xff
a_19005e:
    lea rbp, [rip + 0x3f5f]
a_190065:
    mov edi, dword ptr [rbx + 0xc]
a_190068:
    call qword ptr [rbp]
a_19006b:
    cmp dword ptr [rbx + 0x34], 2
a_19006f:
    .byte 0x75
    .byte (a_190077 - . - 1) & 0xff
a_190071:
    mov edi, dword ptr [rbx + 0x10]
a_190074:
    call qword ptr [rbp]
a_190077:
    mov dword ptr [rbx + 0x34], 0
a_19007e:
    add rsp, 0x4d8
a_190085:
    pop rbx
a_190086:
    pop rbp
a_190087:
    pop r12
a_190089:
    pop r13
a_19008b:
    pop r14
a_19008d:
    pop r15
a_19008f:
    ret
    .byte 0x0f, 0x1f, 0x40, 0x00
a_190094:
    lea rax, [rip + 0x3f49]
a_19009b:
    mov rdi, rbp
a_19009e:
    call qword ptr [rax]
a_1900a0:
    mov r12, rax
a_1900a3:
    lea rax, [rip + 0x3e92]
a_1900aa:
    test r12, r12
a_1900ad:
    .byte 0x0f, 0x84
    .long a_1901bc - . - 4
a_1900b3:
    mov r14, qword ptr [rax]
a_1900b6:
    mov qword ptr [rsp], rax
a_1900ba:
    lea rax, [rip + 0x3f9b]
a_1900c1:
    lea r13, [rip + d_1936ec]
a_1900c8:
    mov rdi, r13
a_1900cb:
    mov qword ptr [rsp + 8], rax
a_1900d0:
    call qword ptr [rax]
a_1900d2:
    mov edi, dword ptr [rbx + 8]
a_1900d5:
    mov ecx, 0x20000
a_1900da:
    mov rdx, rax
a_1900dd:
    mov rsi, r13
a_1900e0:
    call r14
a_1900e3:
    mov rdi, rbx
a_1900e6:
    call a_18eca4
a_1900eb:
    test eax, eax
a_1900ed:
    .byte 0x0f, 0x88
    .long a_190181 - . - 4
a_1900f3:
    lea rax, [rip + 0x3ee2]
a_1900fa:
    lea r13, [rsp + 0x18]
a_1900ff:
    mov rdi, r13
a_190102:
    lea r14, [rip + d_193270]
a_190109:
    call qword ptr [rax]
a_19010b:
    lea rax, [rip + 0x3eea]
a_190112:
    lea rsi, [rsp + 0x20]
a_190117:
    mov rdi, r13
a_19011a:
    call qword ptr [rax]
a_19011c:
    .byte 0xeb
    .byte (a_19015f - . - 1) & 0xff
    .byte 0x66, 0x0f, 0x1f, 0x44, 0x00, 0x00
a_190124:
    lea r9, [rip + 0x3d81]
a_19012b:
    lea r13, [rax + 8]
a_19012f:
    lea r15, [rsp + 0xd0]
a_190137:
    mov rcx, rbp
a_19013a:
    mov rdx, r14
a_19013d:
    mov esi, 0x400
a_190142:
    mov rdi, r15
a_190145:
    mov r8, r13
a_190148:
    xor eax, eax
a_19014a:
    call qword ptr [r9]
a_19014d:
    mov ecx, dword ptr [rsp + 0x34]
a_190151:
    mov rdx, r13
a_190154:
    mov rsi, r15
a_190157:
    mov rdi, rbx
a_19015a:
    call a_18eea4
a_19015f:
    lea rax, [rip + 0x3d86]
a_190166:
    mov rdi, r12
a_190169:
    call qword ptr [rax]
a_19016b:
    test rax, rax
a_19016e:
    .byte 0x75
    .byte (a_190124 - . - 1) & 0xff
a_190170:
    lea rax, [rip + 0x3f0d]
a_190177:
    mov rdi, r12
a_19017a:
    call qword ptr [rax]
a_19017c:
    .byte 0xe9
    .long a_19002e - . - 4
a_190181:
    lea rax, [rip + 0x3efc]
a_190188:
    mov rdi, r12
a_19018b:
    call qword ptr [rax]
a_19018d:
    mov rax, qword ptr [rsp]
a_190191:
    lea rbp, [rip + d_19367c]
a_190198:
    mov rdi, rbp
a_19019b:
    mov r12, qword ptr [rax]
a_19019e:
    mov rax, qword ptr [rsp + 8]
a_1901a3:
    call qword ptr [rax]
a_1901a5:
    mov edi, dword ptr [rbx + 8]
a_1901a8:
    mov ecx, 0x20000
a_1901ad:
    mov rdx, rax
a_1901b0:
    mov rsi, rbp
a_1901b3:
    call r12
a_1901b6:
    .byte 0xe9
    .long a_19007e - . - 4
    .byte 0x90
a_1901bc:
    lea rbp, [rip + d_1933e4]
a_1901c3:
    mov r12, qword ptr [rax]
a_1901c6:
    mov rdi, rbp
a_1901c9:
    lea rax, [rip + 0x3e8c]
a_1901d0:
    .byte 0xeb
    .byte (a_1901a3 - . - 1) & 0xff
