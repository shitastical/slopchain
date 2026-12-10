/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11b5c9, "ax"
    .globl f_ods_dwc_dfnk_11b5c9
f_ods_dwc_dfnk_11b5c9:
    .globl a_11b5c9
a_11b5c9:
    endbr64
a_11b5cd:
    push r15
a_11b5cf:
    mov ecx, 0x25
a_11b5d4:
    push r14
a_11b5d6:
    xor eax, eax
a_11b5d8:
    push r13
a_11b5da:
    push r12
a_11b5dc:
    push rbp
a_11b5dd:
    mov rbp, rdi
a_11b5e0:
    mov rdi, rsi
a_11b5e3:
    push rbx
a_11b5e4:
    mov rdx, rsi
a_11b5e7:
    lea r9, [rbp + 0x10]
a_11b5eb:
    .byte 0xf3, 0xaa
a_11b5ed:
    mov r8, rbp
a_11b5f0:
    xor edi, edi
a_11b5f2:
    mov r10d, 1
a_11b5f8:
    movabs r11, 0xc0000000010101
a_11b602:
    mov rax, r8
a_11b605:
    mov sil, byte ptr [r8]
a_11b608:
    inc r8
a_11b60b:
    cmp sil, 0xf0
a_11b60f:
    .byte 0x74
    .byte (a_11b65d - . - 1) & 0xff
a_11b611:
    .byte 0x77
    .byte (a_11b63f - . - 1) & 0xff
a_11b613:
    cmp sil, 0x26
a_11b617:
    .byte 0x74
    .byte (a_11b666 - . - 1) & 0xff
a_11b619:
    lea ecx, [rsi - 0x2e]
a_11b61c:
    cmp cl, 0x39
a_11b61f:
    .byte 0x77
    .byte (a_11b67b - . - 1) & 0xff
a_11b621:
    mov rbx, r10
a_11b624:
    shl rbx, cl
a_11b627:
    test rbx, r11
a_11b62a:
    .byte 0x75
    .byte (a_11b666 - . - 1) & 0xff
a_11b62c:
    cmp cl, 0x39
a_11b62f:
    .byte 0x74
    .byte (a_11b66f - . - 1) & 0xff
a_11b631:
    cmp cl, 0x38
a_11b634:
    .byte 0x75
    .byte (a_11b67b - . - 1) & 0xff
a_11b636:
    mov byte ptr [rdx + 4], 0x66
a_11b63a:
    or edi, 8
a_11b63d:
    .byte 0xeb
    .byte (a_11b676 - . - 1) & 0xff
a_11b63f:
    cmp sil, 0xf2
a_11b643:
    .byte 0x74
    .byte (a_11b654 - . - 1) & 0xff
a_11b645:
    cmp sil, 0xf3
a_11b649:
    .byte 0x75
    .byte (a_11b67b - . - 1) & 0xff
a_11b64b:
    mov byte ptr [rdx + 1], 0xf3
a_11b64f:
    or edi, 4
a_11b652:
    .byte 0xeb
    .byte (a_11b676 - . - 1) & 0xff
a_11b654:
    mov byte ptr [rdx + 1], 0xf2
a_11b658:
    or edi, 2
a_11b65b:
    .byte 0xeb
    .byte (a_11b676 - . - 1) & 0xff
a_11b65d:
    mov byte ptr [rdx + 2], 0xf0
a_11b661:
    or edi, 0x20
a_11b664:
    .byte 0xeb
    .byte (a_11b676 - . - 1) & 0xff
a_11b666:
    mov byte ptr [rdx + 3], sil
a_11b66a:
    or edi, 0x40
a_11b66d:
    .byte 0xeb
    .byte (a_11b676 - . - 1) & 0xff
a_11b66f:
    mov byte ptr [rdx + 5], 0x67
a_11b673:
    or edi, 0x10
a_11b676:
    cmp r8, r9
a_11b679:
    .byte 0x75
    .byte (a_11b602 - . - 1) & 0xff
a_11b67b:
    movzx ecx, dil
a_11b67f:
    mov r9b, 1
a_11b682:
    shl ecx, 0x17
a_11b685:
    test dil, dil
a_11b688:
    cmove edi, r9d
a_11b68c:
    mov r9d, esi
a_11b68f:
    and r9d, 0xfffffff0
a_11b693:
    cmp r9b, 0x40
a_11b697:
    .byte 0x74
    .byte (a_11b6a4 - . - 1) & 0xff
a_11b699:
    mov dword ptr [rdx + 0x21], ecx
a_11b69c:
    mov rax, r8
a_11b69f:
    xor r11d, r11d
a_11b6a2:
    .byte 0xeb
    .byte (a_11b6fb - . - 1) & 0xff
a_11b6a4:
    mov r11d, esi
a_11b6a7:
    or ecx, 0x40000000
a_11b6ad:
    shr r11b, 3
a_11b6b1:
    mov dword ptr [rdx + 0x21], ecx
a_11b6b4:
    and r11d, 1
a_11b6b8:
    test r11b, r11b
a_11b6bb:
    mov byte ptr [rdx + 7], r11b
a_11b6bf:
    .byte 0x74
    .byte (a_11b6ce - . - 1) & 0xff
a_11b6c1:
    mov cl, byte ptr [r8]
a_11b6c4:
    and ecx, 0xfffffff8
a_11b6c7:
    cmp cl, 0xb8
a_11b6ca:
    sete r11b
a_11b6ce:
    mov ecx, esi
a_11b6d0:
    add rax, 2
a_11b6d4:
    shr cl, 2
a_11b6d7:
    and ecx, 1
a_11b6da:
    mov byte ptr [rdx + 8], cl
a_11b6dd:
    mov ecx, esi
a_11b6df:
    shr cl, 1
a_11b6e1:
    and esi, 1
a_11b6e4:
    and ecx, 1
a_11b6e7:
    mov byte ptr [rdx + 0xa], sil
a_11b6eb:
    mov byte ptr [rdx + 9], cl
a_11b6ee:
    mov sil, byte ptr [r8]
a_11b6f1:
    mov ecx, esi
a_11b6f3:
    and ecx, 0xfffffff0
a_11b6f6:
    cmp cl, 0x40
a_11b6f9:
    .byte 0x74
    .byte (a_11b75c - . - 1) & 0xff
a_11b6fb:
    cmp sil, 0xf
a_11b6ff:
    mov byte ptr [rdx + 0xb], sil
a_11b703:
    .byte 0x75
    .byte (a_11b718 - . - 1) & 0xff
a_11b705:
    mov sil, byte ptr [rax]
a_11b708:
    lea r9, [rip + d_1897b2]
a_11b70f:
    inc rax
a_11b712:
    mov byte ptr [rdx + 0xc], sil
a_11b716:
    .byte 0xeb
    .byte (a_11b738 - . - 1) & 0xff
a_11b718:
    lea ecx, [rsi + 0x60]
a_11b71b:
    lea r9, [rip + d_189768]
a_11b722:
    cmp cl, 3
a_11b725:
    .byte 0x77
    .byte (a_11b738 - . - 1) & 0xff
a_11b727:
    inc r11d
a_11b72a:
    test dil, 0x10
a_11b72e:
    .byte 0x74
    .byte (a_11b735 - . - 1) & 0xff
a_11b730:
    or edi, 8
a_11b733:
    .byte 0xeb
    .byte (a_11b738 - . - 1) & 0xff
a_11b735:
    and edi, 0xfffffff7
a_11b738:
    mov ecx, esi
a_11b73a:
    mov r8d, esi
a_11b73d:
    shr cl, 2
a_11b740:
    and r8d, 3
a_11b744:
    movzx ecx, cl
a_11b747:
    movzx ecx, byte ptr [r9 + rcx]
a_11b74c:
    add ecx, r8d
a_11b74f:
    movsxd rcx, ecx
a_11b752:
    mov r8b, byte ptr [r9 + rcx]
a_11b756:
    cmp r8b, 0xff
a_11b75a:
    .byte 0x75
    .byte (a_11b776 - . - 1) & 0xff
a_11b75c:
    mov ecx, esi
a_11b75e:
    or dword ptr [rdx + 0x21], 0x3000
a_11b765:
    and ecx, 0xfd
a_11b76b:
    cmp ecx, 0x24
a_11b76e:
    sete r8b
a_11b772:
    xor ebx, ebx
a_11b774:
    .byte 0xeb
    .byte (a_11b78c - . - 1) & 0xff
a_11b776:
    xor ebx, ebx
a_11b778:
    test r8b, r8b
a_11b77b:
    .byte 0x79
    .byte (a_11b78c - . - 1) & 0xff
a_11b77d:
    and r8d, 0x7f
a_11b781:
    mov bx, word ptr [r9 + r8]
a_11b786:
    mov r8d, ebx
a_11b789:
    movzx ebx, bh
a_11b78c:
    mov r12b, byte ptr [rdx + 0xc]
a_11b790:
    test r12b, r12b
a_11b793:
    .byte 0x74
    .byte (a_11b7c6 - . - 1) & 0xff
a_11b795:
    mov ecx, esi
a_11b797:
    lea r9, [rip + d_1898a4]
a_11b79e:
    shr cl, 2
a_11b7a1:
    mov r10d, esi
a_11b7a4:
    movzx ecx, cl
a_11b7a7:
    and r10d, 3
a_11b7ab:
    movzx ecx, byte ptr [r9 + rcx]
a_11b7b0:
    mov r15d, edi
a_11b7b3:
    add ecx, r10d
a_11b7b6:
    movsxd rcx, ecx
a_11b7b9:
    and r15b, byte ptr [r9 + rcx]
a_11b7bd:
    .byte 0x74
    .byte (a_11b7c6 - . - 1) & 0xff
a_11b7bf:
    or dword ptr [rdx + 0x21], 0x3000
a_11b7c6:
    mov r14d, edi
a_11b7c9:
    and r14d, 0x20
a_11b7cd:
    test r8b, 1
a_11b7d1:
    .byte 0x0f, 0x84
    .long a_11b888 - . - 4
a_11b7d7:
    mov r15d, dword ptr [rdx + 0x21]
a_11b7db:
    mov ecx, r15d
a_11b7de:
    or ecx, 1
a_11b7e1:
    mov dword ptr [rdx + 0x21], ecx
a_11b7e4:
    mov cl, byte ptr [rax]
a_11b7e6:
    mov r9d, ecx
a_11b7e9:
    mov r13d, ecx
a_11b7ec:
    mov byte ptr [rdx + 0xd], cl
a_11b7ef:
    shr cl, 3
a_11b7f2:
    mov r10d, ecx
a_11b7f5:
    shr r9b, 6
a_11b7f9:
    and r13d, 7
a_11b7fd:
    and r10d, 7
a_11b801:
    test bl, bl
a_11b803:
    mov byte ptr [rdx + 0xe], r9b
a_11b807:
    mov byte ptr [rdx + 0x10], r13b
a_11b80b:
    mov byte ptr [rsp - 1], cl
a_11b80f:
    mov byte ptr [rdx + 0xf], r10b
a_11b813:
    .byte 0x74
    .byte (a_11b82a - . - 1) & 0xff
a_11b815:
    mov ecx, r10d
a_11b818:
    shl ebx, cl
a_11b81a:
    and bl, 0x80
a_11b81d:
    .byte 0x74
    .byte (a_11b82a - . - 1) & 0xff
a_11b81f:
    or r15d, 0x3001
a_11b826:
    mov dword ptr [rdx + 0x21], r15d
a_11b82a:
    test r12b, r12b
a_11b82d:
    .byte 0x0f, 0x85
    .long a_11bb6c - . - 4
a_11b833:
    lea ecx, [rsi + 0x27]
a_11b836:
    cmp cl, 6
a_11b839:
    .byte 0x0f, 0x87
    .long a_11b969 - . - 4
a_11b83f:
    cmp r9b, 3
a_11b843:
    movzx ecx, cl
a_11b846:
    .byte 0x75
    .byte (a_11b864 - . - 1) & 0xff
a_11b848:
    lea r15, [rip + d_189768]
a_11b84f:
    movzx ebx, r10b
a_11b853:
    lea rcx, [r15 + rcx*8 + 0x104]
a_11b85b:
    movzx ebx, byte ptr [rcx + rbx]
a_11b85f:
    mov ecx, r13d
a_11b862:
    .byte 0xeb
    .byte (a_11b872 - . - 1) & 0xff
a_11b864:
    lea rbx, [rip + d_189865]
a_11b86b:
    movzx ebx, byte ptr [rcx + rbx]
a_11b86f:
    mov ecx, r10d
a_11b872:
    shl ebx, cl
a_11b874:
    test bl, bl
a_11b876:
    .byte 0x0f, 0x89
    .long a_11b969 - . - 4
a_11b87c:
    or dword ptr [rdx + 0x21], 0x3000
a_11b883:
    .byte 0xe9
    .long a_11b969 - . - 4
a_11b888:
    test r14b, r14b
a_11b88b:
    .byte 0x74
    .byte (a_11b894 - . - 1) & 0xff
a_11b88d:
    or dword ptr [rdx + 0x21], 0x9000
a_11b894:
    mov esi, r8d
a_11b897:
    and esi, 0x40
a_11b89a:
    test r8b, 0x10
a_11b89e:
    .byte 0x74
    .byte (a_11b8f7 - . - 1) & 0xff
a_11b8a0:
    test sil, sil
a_11b8a3:
    mov ecx, dword ptr [rdx + 0x21]
a_11b8a6:
    .byte 0x74
    .byte (a_11b8c8 - . - 1) & 0xff
a_11b8a8:
    and dil, 8
a_11b8ac:
    .byte 0x74
    .byte (a_11b924 - . - 1) & 0xff
a_11b8ae:
    or ecx, 0x208
a_11b8b4:
    add rax, 2
a_11b8b8:
    mov dword ptr [rdx + 0x21], ecx
a_11b8bb:
    mov cx, word ptr [rax - 2]
a_11b8bf:
    mov word ptr [rdx + 0x15], cx
a_11b8c3:
    .byte 0xe9
    .long a_11b94d - . - 4
a_11b8c8:
    test r11b, r11b
a_11b8cb:
    .byte 0x74
    .byte (a_11b8e1 - . - 1) & 0xff
a_11b8cd:
    or ecx, 0x20
a_11b8d0:
    add rax, 8
a_11b8d4:
    mov dword ptr [rdx + 0x21], ecx
a_11b8d7:
    mov rcx, qword ptr [rax - 8]
a_11b8db:
    mov qword ptr [rdx + 0x15], rcx
a_11b8df:
    .byte 0xeb
    .byte (a_11b8f7 - . - 1) & 0xff
a_11b8e1:
    and dil, 8
a_11b8e5:
    .byte 0x75
    .byte (a_11b8fd - . - 1) & 0xff
a_11b8e7:
    or ecx, 0x10
a_11b8ea:
    add rax, 4
a_11b8ee:
    mov dword ptr [rdx + 0x21], ecx
a_11b8f1:
    mov ecx, dword ptr [rax - 4]
a_11b8f4:
    mov dword ptr [rdx + 0x15], ecx
a_11b8f7:
    test r8b, 4
a_11b8fb:
    .byte 0x74
    .byte (a_11b90c - . - 1) & 0xff
a_11b8fd:
    mov cx, word ptr [rax]
a_11b900:
    add rax, 2
a_11b904:
    or dword ptr [rdx + 0x21], 8
a_11b908:
    mov word ptr [rdx + 0x15], cx
a_11b90c:
    test r8b, 2
a_11b910:
    .byte 0x74
    .byte (a_11b91f - . - 1) & 0xff
a_11b912:
    or dword ptr [rdx + 0x21], 4
a_11b916:
    inc rax
a_11b919:
    mov cl, byte ptr [rax - 1]
a_11b91c:
    mov byte ptr [rdx + 0x15], cl
a_11b91f:
    test sil, sil
a_11b922:
    .byte 0x74
    .byte (a_11b937 - . - 1) & 0xff
a_11b924:
    or dword ptr [rdx + 0x21], 0x210
a_11b92b:
    add rax, 4
a_11b92f:
    mov ecx, dword ptr [rax - 4]
a_11b932:
    mov dword ptr [rdx + 0x15], ecx
a_11b935:
    .byte 0xeb
    .byte (a_11b94d - . - 1) & 0xff
a_11b937:
    and r8b, 0x20
a_11b93b:
    .byte 0x74
    .byte (a_11b94d - . - 1) & 0xff
a_11b93d:
    or dword ptr [rdx + 0x21], 0x204
a_11b944:
    inc rax
a_11b947:
    mov cl, byte ptr [rax - 1]
a_11b94a:
    mov byte ptr [rdx + 0x15], cl
a_11b94d:
    sub rax, rbp
a_11b950:
    cmp al, 0xf
a_11b952:
    mov byte ptr [rdx], al
a_11b954:
    .byte 0x0f, 0x86
    .long a_11bbd1 - . - 4
a_11b95a:
    or dword ptr [rdx + 0x21], 0x5000
a_11b961:
    mov byte ptr [rdx], 0xf
a_11b964:
    .byte 0xe9
    .long a_11bbd1 - . - 4
a_11b969:
    test r14b, r14b
a_11b96c:
    .byte 0x75
    .byte (a_11b993 - . - 1) & 0xff
a_11b96e:
    cmp sil, 0x8c
a_11b972:
    .byte 0x74
    .byte (a_11b984 - . - 1) & 0xff
a_11b974:
    cmp sil, 0x8e
a_11b978:
    .byte 0x75
    .byte (a_11b9f7 - . - 1) & 0xff
a_11b97a:
    cmp r10b, 1
a_11b97e:
    .byte 0x0f, 0x84
    .long a_11ba6d - . - 4
a_11b984:
    cmp r10b, 5
a_11b988:
    .byte 0x0f, 0x86
    .long a_11ba74 - . - 4
a_11b98e:
    .byte 0xe9
    .long a_11ba6d - . - 4
a_11b993:
    cmp r9b, 3
a_11b997:
    .byte 0x74
    .byte (a_11b9c7 - . - 1) & 0xff
a_11b999:
    mov r14d, esi
a_11b99c:
    lea rbx, [rip + d_18992e]
a_11b9a3:
    and r14d, 0xfffffffe
a_11b9a7:
    lea rcx, [rbx - 0x18]
a_11b9ab:
    cmp rcx, rbx
a_11b9ae:
    .byte 0x74
    .byte (a_11b9c7 - . - 1) & 0xff
a_11b9b0:
    cmp byte ptr [rcx], r14b
a_11b9b3:
    .byte 0x0f, 0x85
    .long a_11bbab - . - 4
a_11b9b9:
    movzx ebx, byte ptr [rcx + 1]
a_11b9bd:
    mov ecx, r10d
a_11b9c0:
    shl ebx, cl
a_11b9c2:
    and bl, 0x80
a_11b9c5:
    .byte 0x74
    .byte (a_11b9ce - . - 1) & 0xff
a_11b9c7:
    or dword ptr [rdx + 0x21], 0x9000
a_11b9ce:
    test r12b, r12b
a_11b9d1:
    .byte 0x74
    .byte (a_11b96e - . - 1) & 0xff
a_11b9d3:
    cmp sil, 0x22
a_11b9d7:
    .byte 0x0f, 0x84
    .long a_11bb80 - . - 4
a_11b9dd:
    .byte 0x0f, 0x87
    .long a_11bb77 - . - 4
a_11b9e3:
    cmp sil, 0x20
a_11b9e7:
    .byte 0x0f, 0x84
    .long a_11bb80 - . - 4
a_11b9ed:
    cmp sil, 0x21
a_11b9f1:
    .byte 0x0f, 0x84
    .long a_11bb95 - . - 4
a_11b9f7:
    cmp r9b, 3
a_11b9fb:
    .byte 0x75
    .byte (a_11ba3c - . - 1) & 0xff
a_11b9fd:
    lea rcx, [rip + d_18994f]
a_11ba04:
    test r12b, r12b
a_11ba07:
    lea rbx, [rcx + 0x2a]
a_11ba0b:
    lea r12, [rcx - 0xf]
a_11ba0f:
    cmove rbx, rcx
a_11ba13:
    cmove rcx, r12
a_11ba17:
    cmp rcx, rbx
a_11ba1a:
    .byte 0x74
    .byte (a_11ba74 - . - 1) & 0xff
a_11ba1c:
    cmp byte ptr [rcx], sil
a_11ba1f:
    .byte 0x75
    .byte (a_11ba36 - . - 1) & 0xff
a_11ba21:
    mov ebx, edi
a_11ba23:
    and bl, byte ptr [rcx + 1]
a_11ba26:
    .byte 0x74
    .byte (a_11ba74 - . - 1) & 0xff
a_11ba28:
    movzx ebx, byte ptr [rcx + 2]
a_11ba2c:
    mov ecx, r10d
a_11ba2f:
    shl ebx, cl
a_11ba31:
    and bl, 0x80
a_11ba34:
    .byte 0xeb
    .byte (a_11ba53 - . - 1) & 0xff
a_11ba36:
    add rcx, 3
a_11ba3a:
    .byte 0xeb
    .byte (a_11ba17 - . - 1) & 0xff
a_11ba3c:
    test r12b, r12b
a_11ba3f:
    .byte 0x74
    .byte (a_11ba74 - . - 1) & 0xff
a_11ba41:
    cmp sil, 0xd6
a_11ba45:
    .byte 0x74
    .byte (a_11ba67 - . - 1) & 0xff
a_11ba47:
    .byte 0x77
    .byte (a_11ba57 - . - 1) & 0xff
a_11ba49:
    cmp sil, 0x50
a_11ba4d:
    .byte 0x74
    .byte (a_11ba61 - . - 1) & 0xff
a_11ba4f:
    cmp sil, 0xc5
a_11ba53:
    .byte 0x74
    .byte (a_11ba6d - . - 1) & 0xff
a_11ba55:
    .byte 0xeb
    .byte (a_11ba74 - . - 1) & 0xff
a_11ba57:
    mov ecx, esi
a_11ba59:
    and ecx, 0xffffffdf
a_11ba5c:
    cmp cl, 0xd7
a_11ba5f:
    .byte 0x75
    .byte (a_11ba74 - . - 1) & 0xff
a_11ba61:
    test dil, 9
a_11ba65:
    .byte 0xeb
    .byte (a_11ba6b - . - 1) & 0xff
a_11ba67:
    test dil, 6
a_11ba6b:
    .byte 0x74
    .byte (a_11ba74 - . - 1) & 0xff
a_11ba6d:
    or dword ptr [rdx + 0x21], 0x11000
a_11ba74:
    test byte ptr [rsp - 1], 6
a_11ba79:
    mov r10b, byte ptr [rax + 1]
a_11ba7d:
    .byte 0x75
    .byte (a_11ba95 - . - 1) & 0xff
a_11ba7f:
    cmp sil, 0xf6
a_11ba83:
    .byte 0x75
    .byte (a_11ba8b - . - 1) & 0xff
a_11ba85:
    or r8d, 2
a_11ba89:
    .byte 0xeb
    .byte (a_11ba95 - . - 1) & 0xff
a_11ba8b:
    cmp sil, 0xf7
a_11ba8f:
    .byte 0x75
    .byte (a_11ba95 - . - 1) & 0xff
a_11ba91:
    or r8d, 0x10
a_11ba95:
    cmp r9b, 1
a_11ba99:
    mov cl, 1
a_11ba9b:
    .byte 0x74
    .byte (a_11bad7 - . - 1) & 0xff
a_11ba9d:
    cmp r9b, 2
a_11baa1:
    .byte 0x74
    .byte (a_11bac7 - . - 1) & 0xff
a_11baa3:
    xor ecx, ecx
a_11baa5:
    test r9b, r9b
a_11baa8:
    .byte 0x75
    .byte (a_11bad7 - . - 1) & 0xff
a_11baaa:
    test dil, 0x10
a_11baae:
    .byte 0x74
    .byte (a_11babb - . - 1) & 0xff
a_11bab0:
    cmp r13b, 6
a_11bab4:
    sete cl
a_11bab7:
    add ecx, ecx
a_11bab9:
    .byte 0xeb
    .byte (a_11bad7 - . - 1) & 0xff
a_11babb:
    cmp r13b, 5
a_11babf:
    sete cl
a_11bac2:
    shl ecx, 2
a_11bac5:
    .byte 0xeb
    .byte (a_11bad7 - . - 1) & 0xff
a_11bac7:
    mov ecx, edi
a_11bac9:
    and ecx, 0x10
a_11bacc:
    cmp cl, 1
a_11bacf:
    sbb ecx, ecx
a_11bad1:
    and ecx, 2
a_11bad4:
    add ecx, 2
a_11bad7:
    cmp r9b, 3
a_11badb:
    .byte 0x74
    .byte (a_11bae3 - . - 1) & 0xff
a_11badd:
    cmp r13b, 4
a_11bae1:
    .byte 0x74
    .byte (a_11bae9 - . - 1) & 0xff
a_11bae3:
    add rax, 2
a_11bae7:
    .byte 0xeb
    .byte (a_11bb22 - . - 1) & 0xff
a_11bae9:
    mov esi, r10d
a_11baec:
    mov byte ptr [rdx + 0x11], r10b
a_11baf0:
    shr sil, 6
a_11baf4:
    or dword ptr [rdx + 0x21], 2
a_11baf8:
    add rax, 3
a_11bafc:
    mov byte ptr [rdx + 0x12], sil
a_11bb00:
    mov esi, r10d
a_11bb03:
    shr sil, 3
a_11bb07:
    and r10d, 7
a_11bb0b:
    and esi, 7
a_11bb0e:
    cmp r10b, 5
a_11bb12:
    mov byte ptr [rdx + 0x13], sil
a_11bb16:
    mov byte ptr [rdx + 0x14], r10b
a_11bb1a:
    .byte 0x75
    .byte (a_11bb22 - . - 1) & 0xff
a_11bb1c:
    and r9b, 1
a_11bb20:
    .byte 0x74
    .byte (a_11bb50 - . - 1) & 0xff
a_11bb22:
    cmp cl, 2
a_11bb25:
    .byte 0x74
    .byte (a_11bb3f - . - 1) & 0xff
a_11bb27:
    cmp cl, 4
a_11bb2a:
    .byte 0x74
    .byte (a_11bb50 - . - 1) & 0xff
a_11bb2c:
    cmp cl, 1
a_11bb2f:
    .byte 0x75
    .byte (a_11bb5f - . - 1) & 0xff
a_11bb31:
    or dword ptr [rdx + 0x21], 0x40
a_11bb35:
    mov sil, byte ptr [rax - 1]
a_11bb39:
    mov byte ptr [rdx + 0x1d], sil
a_11bb3d:
    .byte 0xeb
    .byte (a_11bb5f - . - 1) & 0xff
a_11bb3f:
    mov si, word ptr [rax - 1]
a_11bb43:
    or dword ptr [rdx + 0x21], 0x80
a_11bb4a:
    mov word ptr [rdx + 0x1d], si
a_11bb4e:
    .byte 0xeb
    .byte (a_11bb5f - . - 1) & 0xff
a_11bb50:
    or dword ptr [rdx + 0x21], 0x100
a_11bb57:
    mov ecx, dword ptr [rax - 1]
a_11bb5a:
    mov dword ptr [rdx + 0x1d], ecx
a_11bb5d:
    mov cl, 4
a_11bb5f:
    movzx ecx, cl
a_11bb62:
    lea rax, [rax + rcx - 1]
a_11bb67:
    .byte 0xe9
    .long a_11b894 - . - 4
a_11bb6c:
    test r14b, r14b
a_11bb6f:
    .byte 0x0f, 0x84
    .long a_11b9d3 - . - 4
a_11bb75:
    .byte 0xeb
    .byte (a_11bbb4 - . - 1) & 0xff
a_11bb77:
    cmp sil, 0x23
a_11bb7b:
    .byte 0xe9
    .long a_11b9f1 - . - 4
a_11bb80:
    cmp r10b, 4
a_11bb84:
    mov r9b, 3
a_11bb87:
    .byte 0x0f, 0x87
    .long a_11ba6d - . - 4
a_11bb8d:
    dec r10b
a_11bb90:
    .byte 0xe9
    .long a_11ba53 - . - 4
a_11bb95:
    sub r10d, 4
a_11bb99:
    mov r9b, 3
a_11bb9c:
    cmp r10b, 1
a_11bba0:
    .byte 0x0f, 0x87
    .long a_11ba74 - . - 4
a_11bba6:
    .byte 0xe9
    .long a_11ba6d - . - 4
a_11bbab:
    add rcx, 2
a_11bbaf:
    .byte 0xe9
    .long a_11b9ab - . - 4
a_11bbb4:
    cmp r9b, 3
a_11bbb8:
    .byte 0x0f, 0x84
    .long a_11b9c7 - . - 4
a_11bbbe:
    lea rbx, [rip + d_189940]
a_11bbc5:
    mov r14d, esi
a_11bbc8:
    lea rcx, [rbx - 0x12]
a_11bbcc:
    .byte 0xe9
    .long a_11b9ab - . - 4
a_11bbd1:
    pop rbx
a_11bbd2:
    movzx eax, byte ptr [rdx]
a_11bbd5:
    pop rbp
a_11bbd6:
    pop r12
a_11bbd8:
    pop r13
a_11bbda:
    pop r14
a_11bbdc:
    pop r15
a_11bbde:
    ret
