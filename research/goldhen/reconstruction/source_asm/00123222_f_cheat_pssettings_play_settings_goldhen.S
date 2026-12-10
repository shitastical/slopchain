/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_123222, "ax"
    .globl f_cheat_pssettings_play_settings_goldhen
f_cheat_pssettings_play_settings_goldhen:
a_123222:
    endbr64
a_123226:
    push r13
a_123228:
    push r12
a_12322a:
    push rbp
a_12322b:
    mov r12, rdi
a_12322e:
    sub rsp, 0x10
a_123232:
    cmp byte ptr [rip + d_18aa50], 0
a_123239:
    mov rbp, rsi
a_12323c:
    .byte 0x0f, 0x84
    .long a_1232e7 - . - 4
a_123242:
    cmp byte ptr [rip + d_18aa58], 0
a_123249:
    .byte 0x0f, 0x84
    .long a_1232e7 - . - 4
a_12324f:
    mov rdi, rsi
a_123252:
    call a_123136
a_123257:
    test al, al
a_123259:
    .byte 0x0f, 0x84
    .long a_1232e7 - . - 4
a_12325f:
    lea rdi, [rip + d_188165]
a_123266:
    xor eax, eax
a_123268:
    call a_11e5a2
a_12326d:
    lea rdi, [rip + d_18820b]
a_123274:
    mov qword ptr [rsp + 8], rax
a_123279:
    xor eax, eax
a_12327b:
    call a_11e5a2
a_123280:
    mov rdi, qword ptr [rip + d_18a9c0]
a_123287:
    lea rdx, [rip + d_188226]
a_12328e:
    lea rsi, [rip + d_1854b3]
a_123295:
    mov r13, rax
a_123298:
    call a_11e562
a_12329d:
    mov rdi, qword ptr [rip + d_18a9c0]
a_1232a4:
    mov ecx, 5
a_1232a9:
    mov rsi, rax
a_1232ac:
    lea rdx, [rip + d_187039]
a_1232b3:
    call a_11e7be
a_1232b8:
    test rax, rax
a_1232bb:
    .byte 0x74
    .byte (a_1232e7 - . - 1) & 0xff
a_1232bd:
    test r12, r12
a_1232c0:
    mov r8, qword ptr [rsp + 8]
a_1232c5:
    .byte 0x74
    .byte (a_1232db - . - 1) & 0xff
a_1232c7:
    mov r9, r8
a_1232ca:
    xor ecx, ecx
a_1232cc:
    mov r8, rbp
a_1232cf:
    xor edx, edx
a_1232d1:
    mov rsi, r13
a_1232d4:
    mov rdi, r12
a_1232d7:
    call rax
a_1232d9:
    .byte 0xeb
    .byte (a_1232e7 - . - 1) & 0xff
a_1232db:
    mov rcx, rbp
a_1232de:
    xor edx, edx
a_1232e0:
    xor esi, esi
a_1232e2:
    mov rdi, r13
a_1232e5:
    call rax
a_1232e7:
    mov rax, qword ptr [rip + d_18ab68]
a_1232ee:
    mov rsi, rbp
a_1232f1:
    mov rdi, r12
a_1232f4:
    mov rax, qword ptr [rax + 8]
a_1232f8:
    add rsp, 0x10
a_1232fc:
    pop rbp
a_1232fd:
    pop r12
a_1232ff:
    pop r13
a_123301:
    jmp rax
