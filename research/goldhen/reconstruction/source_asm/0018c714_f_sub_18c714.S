/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_18c714, "ax"
    .globl f_sub_18c714
f_sub_18c714:
    .globl a_18c714
a_18c714:
    endbr64
a_18c718:
    push r15
a_18c71a:
    push r14
a_18c71c:
    push r13
a_18c71e:
    push r12
a_18c720:
    push rbp
a_18c721:
    push rbx
a_18c722:
    sub rsp, 0x18
a_18c726:
    mov r13, rsi
a_18c729:
    mov ebx, edx
a_18c72b:
    xor esi, esi
a_18c72d:
    xor edx, edx
a_18c72f:
    xor r12d, r12d
a_18c732:
    call a_18c83c
a_18c737:
    cmp eax, -1
a_18c73a:
    .byte 0x75
    .byte (a_18c754 - . - 1) & 0xff
a_18c73c:
    add rsp, 0x18
a_18c740:
    mov rax, r12
a_18c743:
    pop rbx
a_18c744:
    pop rbp
a_18c745:
    pop r12
a_18c747:
    pop r13
a_18c749:
    pop r14
a_18c74b:
    pop r15
a_18c74d:
    ret
    .byte 0x66, 0x0f, 0x1f, 0x44, 0x00, 0x00
a_18c754:
    xor r9d, r9d
a_18c757:
    xor edi, edi
a_18c759:
    mov r8d, eax
a_18c75c:
    mov ecx, 2
a_18c761:
    mov edx, 3
a_18c766:
    mov esi, 0x4000
a_18c76b:
    mov ebp, eax
a_18c76d:
    call a_192df3
a_18c772:
    cmp rax, -1
a_18c776:
    mov r14, rax
a_18c779:
    .byte 0x0f, 0x84
    .long a_18c7ff - . - 4
a_18c77f:
    movzx r12d, word ptr [rax + 0x18]
a_18c784:
    lea rdx, [rsp + 0xc]
a_18c789:
    mov dword ptr [rsp + 0xc], 0
a_18c791:
    inc r12d
a_18c794:
    shl r12d, 5
a_18c798:
    movsxd r12, r12d
a_18c79b:
    add r12, rax
a_18c79e:
    mov word ptr [r12 + 0x3a], 0
a_18c7a6:
    movzx esi, word ptr [r12 + 0x38]
a_18c7ac:
    mov dword ptr [r12 + 0x3c], 0
a_18c7b5:
    mov qword ptr [r12 + 0x28], 0
a_18c7be:
    lea rdi, [r12 + 0x40]
a_18c7c3:
    call a_18c374
a_18c7c8:
    test ebx, ebx
a_18c7ca:
    mov r15, rax
a_18c7cd:
    .byte 0x75
    .byte (a_18c80c - . - 1) & 0xff
a_18c7cf:
    mov ecx, dword ptr [rsp + 0xc]
a_18c7d3:
    mov r8, r12
a_18c7d6:
    mov rdx, rax
a_18c7d9:
    mov esi, ebp
a_18c7db:
    mov rdi, r13
a_18c7de:
    call a_18c474
a_18c7e3:
    mov r12, rax
a_18c7e6:
    lea rax, [rip + 0x78af]
a_18c7ed:
    mov rdi, r15
a_18c7f0:
    call qword ptr [rax]
a_18c7f2:
    mov esi, 0x4000
a_18c7f7:
    mov rdi, r14
a_18c7fa:
    call a_192dff
a_18c7ff:
    mov edi, ebp
a_18c801:
    call a_18c848
a_18c806:
    .byte 0xe9
    .long a_18c73c - . - 4
    .byte 0x90
a_18c80c:
    mov esi, dword ptr [rsp + 0xc]
a_18c810:
    mov rdx, r12
a_18c813:
    mov rdi, rax
a_18c816:
    call a_18c6b4
a_18c81b:
    mov r12, rax
a_18c81e:
    .byte 0xeb
    .byte (a_18c7e6 - . - 1) & 0xff
