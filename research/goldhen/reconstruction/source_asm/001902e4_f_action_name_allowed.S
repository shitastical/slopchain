/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1902e4, "ax"
    .globl f_action_name_allowed
f_action_name_allowed:
a_1902e4:
    endbr64
a_1902e8:
    push r12
a_1902ea:
    push rbp
a_1902eb:
    push rbx
a_1902ec:
    mov rbx, rdi
a_1902ef:
    sub rsp, 0x400
a_1902f6:
    mov r9, qword ptr [rdi + 0x538]
a_1902fd:
    lea rax, [rip + 0x3ba8]
a_190304:
    test r9, r9
a_190307:
    mov r10, qword ptr [rax]
a_19030a:
    .byte 0x0f, 0x84
    .long a_1903ec - . - 4
a_190310:
    cmp byte ptr [r9], 0x2f
a_190314:
    .byte 0x0f, 0x84
    .long a_1903b4 - . - 4
a_19031a:
    cmp byte ptr [rdi + 0x541], 0
a_190321:
    lea rax, [rip + d_19305a]
a_190328:
    lea r8, [rip + d_19320d]
a_19032f:
    mov rbp, rsp
a_190332:
    lea rcx, [rdi + 0x540]
a_190339:
    lea rdx, [rip + d_1931f3]
a_190340:
    mov esi, 0x400
a_190345:
    cmovne r8, rax
a_190349:
    mov rdi, rbp
a_19034c:
    xor eax, eax
a_19034e:
    call r10
a_190351:
    test eax, eax
a_190353:
    .byte 0x78
    .byte (a_19035e - . - 1) & 0xff
a_190355:
    inc eax
a_190357:
    cmp eax, 0x400
a_19035c:
    .byte 0x77
    .byte (a_1903d4 - . - 1) & 0xff
a_19035e:
    mov rsi, rbp
a_190361:
    lea rdi, [rbx + 0x940]
a_190368:
    call a_18c89c
a_19036d:
    lea rbp, [rip + d_1933e4]
a_190374:
    test eax, eax
a_190376:
    lea rax, [rip + 0x3bbf]
a_19037d:
    mov r12, qword ptr [rax]
a_190380:
    .byte 0x78
    .byte (a_190389 - . - 1) & 0xff
a_190382:
    lea rbp, [rip + d_193524]
a_190389:
    lea rax, [rip + 0x3ccc]
a_190390:
    mov rdi, rbp
a_190393:
    call qword ptr [rax]
a_190395:
    mov edi, dword ptr [rbx + 8]
a_190398:
    mov rsi, rbp
a_19039b:
    mov rdx, rax
a_19039e:
    mov ecx, 0x20000
a_1903a3:
    call r12
a_1903a6:
    add rsp, 0x400
a_1903ad:
    pop rbx
a_1903ae:
    pop rbp
a_1903af:
    pop r12
a_1903b1:
    ret
    .byte 0x66, 0x90
a_1903b4:
    mov rbp, rsp
a_1903b7:
    mov rcx, r9
a_1903ba:
    lea rdx, [rip + d_193273]
a_1903c1:
    mov esi, 0x400
a_1903c6:
    mov rdi, rbp
a_1903c9:
    xor eax, eax
a_1903cb:
    call r10
a_1903ce:
    .byte 0xe9
    .long a_190351 - . - 4
    .byte 0x90
a_1903d4:
    lea rax, [rip + 0x3b61]
a_1903db:
    lea rbp, [rip + d_1934a4]
a_1903e2:
    mov r12, qword ptr [rax]
a_1903e5:
    .byte 0xeb
    .byte (a_190389 - . - 1) & 0xff
    .byte 0x0f, 0x1f, 0x44, 0x00, 0x00
a_1903ec:
    lea rcx, [rdi + 0x540]
a_1903f3:
    mov rbp, rsp
a_1903f6:
    .byte 0xeb
    .byte (a_1903ba - . - 1) & 0xff
