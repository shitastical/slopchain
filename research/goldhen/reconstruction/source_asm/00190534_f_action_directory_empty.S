/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_190534, "ax"
    .globl f_action_directory_empty
f_action_directory_empty:
a_190534:
    endbr64
a_190538:
    push r12
a_19053a:
    push rbp
a_19053b:
    push rbx
a_19053c:
    mov rbx, rdi
a_19053f:
    sub rsp, 0x400
a_190546:
    mov r9, qword ptr [rdi + 0x538]
a_19054d:
    lea rax, [rip + 0x3958]
a_190554:
    test r9, r9
a_190557:
    mov r10, qword ptr [rax]
a_19055a:
    .byte 0x0f, 0x84
    .long a_190634 - . - 4
a_190560:
    cmp byte ptr [r9], 0x2f
a_190564:
    .byte 0x0f, 0x84
    .long a_1905fc - . - 4
a_19056a:
    cmp byte ptr [rdi + 0x541], 0
a_190571:
    lea rax, [rip + d_19305a]
a_190578:
    lea r8, [rip + d_19320d]
a_19057f:
    mov rbp, rsp
a_190582:
    lea rcx, [rdi + 0x540]
a_190589:
    lea rdx, [rip + d_1931f3]
a_190590:
    mov esi, 0x400
a_190595:
    cmovne r8, rax
a_190599:
    mov rdi, rbp
a_19059c:
    xor eax, eax
a_19059e:
    call r10
a_1905a1:
    test eax, eax
a_1905a3:
    .byte 0x78
    .byte (a_1905ae - . - 1) & 0xff
a_1905a5:
    inc eax
a_1905a7:
    cmp eax, 0x400
a_1905ac:
    .byte 0x77
    .byte (a_19061c - . - 1) & 0xff
a_1905ae:
    mov rdi, rbp
a_1905b1:
    call a_18c8b4
a_1905b6:
    test eax, eax
a_1905b8:
    .byte 0x0f, 0x88
    .long a_190644 - . - 4
a_1905be:
    lea rax, [rip + 0x3977]
a_1905c5:
    lea rbp, [rip + d_193524]
a_1905cc:
    mov r12, qword ptr [rax]
a_1905cf:
    lea rax, [rip + 0x3a86]
a_1905d6:
    mov rdi, rbp
a_1905d9:
    call qword ptr [rax]
a_1905db:
    mov edi, dword ptr [rbx + 8]
a_1905de:
    mov rsi, rbp
a_1905e1:
    mov rdx, rax
a_1905e4:
    mov ecx, 0x20000
a_1905e9:
    call r12
a_1905ec:
    add rsp, 0x400
a_1905f3:
    pop rbx
a_1905f4:
    pop rbp
a_1905f5:
    pop r12
a_1905f7:
    ret
    .byte 0x0f, 0x1f, 0x40, 0x00
a_1905fc:
    mov rbp, rsp
a_1905ff:
    mov rcx, r9
a_190602:
    lea rdx, [rip + d_193273]
a_190609:
    mov esi, 0x400
a_19060e:
    mov rdi, rbp
a_190611:
    xor eax, eax
a_190613:
    call r10
a_190616:
    .byte 0xeb
    .byte (a_1905a1 - . - 1) & 0xff
    .byte 0x0f, 0x1f, 0x40, 0x00
a_19061c:
    lea rax, [rip + 0x3919]
a_190623:
    mov r12, qword ptr [rax]
a_190626:
    lea rbp, [rip + d_1933e4]
a_19062d:
    .byte 0xeb
    .byte (a_1905cf - . - 1) & 0xff
    .byte 0x0f, 0x1f, 0x44, 0x00, 0x00
a_190634:
    lea rcx, [rdi + 0x540]
a_19063b:
    mov rbp, rsp
a_19063e:
    .byte 0xeb
    .byte (a_190602 - . - 1) & 0xff
    .byte 0x0f, 0x1f, 0x40, 0x00
a_190644:
    lea rdx, [rip + 0x3921]
a_19064b:
    xor eax, eax
a_19064d:
    lea rbp, [rip + d_193276]
a_190654:
    call qword ptr [rdx]
a_190656:
    cmp dword ptr [rax], 0x42
a_190659:
    lea rax, [rip + 0x38dc]
a_190660:
    mov r12, qword ptr [rax]
a_190663:
    .byte 0x75
    .byte (a_190626 - . - 1) & 0xff
a_190665:
    .byte 0xe9
    .long a_1905cf - . - 4
