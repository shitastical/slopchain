/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_121122, "ax"
    .globl f_sub_121122
f_sub_121122:
    .globl a_121122
a_121122:
    endbr64
a_121126:
    push r14
a_121128:
    push r13
a_12112a:
    push r12
a_12112c:
    push rbp
a_12112d:
    push rbx
a_12112e:
    xor eax, eax
a_121130:
    sub rsp, 0x200
a_121137:
    mov rbx, rdi
a_12113a:
    mov ecx, 0x7e
a_12113f:
    lea rdi, [rsp + 8]
a_121144:
    .byte 0xf3, 0xab
a_121146:
    mov qword ptr [rsp], 0
a_12114e:
    mov rdi, rbx
a_121151:
    call qword ptr [rip + d_18a628]
a_121157:
    mov r13d, eax
a_12115a:
    xor eax, eax
a_12115c:
    cmp r13d, eax
a_12115f:
    mov ebp, eax
a_121161:
    .byte 0x7e
    .byte (a_121197 - . - 1) & 0xff
a_121163:
    cmp byte ptr [rbx + rax], 0x2e
a_121167:
    .byte 0x75
    .byte (a_12117e - . - 1) & 0xff
a_121169:
    cmp byte ptr [rbx + rax + 1], 0x7a
a_12116e:
    .byte 0x75
    .byte (a_12117e - . - 1) & 0xff
a_121170:
    cmp byte ptr [rbx + rax + 2], 0x69
a_121175:
    .byte 0x75
    .byte (a_12117e - . - 1) & 0xff
a_121177:
    cmp byte ptr [rbx + rax + 3], 0x70
a_12117c:
    .byte 0x74
    .byte (a_121183 - . - 1) & 0xff
a_12117e:
    inc rax
a_121181:
    .byte 0xeb
    .byte (a_12115c - . - 1) & 0xff
a_121183:
    movsxd rax, ebp
a_121186:
    cmp byte ptr [rbx + rax], 0x22
a_12118a:
    mov r12d, eax
a_12118d:
    .byte 0x74
    .byte (a_12119f - . - 1) & 0xff
a_12118f:
    dec rax
a_121192:
    cmp eax, -1
a_121195:
    .byte 0x75
    .byte (a_121186 - . - 1) & 0xff
a_121197:
    xor r13d, r13d
a_12119a:
    .byte 0xe9
    .long a_12124b - . - 4
a_12119f:
    mov r14, rsp
a_1211a2:
    inc r12d
a_1211a5:
    mov edx, 0x200
a_1211aa:
    xor esi, esi
a_1211ac:
    mov rdi, r14
a_1211af:
    call qword ptr [rip + d_18a650]
a_1211b5:
    mov edx, ebp
a_1211b7:
    movsxd rsi, r12d
a_1211ba:
    sub edx, r12d
a_1211bd:
    add rsi, rbx
a_1211c0:
    add edx, 4
a_1211c3:
    mov rdi, r14
a_1211c6:
    movsxd rdx, edx
a_1211c9:
    call qword ptr [rip + d_18a658]
a_1211cf:
    lea eax, [rbp + 4]
a_1211d2:
    cdqe
a_1211d4:
    cmp r13d, eax
a_1211d7:
    mov ebp, eax
a_1211d9:
    .byte 0x7e
    .byte (a_121197 - . - 1) & 0xff
a_1211db:
    cmp byte ptr [rbx + rax], 0x2e
a_1211df:
    .byte 0x75
    .byte (a_1211fb - . - 1) & 0xff
a_1211e1:
    cmp byte ptr [rbx + rax + 1], 0x7a
a_1211e6:
    .byte 0x75
    .byte (a_1211fb - . - 1) & 0xff
a_1211e8:
    cmp byte ptr [rbx + rax + 2], 0x69
a_1211ed:
    .byte 0x75
    .byte (a_1211fb - . - 1) & 0xff
a_1211ef:
    cmp byte ptr [rbx + rax + 3], 0x70
a_1211f4:
    .byte 0x75
    .byte (a_1211fb - . - 1) & 0xff
a_1211f6:
    movsxd rax, ebp
a_1211f9:
    .byte 0xeb
    .byte (a_121200 - . - 1) & 0xff
a_1211fb:
    inc rax
a_1211fe:
    .byte 0xeb
    .byte (a_1211d4 - . - 1) & 0xff
a_121200:
    test eax, eax
a_121202:
    mov r12d, eax
a_121205:
    .byte 0x78
    .byte (a_121197 - . - 1) & 0xff
a_121207:
    dec rax
a_12120a:
    cmp byte ptr [rbx + rax + 1], 0x22
a_12120f:
    .byte 0x75
    .byte (a_121200 - . - 1) & 0xff
a_121211:
    inc r12d
a_121214:
    sub ebp, r12d
a_121217:
    lea edi, [rbp + 5]
a_12121a:
    movsxd rdi, edi
a_12121d:
    call qword ptr [rip + d_18a698]
a_121223:
    mov edx, 8
a_121228:
    xor esi, esi
a_12122a:
    mov r13, rax
a_12122d:
    mov rdi, rax
a_121230:
    call qword ptr [rip + d_18a650]
a_121236:
    lea edx, [rbp + 4]
a_121239:
    movsxd rsi, r12d
a_12123c:
    movsxd rdx, edx
a_12123f:
    add rsi, rbx
a_121242:
    mov rdi, r13
a_121245:
    call qword ptr [rip + d_18a658]
a_12124b:
    add rsp, 0x200
a_121252:
    mov rax, r13
a_121255:
    pop rbx
a_121256:
    pop rbp
a_121257:
    pop r12
a_121259:
    pop r13
a_12125b:
    pop r14
a_12125d:
    ret
