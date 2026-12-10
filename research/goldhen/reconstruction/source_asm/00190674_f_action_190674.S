/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_190674, "ax"
    .globl f_action_190674
f_action_190674:
a_190674:
    endbr64
a_190678:
    push r13
a_19067a:
    push r12
a_19067c:
    push rbp
a_19067d:
    push rbx
a_19067e:
    sub rsp, 0x988
a_190685:
    mov r9, qword ptr [rdi + 0x538]
a_19068c:
    lea rbp, [rip + 0x3819]
a_190693:
    mov rbx, rdi
a_190696:
    test r9, r9
a_190699:
    mov r10, qword ptr [rbp]
a_19069d:
    .byte 0x0f, 0x84
    .long a_1907dc - . - 4
a_1906a3:
    cmp byte ptr [r9], 0x2f
a_1906a7:
    .byte 0x0f, 0x84
    .long a_190774 - . - 4
a_1906ad:
    cmp byte ptr [rdi + 0x541], 0
a_1906b4:
    lea rax, [rip + d_19305a]
a_1906bb:
    lea r8, [rip + d_19320d]
a_1906c2:
    lea r12, [rsp + 0x80]
a_1906ca:
    lea rcx, [rdi + 0x540]
a_1906d1:
    lea rdx, [rip + d_1931f3]
a_1906d8:
    mov esi, 0x400
a_1906dd:
    cmovne r8, rax
a_1906e1:
    mov rdi, r12
a_1906e4:
    xor eax, eax
a_1906e6:
    call r10
a_1906e9:
    test eax, eax
a_1906eb:
    .byte 0x78
    .byte (a_1906fa - . - 1) & 0xff
a_1906ed:
    inc eax
a_1906ef:
    cmp eax, 0x400
a_1906f4:
    .byte 0x0f, 0x87
    .long a_19079c - . - 4
a_1906fa:
    mov rsi, rsp
a_1906fd:
    mov rdi, r12
a_190700:
    call a_18c8c0
a_190705:
    test eax, eax
a_190707:
    .byte 0x0f, 0x88
    .long a_19079c - . - 4
a_19070d:
    mov r13, qword ptr [rsp + 0x48]
a_190712:
    mov eax, dword ptr [rip + d_193d58]
a_190718:
    test eax, eax
a_19071a:
    .byte 0x0f, 0x85
    .long a_1907f4 - . - 4
a_190720:
    lea r12, [rsp + 0x480]
a_190728:
    mov rcx, r13
a_19072b:
    lea rdx, [rip + d_193291]
a_190732:
    mov esi, 0x4ff
a_190737:
    mov rdi, r12
a_19073a:
    xor eax, eax
a_19073c:
    call qword ptr [rbp]
a_19073f:
    lea rax, [rip + 0x37f6]
a_190746:
    mov rdi, r12
a_190749:
    mov rbp, qword ptr [rax]
a_19074c:
    lea rax, [rip + 0x3909]
a_190753:
    call qword ptr [rax]
a_190755:
    mov edi, dword ptr [rbx + 8]
a_190758:
    mov rsi, r12
a_19075b:
    mov rdx, rax
a_19075e:
    mov ecx, 0x20000
a_190763:
    call rbp
a_190765:
    add rsp, 0x988
a_19076c:
    pop rbx
a_19076d:
    pop rbp
a_19076e:
    pop r12
a_190770:
    pop r13
a_190772:
    ret
    .byte 0x90
a_190774:
    lea r12, [rsp + 0x80]
a_19077c:
    mov rcx, r9
a_19077f:
    lea rdx, [rip + d_193273]
a_190786:
    mov esi, 0x400
a_19078b:
    mov rdi, r12
a_19078e:
    xor eax, eax
a_190790:
    call r10
a_190793:
    .byte 0xe9
    .long a_1906e9 - . - 4
    .byte 0x0f, 0x1f, 0x40, 0x00
a_19079c:
    lea rax, [rip + 0x3799]
a_1907a3:
    lea rbp, [rip + d_1933e4]
a_1907aa:
    mov r12, qword ptr [rax]
a_1907ad:
    lea rax, [rip + 0x38a8]
a_1907b4:
    mov rdi, rbp
a_1907b7:
    call qword ptr [rax]
a_1907b9:
    mov edi, dword ptr [rbx + 8]
a_1907bc:
    mov rsi, rbp
a_1907bf:
    mov rdx, rax
a_1907c2:
    mov ecx, 0x20000
a_1907c7:
    call r12
a_1907ca:
    add rsp, 0x988
a_1907d1:
    pop rbx
a_1907d2:
    pop rbp
a_1907d3:
    pop r12
a_1907d5:
    pop r13
a_1907d7:
    ret
    .byte 0x0f, 0x1f, 0x40, 0x00
a_1907dc:
    lea rcx, [rdi + 0x540]
a_1907e3:
    lea r12, [rsp + 0x80]
a_1907eb:
    .byte 0xeb
    .byte (a_19077f - . - 1) & 0xff
    .byte 0x0f, 0x1f, 0x80, 0x00, 0x00, 0x00, 0x00
a_1907f4:
    mov rdi, r12
a_1907f7:
    call a_18c194
a_1907fc:
    test eax, eax
a_1907fe:
    .byte 0x0f, 0x84
    .long a_190720 - . - 4
a_190804:
    mov rdi, r12
a_190807:
    call a_18c20c
a_19080c:
    test eax, eax
a_19080e:
    .byte 0x0f, 0x84
    .long a_190720 - . - 4
a_190814:
    xor esi, esi
a_190816:
    mov edx, 1
a_19081b:
    mov rdi, r12
a_19081e:
    call a_18c714
a_190823:
    test rax, rax
a_190826:
    mov r13, rax
a_190829:
    .byte 0x0f, 0x8f
    .long a_190720 - . - 4
a_19082f:
    lea rax, [rip + 0x3706]
a_190836:
    lea rbp, [rip + d_1934e4]
a_19083d:
    mov r12, qword ptr [rax]
a_190840:
    .byte 0xe9
    .long a_1907ad - . - 4
