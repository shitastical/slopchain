/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_18f6f4, "ax"
    .globl f_action_syntax
f_action_syntax:
    .globl a_18f6f4
a_18f6f4:
    push r15
a_18f6f6:
    push r14
a_18f6f8:
    push r13
a_18f6fa:
    push r12
a_18f6fc:
    push rbp
a_18f6fd:
    push rbx
a_18f6fe:
    sub rsp, 0x408
a_18f705:
    test rsi, rsi
a_18f708:
    mov r12, rdi
a_18f70b:
    .byte 0x0f, 0x84
    .long a_18f7f4 - . - 4
a_18f711:
    lea rax, [rip + 0x4954]
a_18f718:
    mov rbp, rsi
a_18f71b:
    mov rdi, rbp
a_18f71e:
    mov esi, 0x20
a_18f723:
    call qword ptr [rax]
a_18f725:
    test rax, rax
a_18f728:
    mov rbx, rax
a_18f72b:
    .byte 0x0f, 0x84
    .long a_18f7f4 - . - 4
a_18f731:
    lea r14, [rip + 0x4924]
a_18f738:
    mov byte ptr [rax], 0
a_18f73b:
    mov rdi, rbp
a_18f73e:
    call qword ptr [r14]
a_18f741:
    cmp rax, 4
a_18f745:
    .byte 0x0f, 0x87
    .long a_18f83c - . - 4
a_18f74b:
    lea rax, [rip + 0x4852]
a_18f752:
    mov r15, rsp
a_18f755:
    mov dword ptr [rsp], 0x30
a_18f75c:
    mov word ptr [rsp + 4], 0
a_18f763:
    mov edx, 4
a_18f768:
    mov rsi, rbp
a_18f76b:
    mov rdi, r15
a_18f76e:
    call qword ptr [rax]
a_18f770:
    lea rax, [rip + 0x4785]
a_18f777:
    xor esi, esi
a_18f779:
    mov edx, 8
a_18f77e:
    mov rdi, r15
a_18f781:
    call qword ptr [rax]
a_18f783:
    movsxd r13, eax
a_18f786:
    cmp r13, 0xfff
a_18f78d:
    .byte 0x0f, 0x87
    .long a_18f83c - . - 4
a_18f793:
    cmp r13, -1
a_18f797:
    .byte 0x0f, 0x84
    .long a_18f83c - . - 4
a_18f79d:
    lea rdx, [rbx + 1]
a_18f7a1:
    mov rsi, r12
a_18f7a4:
    mov rdi, r15
a_18f7a7:
    call a_18e614
a_18f7ac:
    test eax, eax
a_18f7ae:
    .byte 0x0f, 0x84
    .long a_18f85c - . - 4
a_18f7b4:
    lea rax, [rip + 0x4781]
a_18f7bb:
    lea rbp, [rip + d_1933e4]
a_18f7c2:
    mov rbx, qword ptr [rax]
a_18f7c5:
    mov rdi, rbp
a_18f7c8:
    call qword ptr [r14]
a_18f7cb:
    mov edi, dword ptr [r12 + 8]
a_18f7d0:
    mov rsi, rbp
a_18f7d3:
    mov rdx, rax
a_18f7d6:
    mov ecx, 0x20000
a_18f7db:
    call rbx
a_18f7dd:
    add rsp, 0x408
a_18f7e4:
    pop rbx
a_18f7e5:
    pop rbp
a_18f7e6:
    pop r12
a_18f7e8:
    pop r13
a_18f7ea:
    pop r14
a_18f7ec:
    pop r15
a_18f7ee:
    ret
    .byte 0x0f, 0x1f, 0x44, 0x00, 0x00
a_18f7f4:
    lea rax, [rip + 0x4741]
a_18f7fb:
    lea rbp, [rip + d_193334]
a_18f802:
    mov rdi, rbp
a_18f805:
    mov rbx, qword ptr [rax]
a_18f808:
    lea rax, [rip + 0x484d]
a_18f80f:
    call qword ptr [rax]
a_18f811:
    mov edi, dword ptr [r12 + 8]
a_18f816:
    add rsp, 0x408
a_18f81d:
    mov rdx, rax
a_18f820:
    mov rsi, rbp
a_18f823:
    mov rax, rbx
a_18f826:
    pop rbx
a_18f827:
    mov ecx, 0x20000
a_18f82c:
    pop rbp
a_18f82d:
    pop r12
a_18f82f:
    pop r13
a_18f831:
    pop r14
a_18f833:
    pop r15
a_18f835:
    jmp rax
    .byte 0x0f, 0x1f, 0x44, 0x00, 0x00
a_18f83c:
    lea rax, [rip + 0x46f9]
a_18f843:
    lea rbp, [rip + d_193334]
a_18f84a:
    mov rdi, rbp
a_18f84d:
    mov rbx, qword ptr [rax]
a_18f850:
    call qword ptr [r14]
a_18f853:
    .byte 0xeb
    .byte (a_18f811 - . - 1) & 0xff
    .byte 0x0f, 0x1f, 0x80, 0x00, 0x00, 0x00, 0x00
a_18f85c:
    xor eax, eax
a_18f85e:
    mov rdx, r13
a_18f861:
    mov rsi, r15
a_18f864:
    mov edi, 0xf
a_18f869:
    call a_192e0b
a_18f86e:
    lea rbp, [rip + d_1934e4]
a_18f875:
    test rax, rax
a_18f878:
    lea rax, [rip + 0x46bd]
a_18f87f:
    mov rbx, qword ptr [rax]
a_18f882:
    .byte 0x0f, 0x85
    .long a_18f7c5 - . - 4
a_18f888:
    lea rbp, [rip + d_193524]
a_18f88f:
    .byte 0xe9
    .long a_18f7c5 - . - 4
