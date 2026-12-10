/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_12a4e0, "ax"
    .globl f_sub_12a4e0
f_sub_12a4e0:
    .globl a_12a4e0
a_12a4e0:
    push r15
a_12a4e2:
    push r14
a_12a4e4:
    push r13
a_12a4e6:
    push r12
a_12a4e8:
    push rbp
a_12a4e9:
    push rbx
a_12a4ea:
    sub rsp, 0x1000
a_12a4f1:
    or qword ptr [rsp], 0
a_12a4f6:
    sub rsp, 0x5b8
a_12a4fd:
    mov dword ptr [rsp + 0xc], esi
a_12a501:
    mov r14d, r8d
a_12a504:
    mov dword ptr [rsp + 0x18], edx
a_12a508:
    xor esi, esi
a_12a50a:
    mov r12, rdi
a_12a50d:
    mov r13d, ecx
a_12a510:
    lea rdi, [rsp + 0x2c]
a_12a515:
    mov edx, 0x84
a_12a51a:
    call qword ptr [rip + d_18a650]
a_12a520:
    movsxd rax, dword ptr [rsp + 0xc]
a_12a525:
    test r14d, r14d
a_12a528:
    mov qword ptr [rsp + 0x10], rax
a_12a52d:
    .byte 0x74
    .byte (a_12a555 - . - 1) & 0xff
a_12a52f:
    imul rdx, rax, 0x120
a_12a536:
    xor eax, eax
a_12a538:
    add rdx, r12
a_12a53b:
    movzx ecx, byte ptr [rdx + rax + 0x8f4a]
a_12a543:
    inc rax
a_12a546:
    inc dword ptr [rsp + rcx*4 + 0x2c]
a_12a54a:
    cmp dword ptr [rsp + 0x18], eax
a_12a54e:
    .byte 0x7f
    .byte (a_12a53b - . - 1) & 0xff
a_12a550:
    .byte 0xe9
    .long a_12a8b1 - . - 4
a_12a555:
    imul r15, qword ptr [rsp + 0x10], 0x240
a_12a55e:
    xor ebp, ebp
a_12a560:
    xor eax, eax
a_12a562:
    lea rsi, [r12 + r15 + 0x81ca]
a_12a56a:
    mov cx, word ptr [rsi + rax*2]
a_12a56e:
    test cx, cx
a_12a571:
    .byte 0x74
    .byte (a_12a588 - . - 1) & 0xff
a_12a573:
    movsxd rdx, ebp
a_12a576:
    inc ebp
a_12a578:
    mov word ptr [rsp + rdx*4 + 0x4b0], cx
a_12a580:
    mov word ptr [rsp + rdx*4 + 0x4b2], ax
a_12a588:
    inc rax
a_12a58b:
    cmp dword ptr [rsp + 0x18], eax
a_12a58f:
    .byte 0x7f
    .byte (a_12a56a - . - 1) & 0xff
a_12a591:
    lea rbx, [rsp + 0xdb0]
a_12a599:
    mov edx, 0x800
a_12a59e:
    xor esi, esi
a_12a5a0:
    mov rdi, rbx
a_12a5a3:
    call qword ptr [rip + d_18a650]
a_12a5a9:
    xor edx, edx
a_12a5ab:
    cmp ebp, edx
a_12a5ad:
    lea rax, [rsp + 0x4b0]
a_12a5b5:
    .byte 0x76
    .byte (a_12a5d9 - . - 1) & 0xff
a_12a5b7:
    movzx eax, word ptr [rax + rdx*4]
a_12a5bb:
    inc rdx
a_12a5be:
    movzx ecx, al
a_12a5c1:
    shr eax, 8
a_12a5c4:
    inc dword ptr [rsp + rcx*4 + 0xdb0]
a_12a5cb:
    add eax, 0x100
a_12a5d0:
    inc dword ptr [rsp + rax*4 + 0xdb0]
a_12a5d7:
    .byte 0xeb
    .byte (a_12a5ab - . - 1) & 0xff
a_12a5d9:
    xor r10d, r10d
a_12a5dc:
    cmp ebp, dword ptr [rsp + 0x11b0]
a_12a5e3:
    mov rdx, rbx
a_12a5e6:
    lea rbx, [rsp + 0x930]
a_12a5ee:
    setne r10b
a_12a5f2:
    xor r8d, r8d
a_12a5f5:
    inc r10d
a_12a5f8:
    lea ecx, [r8*8]
a_12a600:
    xor esi, esi
a_12a602:
    xor edi, edi
a_12a604:
    mov dword ptr [rsp + rsi + 0xb0], edi
a_12a60b:
    add edi, dword ptr [rdx + rsi]
a_12a60e:
    add rsi, 4
a_12a612:
    cmp rsi, 0x400
a_12a619:
    .byte 0x75
    .byte (a_12a604 - . - 1) & 0xff
a_12a61b:
    xor edi, edi
a_12a61d:
    cmp ebp, edi
a_12a61f:
    .byte 0x76
    .byte (a_12a64b - . - 1) & 0xff
a_12a621:
    movzx esi, word ptr [rax + rdi*4]
a_12a625:
    sar esi, cl
a_12a627:
    movzx esi, sil
a_12a62b:
    mov r9d, dword ptr [rsp + rsi*4 + 0xb0]
a_12a633:
    lea r11d, [r9 + 1]
a_12a637:
    mov dword ptr [rsp + rsi*4 + 0xb0], r11d
a_12a63f:
    mov esi, dword ptr [rax + rdi*4]
a_12a642:
    inc rdi
a_12a645:
    mov dword ptr [rbx + r9*4], esi
a_12a649:
    .byte 0xeb
    .byte (a_12a61d - . - 1) & 0xff
a_12a64b:
    inc r8d
a_12a64e:
    add rdx, 0x400
a_12a655:
    cmp r8d, r10d
a_12a658:
    .byte 0x74
    .byte (a_12a65e - . - 1) & 0xff
a_12a65a:
    xchg rbx, rax
a_12a65c:
    .byte 0xeb
    .byte (a_12a5f8 - . - 1) & 0xff
a_12a65e:
    test ebp, ebp
a_12a660:
    .byte 0x75
    .byte (a_12a6ae - . - 1) & 0xff
a_12a662:
    imul rax, qword ptr [rsp + 0x10], 0x120
a_12a66b:
    mov edx, 0x120
a_12a670:
    xor esi, esi
a_12a672:
    lea rdi, [r12 + rax + 0x8f4a]
a_12a67a:
    call qword ptr [rip + d_18a650]
a_12a680:
    lea rdi, [r12 + r15 + 0x888a]
a_12a688:
    mov edx, 0x240
a_12a68d:
    xor esi, esi
a_12a68f:
    call qword ptr [rip + d_18a650]
a_12a695:
    movsxd rcx, dword ptr [rsp + 0xc]
a_12a69a:
    mov eax, 1
a_12a69f:
    imul rcx, rcx, 0x120
a_12a6a6:
    add rcx, r12
a_12a6a9:
    .byte 0xe9
    .long a_12a88b - . - 4
a_12a6ae:
    cmp ebp, 1
a_12a6b1:
    .byte 0x75
    .byte (a_12a6bf - . - 1) & 0xff
a_12a6b3:
    mov word ptr [rbx], 1
a_12a6b8:
    xor eax, eax
a_12a6ba:
    .byte 0xe9
    .long a_12a7db - . - 4
a_12a6bf:
    mov ax, word ptr [rbx + 4]
a_12a6c3:
    xor esi, esi
a_12a6c5:
    add word ptr [rbx], ax
a_12a6c8:
    mov ecx, 2
a_12a6cd:
    mov eax, 1
a_12a6d2:
    lea edx, [rbp - 1]
a_12a6d5:
    mov r8d, eax
a_12a6d8:
    cmp edx, eax
a_12a6da:
    .byte 0x7e
    .byte (a_12a743 - . - 1) & 0xff
a_12a6dc:
    movsxd rdx, esi
a_12a6df:
    cmp ebp, ecx
a_12a6e1:
    lea rdi, [rbx + rdx*4]
a_12a6e5:
    mov r9w, word ptr [rdi]
a_12a6e9:
    .byte 0x7e
    .byte (a_12a6f8 - . - 1) & 0xff
a_12a6eb:
    movsxd rdx, ecx
a_12a6ee:
    mov dx, word ptr [rbx + rdx*4]
a_12a6f2:
    cmp dx, r9w
a_12a6f6:
    .byte 0x76
    .byte (a_12a704 - . - 1) & 0xff
a_12a6f8:
    mov word ptr [rbx + rax*4], r9w
a_12a6fd:
    inc esi
a_12a6ff:
    mov word ptr [rdi], ax
a_12a702:
    .byte 0xeb
    .byte (a_12a70a - . - 1) & 0xff
a_12a704:
    mov word ptr [rbx + rax*4], dx
a_12a708:
    inc ecx
a_12a70a:
    cmp ebp, ecx
a_12a70c:
    .byte 0x7e
    .byte (a_12a723 - . - 1) & 0xff
a_12a70e:
    movsxd rdx, ecx
a_12a711:
    cmp esi, r8d
a_12a714:
    mov dx, word ptr [rbx + rdx*4]
a_12a718:
    .byte 0x7d
    .byte (a_12a738 - . - 1) & 0xff
a_12a71a:
    movsxd rdi, esi
a_12a71d:
    cmp word ptr [rbx + rdi*4], dx
a_12a721:
    .byte 0x73
    .byte (a_12a738 - . - 1) & 0xff
a_12a723:
    movsxd rdx, esi
a_12a726:
    inc esi
a_12a728:
    lea rdx, [rbx + rdx*4]
a_12a72c:
    mov di, word ptr [rdx]
a_12a72f:
    add word ptr [rbx + rax*4], di
a_12a733:
    mov word ptr [rdx], ax
a_12a736:
    .byte 0xeb
    .byte (a_12a73e - . - 1) & 0xff
a_12a738:
    add word ptr [rbx + rax*4], dx
a_12a73c:
    inc ecx
a_12a73e:
    inc rax
a_12a741:
    .byte 0xeb
    .byte (a_12a6d2 - . - 1) & 0xff
a_12a743:
    movsxd rax, ebp
a_12a746:
    mov word ptr [rbx + rax*4 - 8], 0
a_12a74d:
    lea eax, [rbp - 3]
a_12a750:
    cdqe
a_12a752:
    cmp eax, -1
a_12a755:
    .byte 0x74
    .byte (a_12a76a - . - 1) & 0xff
a_12a757:
    movzx ecx, word ptr [rbx + rax*4]
a_12a75b:
    mov cx, word ptr [rbx + rcx*4]
a_12a75f:
    inc ecx
a_12a761:
    mov word ptr [rbx + rax*4], cx
a_12a765:
    dec rax
a_12a768:
    .byte 0xeb
    .byte (a_12a752 - . - 1) & 0xff
a_12a76a:
    lea eax, [rbp - 2]
a_12a76d:
    mov ecx, 1
a_12a772:
    xor r8d, r8d
a_12a775:
    movsxd rdi, eax
a_12a778:
    mov esi, eax
a_12a77a:
    mov r10d, edi
a_12a77d:
    sub esi, edi
a_12a77f:
    cmp edi, -1
a_12a782:
    mov r9d, edi
a_12a785:
    .byte 0x74
    .byte (a_12a796 - . - 1) & 0xff
a_12a787:
    movzx r11d, word ptr [rbx + rdi*4]
a_12a78c:
    cmp r11d, r14d
a_12a78f:
    .byte 0x75
    .byte (a_12a796 - . - 1) & 0xff
a_12a791:
    dec rdi
a_12a794:
    .byte 0xeb
    .byte (a_12a778 - . - 1) & 0xff
a_12a796:
    mov r11d, ecx
a_12a799:
    movsxd rdi, edx
a_12a79c:
    sub r11d, edx
a_12a79f:
    mov dword ptr [rsp + 0x1c], r11d
a_12a7a4:
    mov r11d, dword ptr [rsp + 0x1c]
a_12a7a9:
    add r11d, edi
a_12a7ac:
    cmp r11d, esi
a_12a7af:
    .byte 0x7e
    .byte (a_12a7bb - . - 1) & 0xff
a_12a7b1:
    mov word ptr [rbx + rdi*4], r14w
a_12a7b6:
    dec rdi
a_12a7b9:
    .byte 0xeb
    .byte (a_12a7a4 - . - 1) & 0xff
a_12a7bb:
    sub eax, r10d
a_12a7be:
    sub eax, ecx
a_12a7c0:
    cmp esi, ecx
a_12a7c2:
    cmovg eax, r8d
a_12a7c6:
    inc r14d
a_12a7c9:
    add edx, eax
a_12a7cb:
    test esi, esi
a_12a7cd:
    lea ecx, [rsi + rsi]
a_12a7d0:
    .byte 0x0f, 0x84
    .long a_12a6b8 - . - 4
a_12a7d6:
    mov eax, r9d
a_12a7d9:
    .byte 0xeb
    .byte (a_12a775 - . - 1) & 0xff
a_12a7db:
    cmp ebp, eax
a_12a7dd:
    .byte 0x7e
    .byte (a_12a7ec - . - 1) & 0xff
a_12a7df:
    movzx edx, word ptr [rbx + rax*4]
a_12a7e3:
    inc rax
a_12a7e6:
    inc dword ptr [rsp + rdx*4 + 0x2c]
a_12a7ea:
    .byte 0xeb
    .byte (a_12a7db - . - 1) & 0xff
a_12a7ec:
    cmp ebp, 1
a_12a7ef:
    .byte 0x0f, 0x84
    .long a_12a662 - . - 4
a_12a7f5:
    movsxd rdx, r13d
a_12a7f8:
    lea rdi, [rsp + 0x2c]
a_12a7fd:
    lea eax, [r13 + 1]
a_12a801:
    lea rsi, [rdi + rdx*4]
a_12a805:
    cdqe
a_12a807:
    mov ecx, dword ptr [rdi + rax*4]
a_12a80a:
    inc rax
a_12a80d:
    add dword ptr [rsi], ecx
a_12a80f:
    cmp eax, 0x20
a_12a812:
    .byte 0x7e
    .byte (a_12a807 - . - 1) & 0xff
a_12a814:
    xor eax, eax
a_12a816:
    mov r14d, dword ptr [rdi + rdx*4]
a_12a81a:
    mov ecx, r13d
a_12a81d:
    sub ecx, edx
a_12a81f:
    dec rdx
a_12a822:
    shl r14d, cl
a_12a825:
    add eax, r14d
a_12a828:
    test edx, edx
a_12a82a:
    .byte 0x7f
    .byte (a_12a816 - . - 1) & 0xff
a_12a82c:
    mov ecx, r13d
a_12a82f:
    mov r8d, 1
a_12a835:
    shl r8, cl
a_12a838:
    lea r10d, [r13 - 1]
a_12a83c:
    lea rcx, [rsp + 0x2c]
a_12a841:
    mov edx, eax
a_12a843:
    cmp rdx, r8
a_12a846:
    .byte 0x0f, 0x84
    .long a_12a662 - . - 4
a_12a84c:
    dec dword ptr [rsi]
a_12a84e:
    movsxd rdx, r10d
a_12a851:
    mov edi, dword ptr [rcx + rdx*4]
a_12a854:
    lea r9, [rdx*4]
a_12a85c:
    lea r11, [rcx + r9]
a_12a860:
    test edi, edi
a_12a862:
    .byte 0x74
    .byte (a_12a871 - . - 1) & 0xff
a_12a864:
    dec edi
a_12a866:
    mov dword ptr [r11], edi
a_12a869:
    add dword ptr [rcx + r9 + 4], 2
a_12a86f:
    .byte 0xeb
    .byte (a_12a876 - . - 1) & 0xff
a_12a871:
    dec rdx
a_12a874:
    .byte 0x75
    .byte (a_12a851 - . - 1) & 0xff
a_12a876:
    dec eax
a_12a878:
    .byte 0xeb
    .byte (a_12a841 - . - 1) & 0xff
a_12a87a:
    xor esi, esi
a_12a87c:
    test edx, edx
a_12a87e:
    cmovs edx, esi
a_12a881:
    inc rax
a_12a884:
    sub ebp, edx
a_12a886:
    cmp r13d, eax
a_12a889:
    .byte 0x7c
    .byte (a_12a8b1 - . - 1) & 0xff
a_12a88b:
    mov edx, dword ptr [rsp + rax*4 + 0x2c]
a_12a88f:
    movsxd rsi, ebp
a_12a892:
    mov r8d, edx
a_12a895:
    sub r8d, ebp
a_12a898:
    lea edi, [r8 + rsi]
a_12a89c:
    test edi, edi
a_12a89e:
    .byte 0x7e
    .byte (a_12a87a - . - 1) & 0xff
a_12a8a0:
    movzx edi, word ptr [rbx + rsi*4 - 2]
a_12a8a5:
    dec rsi
a_12a8a8:
    mov byte ptr [rdi + rcx + 0x8f4a], al
a_12a8af:
    .byte 0xeb
    .byte (a_12a898 - . - 1) & 0xff
a_12a8b1:
    mov dword ptr [rsp + 0xdb4], 0
a_12a8bc:
    mov eax, 2
a_12a8c1:
    xor edx, edx
a_12a8c3:
    add edx, dword ptr [rsp + rax*4 + 0x28]
a_12a8c7:
    add edx, edx
a_12a8c9:
    mov dword ptr [rsp + rax*4 + 0xdb0], edx
a_12a8d0:
    inc rax
a_12a8d3:
    cmp r13d, eax
a_12a8d6:
    .byte 0x7d
    .byte (a_12a8c3 - . - 1) & 0xff
a_12a8d8:
    movsxd rax, dword ptr [rsp + 0xc]
a_12a8dd:
    xor edi, edi
a_12a8df:
    imul rax, rax, 0x120
a_12a8e6:
    add rax, r12
a_12a8e9:
    neg r12
a_12a8ec:
    movzx edx, byte ptr [rax + 0x8f4a]
a_12a8f3:
    test edx, edx
a_12a8f5:
    .byte 0x74
    .byte (a_12a929 - . - 1) & 0xff
a_12a8f7:
    mov ecx, edx
a_12a8f9:
    mov esi, dword ptr [rsp + rcx*4 + 0xdb0]
a_12a900:
    lea r8d, [rsi + 1]
a_12a904:
    mov dword ptr [rsp + rcx*4 + 0xdb0], r8d
a_12a90c:
    xor ecx, ecx
a_12a90e:
    mov r8d, esi
a_12a911:
    add ecx, ecx
a_12a913:
    and r8d, 1
a_12a917:
    shr esi, 1
a_12a919:
    or ecx, r8d
a_12a91c:
    dec edx
a_12a91e:
    .byte 0x75
    .byte (a_12a90e - . - 1) & 0xff
a_12a920:
    mov word ptr [r12 + rax*2 + 0x888a], cx
a_12a929:
    inc edi
a_12a92b:
    inc rax
a_12a92e:
    cmp dword ptr [rsp + 0x18], edi
a_12a932:
    .byte 0x75
    .byte (a_12a8ec - . - 1) & 0xff
a_12a934:
    add rsp, 0x15b8
a_12a93b:
    pop rbx
a_12a93c:
    pop rbp
a_12a93d:
    pop r12
a_12a93f:
    pop r13
a_12a941:
    pop r14
a_12a943:
    pop r15
a_12a945:
    ret
