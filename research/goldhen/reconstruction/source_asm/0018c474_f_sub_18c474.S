/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_18c474, "ax"
    .globl f_sub_18c474
f_sub_18c474:
    .globl a_18c474
a_18c474:
    endbr64
a_18c478:
    push r15
a_18c47a:
    push r14
a_18c47c:
    push r13
a_18c47e:
    push r12
a_18c480:
    push rbp
a_18c481:
    push rbx
a_18c482:
    sub rsp, 0x38
a_18c486:
    mov r15d, esi
a_18c489:
    mov rbp, rdx
a_18c48c:
    mov esi, 0x601
a_18c491:
    mov edx, 0x1ff
a_18c496:
    mov ebx, ecx
a_18c498:
    mov r13, r8
a_18c49b:
    call a_18c83c
a_18c4a0:
    mov qword ptr [rsp + 8], 0
a_18c4a9:
    cmp eax, -1
a_18c4ac:
    .byte 0x75
    .byte (a_18c4c4 - . - 1) & 0xff
a_18c4ae:
    mov rax, qword ptr [rsp + 8]
a_18c4b3:
    add rsp, 0x38
a_18c4b7:
    pop rbx
a_18c4b8:
    pop rbp
a_18c4b9:
    pop r12
a_18c4bb:
    pop r13
a_18c4bd:
    pop r14
a_18c4bf:
    pop r15
a_18c4c1:
    ret
    .byte 0x66, 0x90
a_18c4c4:
    movzx edx, word ptr [r13 + 0x38]
a_18c4c9:
    mov r14d, eax
a_18c4cc:
    mov rsi, r13
a_18c4cf:
    mov edi, r14d
a_18c4d2:
    lea rax, [rdx*8]
a_18c4da:
    sub rax, rdx
a_18c4dd:
    lea rax, [rax*8 + 0x40]
a_18c4e5:
    mov rdx, rax
a_18c4e8:
    mov qword ptr [rsp + 8], rax
a_18c4ed:
    call a_18c830
a_18c4f2:
    lea rax, [rip + 0x79db]
a_18c4f9:
    mov edi, 0x10000
a_18c4fe:
    call qword ptr [rax]
a_18c500:
    test ebx, ebx
a_18c502:
    mov r13, rax
a_18c505:
    .byte 0x0f, 0x8e
    .long a_18c693 - . - 4
a_18c50b:
    lea eax, [rbx - 1]
a_18c50e:
    lea r12, [rbp + 0x68]
a_18c512:
    lea rax, [rax + rax*4]
a_18c516:
    lea rax, [rbp + rax*8 + 0x90]
a_18c51e:
    mov qword ptr [rsp + 0x28], rax
a_18c523:
    nop
a_18c524:
    mov r10, qword ptr [r12 - 0x50]
a_18c529:
    prefetcht0 byte ptr [r12]
a_18c52e:
    test r10, r10
a_18c531:
    .byte 0x0f, 0x84
    .long a_18c684 - . - 4
a_18c537:
    xor ebp, ebp
a_18c539:
    .byte 0xe9
    .long a_18c5c4 - . - 4
    .byte 0x66, 0x0f, 0x1f, 0x44, 0x00, 0x00
a_18c544:
    lea rax, [rip + 0x7a81]
a_18c54b:
    xor esi, esi
a_18c54d:
    mov edx, 0x10000
a_18c552:
    mov rdi, r13
a_18c555:
    call qword ptr [rax]
a_18c557:
    mov rsi, rbp
a_18c55a:
    sub rsi, qword ptr [r12 - 0x50]
a_18c55f:
    mov edx, 2
a_18c564:
    mov edi, r15d
a_18c567:
    call a_18c8f0
a_18c56c:
    mov rdx, rbx
a_18c56f:
    mov rsi, r13
a_18c572:
    mov edi, r15d
a_18c575:
    call a_18c824
a_18c57a:
    mov rsi, qword ptr [r12 - 0x60]
a_18c57f:
    xor edx, edx
a_18c581:
    mov edi, r14d
a_18c584:
    add rsi, rbp
a_18c587:
    call a_18c8f0
a_18c58c:
    mov rdx, rbx
a_18c58f:
    mov rsi, r13
a_18c592:
    mov edi, r14d
a_18c595:
    call a_18c830
a_18c59a:
    mov rcx, qword ptr [rsp + 8]
a_18c59f:
    mov rax, qword ptr [r12 - 0x60]
a_18c5a4:
    mov r10, qword ptr [rsp + 0x10]
a_18c5a9:
    cmp rcx, rax
a_18c5ac:
    cmovae rax, rcx
a_18c5b0:
    add rax, rbx
a_18c5b3:
    mov qword ptr [rsp + 8], rax
a_18c5b8:
    add rbp, rbx
a_18c5bb:
    sub r10, rbx
a_18c5be:
    .byte 0x0f, 0x84
    .long a_18c684 - . - 4
a_18c5c4:
    mov eax, dword ptr [r12 - 0x48]
a_18c5c9:
    mov ebx, 0x10000
a_18c5ce:
    cmp r10, rbx
a_18c5d1:
    cmovbe rbx, r10
a_18c5d5:
    mov qword ptr [rsp + 0x10], r10
a_18c5da:
    test eax, eax
a_18c5dc:
    .byte 0x0f, 0x84
    .long a_18c544 - . - 4
a_18c5e2:
    movsxd r9, dword ptr [r12 - 0x68]
a_18c5e7:
    xor edi, edi
a_18c5e9:
    mov r8d, r15d
a_18c5ec:
    mov ecx, 0x80002
a_18c5f1:
    mov edx, 1
a_18c5f6:
    mov rsi, rbx
a_18c5f9:
    shl r9, 0x20
a_18c5fd:
    or r9, rbp
a_18c600:
    call a_192df3
a_18c605:
    mov r10, qword ptr [rsp + 0x10]
a_18c60a:
    cmp rax, -1
a_18c60e:
    mov qword ptr [rsp + 0x18], rax
a_18c613:
    .byte 0x74
    .byte (a_18c5b8 - . - 1) & 0xff
a_18c615:
    mov rsi, qword ptr [r12 - 0x60]
a_18c61a:
    xor edx, edx
a_18c61c:
    mov edi, r14d
a_18c61f:
    mov qword ptr [rsp + 0x20], r10
a_18c624:
    add rsi, rbp
a_18c627:
    call a_18c8f0
a_18c62c:
    mov r8, qword ptr [rsp + 0x18]
a_18c631:
    mov rdx, rbx
a_18c634:
    mov edi, r14d
a_18c637:
    mov rsi, r8
a_18c63a:
    mov qword ptr [rsp + 0x10], r8
a_18c63f:
    call a_18c830
a_18c644:
    mov rdi, qword ptr [rsp + 0x10]
a_18c649:
    mov rsi, rbx
a_18c64c:
    call a_192dff
a_18c651:
    mov rdx, qword ptr [rsp + 8]
a_18c656:
    mov rax, qword ptr [r12 - 0x60]
a_18c65b:
    mov r10, qword ptr [rsp + 0x20]
a_18c660:
    cmp rdx, rax
a_18c663:
    cmovae rax, rdx
a_18c667:
    add rbp, rbx
a_18c66a:
    add rax, rbx
a_18c66d:
    sub r10, rbx
a_18c670:
    mov qword ptr [rsp + 8], rax
a_18c675:
    .byte 0x0f, 0x85
    .long a_18c5c4 - . - 4
a_18c67b:
    .byte 0x66, 0x0f, 0x1f, 0x84, 0x00, 0x00, 0x00, 0x00, 0x00
a_18c684:
    add r12, 0x28
a_18c688:
    cmp r12, qword ptr [rsp + 0x28]
a_18c68d:
    .byte 0x0f, 0x85
    .long a_18c524 - . - 4
a_18c693:
    lea rax, [rip + 0x7a02]
a_18c69a:
    mov rdi, r13
a_18c69d:
    call qword ptr [rax]
a_18c69f:
    mov edi, r14d
a_18c6a2:
    call a_18c848
a_18c6a7:
    .byte 0xe9
    .long a_18c4ae - . - 4
