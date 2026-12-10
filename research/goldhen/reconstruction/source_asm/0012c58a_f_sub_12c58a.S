/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_12c58a, "ax"
    .globl f_sub_12c58a
f_sub_12c58a:
    .globl a_12c58a
a_12c58a:
    push r15
a_12c58c:
    push r14
a_12c58e:
    push r13
a_12c590:
    push r12
a_12c592:
    push rbp
a_12c593:
    push rbx
a_12c594:
    sub rsp, 0x1000
a_12c59b:
    or qword ptr [rsp], 0
a_12c5a0:
    sub rsp, 0x88
a_12c5a7:
    mov rbp, qword ptr [rdi]
a_12c5aa:
    mov r15, rdi
a_12c5ad:
    cmp rbp, 0x15
a_12c5b1:
    .byte 0x77
    .byte (a_12c5c0 - . - 1) & 0xff
a_12c5b3:
    mov dword ptr [r15 + 0x1c], 8
a_12c5bb:
    .byte 0xe9
    .long a_12c686 - . - 4
a_12c5c0:
    mov eax, 0x1000
a_12c5c5:
    mov r13d, esi
a_12c5c8:
    cmp rbp, rax
a_12c5cb:
    lea r12, [rsp + 0x80]
a_12c5d3:
    cmovl rbp, rax
a_12c5d7:
    sub rbp, 0x1000
a_12c5de:
    mov rbx, qword ptr [r15]
a_12c5e1:
    mov eax, 0x1000
a_12c5e6:
    mov rdi, qword ptr [r15 + 0x60]
a_12c5ea:
    mov rdx, r12
a_12c5ed:
    mov rsi, rbp
a_12c5f0:
    sub rbx, rbp
a_12c5f3:
    cmp rbx, rax
a_12c5f6:
    cmova rbx, rax
a_12c5fa:
    mov rcx, rbx
a_12c5fd:
    call qword ptr [r15 + 0x48]
a_12c601:
    cmp rbx, rax
a_12c604:
    .byte 0x75
    .byte (a_12c67e - . - 1) & 0xff
a_12c606:
    lea eax, [rbx - 4]
a_12c609:
    lea rcx, [rsp + 0x81]
a_12c611:
    cdqe
a_12c613:
    lea rsi, [rsp + 0x82]
a_12c61b:
    lea rdi, [rsp + 0x83]
a_12c623:
    test eax, eax
a_12c625:
    .byte 0x78
    .byte (a_12c66b - . - 1) & 0xff
a_12c627:
    movzx edx, byte ptr [rcx + rax]
a_12c62b:
    movzx r9d, byte ptr [rsi + rax]
a_12c630:
    shl edx, 8
a_12c633:
    shl r9d, 0x10
a_12c637:
    or edx, r9d
a_12c63a:
    movzx r9d, byte ptr [r12 + rax]
a_12c63f:
    or edx, r9d
a_12c642:
    movzx r9d, byte ptr [rdi + rax]
a_12c647:
    shl r9d, 0x18
a_12c64b:
    or edx, r9d
a_12c64e:
    cmp edx, 0x6054b50
a_12c654:
    .byte 0x75
    .byte (a_12c666 - . - 1) & 0xff
a_12c656:
    mov rdx, qword ptr [r15]
a_12c659:
    lea rbx, [rax + rbp]
a_12c65d:
    sub rdx, rbx
a_12c660:
    cmp rdx, 0x15
a_12c664:
    .byte 0x77
    .byte (a_12c6a9 - . - 1) & 0xff
a_12c666:
    dec rax
a_12c669:
    .byte 0xeb
    .byte (a_12c623 - . - 1) & 0xff
a_12c66b:
    test rbp, rbp
a_12c66e:
    .byte 0x74
    .byte (a_12c67e - . - 1) & 0xff
a_12c670:
    mov rax, qword ptr [r15]
a_12c673:
    sub rax, rbp
a_12c676:
    cmp rax, 0x10014
a_12c67c:
    .byte 0x76
    .byte (a_12c68d - . - 1) & 0xff
a_12c67e:
    mov dword ptr [r15 + 0x1c], 7
a_12c686:
    xor eax, eax
a_12c688:
    .byte 0xe9
    .long a_12ce25 - . - 4
a_12c68d:
    cmp rbp, 0xffd
a_12c694:
    .byte 0x75
    .byte (a_12c69d - . - 1) & 0xff
a_12c696:
    xor ebp, ebp
a_12c698:
    .byte 0xe9
    .long a_12c5de - . - 4
a_12c69d:
    sub rbp, 0xffd
a_12c6a4:
    .byte 0xe9
    .long a_12c5de - . - 4
a_12c6a9:
    mov rdi, qword ptr [r15 + 0x60]
a_12c6ad:
    mov ecx, 0x16
a_12c6b2:
    mov rdx, r12
a_12c6b5:
    mov rsi, rbx
a_12c6b8:
    call qword ptr [r15 + 0x48]
a_12c6bc:
    cmp rax, 0x16
a_12c6c0:
    .byte 0x0f, 0x85
    .long a_12ca2e - . - 4
a_12c6c6:
    cmp dword ptr [rsp + 0x80], 0x6054b50
a_12c6d1:
    .byte 0x0f, 0x85
    .long a_12c5b3 - . - 4
a_12c6d7:
    cmp rbx, 0x4b
a_12c6db:
    .byte 0x7e
    .byte (a_12c745 - . - 1) & 0xff
a_12c6dd:
    mov rdi, qword ptr [r15 + 0x60]
a_12c6e1:
    lea rdx, [rsp + 0x34]
a_12c6e6:
    lea rsi, [rbx - 0x14]
a_12c6ea:
    mov ecx, 0x14
a_12c6ef:
    call qword ptr [r15 + 0x48]
a_12c6f3:
    cmp rax, 0x14
a_12c6f7:
    .byte 0x75
    .byte (a_12c745 - . - 1) & 0xff
a_12c6f9:
    cmp dword ptr [rsp + 0x34], 0x7064b50
a_12c701:
    .byte 0x75
    .byte (a_12c745 - . - 1) & 0xff
a_12c703:
    mov rax, qword ptr [r15]
a_12c706:
    mov rsi, qword ptr [rsp + 0x3c]
a_12c70b:
    sub rax, 0x38
a_12c70f:
    cmp rax, rsi
a_12c712:
    .byte 0x0f, 0x82
    .long a_12c5b3 - . - 4
a_12c718:
    mov rdi, qword ptr [r15 + 0x60]
a_12c71c:
    lea rdx, [rsp + 0x48]
a_12c721:
    mov ecx, 0x38
a_12c726:
    call qword ptr [r15 + 0x48]
a_12c72a:
    cmp rax, 0x38
a_12c72e:
    .byte 0x75
    .byte (a_12c745 - . - 1) & 0xff
a_12c730:
    cmp dword ptr [rsp + 0x48], 0x6064b50
a_12c738:
    mov rax, qword ptr [r15 + 0x68]
a_12c73c:
    .byte 0x75
    .byte (a_12c745 - . - 1) & 0xff
a_12c73e:
    mov dword ptr [rax + 0x64], 1
a_12c745:
    mov r14, qword ptr [r15 + 0x68]
a_12c749:
    movzx eax, word ptr [rsp + 0x8a]
a_12c751:
    mov ecx, dword ptr [rsp + 0x84]
a_12c758:
    movzx edx, word ptr [rsp + 0x86]
a_12c760:
    cmp dword ptr [r14 + 0x64], 0
a_12c765:
    mov dword ptr [r15 + 0x10], eax
a_12c769:
    mov ebx, dword ptr [rsp + 0x8c]
a_12c770:
    movzx eax, word ptr [rsp + 0x88]
a_12c778:
    mov ebp, dword ptr [rsp + 0x90]
a_12c77f:
    .byte 0x75
    .byte (a_12c78a - . - 1) & 0xff
a_12c781:
    movzx esi, cx
a_12c784:
    mov dword ptr [rsp + 0x10], esi
a_12c788:
    .byte 0xeb
    .byte (a_12c7fd - . - 1) & 0xff
a_12c78a:
    cmp qword ptr [rsp + 0x4c], 0x2b
a_12c790:
    mov edx, dword ptr [rsp + 0x44]
a_12c794:
    mov rcx, qword ptr [rsp + 0x68]
a_12c799:
    mov rax, qword ptr [rsp + 0x60]
a_12c79e:
    mov rbx, qword ptr [rsp + 0x70]
a_12c7a3:
    .byte 0x0f, 0x86
    .long a_12ca56 - . - 4
a_12c7a9:
    dec edx
a_12c7ab:
    .byte 0x74
    .byte (a_12c7ba - . - 1) & 0xff
a_12c7ad:
    mov dword ptr [r15 + 0x1c], 0xa
a_12c7b5:
    .byte 0xe9
    .long a_12c686 - . - 4
a_12c7ba:
    mov edx, 0xffffffff
a_12c7bf:
    cmp rcx, rdx
a_12c7c2:
    .byte 0x76
    .byte (a_12c7d1 - . - 1) & 0xff
a_12c7c4:
    mov dword ptr [r15 + 0x1c], 2
a_12c7cc:
    .byte 0xe9
    .long a_12c686 - . - 4
a_12c7d1:
    cmp rax, rdx
a_12c7d4:
    mov dword ptr [r15 + 0x10], ecx
a_12c7d8:
    .byte 0x77
    .byte (a_12c7c4 - . - 1) & 0xff
a_12c7da:
    cmp rbx, rdx
a_12c7dd:
    .byte 0x76
    .byte (a_12c7ec - . - 1) & 0xff
a_12c7df:
    mov dword ptr [r15 + 0x1c], 0xf
a_12c7e7:
    .byte 0xe9
    .long a_12c686 - . - 4
a_12c7ec:
    mov esi, dword ptr [rsp + 0x58]
a_12c7f0:
    mov edx, dword ptr [rsp + 0x5c]
a_12c7f4:
    mov rbp, qword ptr [rsp + 0x78]
a_12c7f9:
    mov dword ptr [rsp + 0x10], esi
a_12c7fd:
    mov ecx, dword ptr [r15 + 0x10]
a_12c801:
    cmp ecx, eax
a_12c803:
    .byte 0x75
    .byte (a_12c7ad - . - 1) & 0xff
a_12c805:
    mov eax, dword ptr [rsp + 0x10]
a_12c809:
    or eax, edx
a_12c80b:
    .byte 0x74
    .byte (a_12c818 - . - 1) & 0xff
a_12c80d:
    cmp dword ptr [rsp + 0x10], 1
a_12c812:
    .byte 0x75
    .byte (a_12c7ad - . - 1) & 0xff
a_12c814:
    dec edx
a_12c816:
    .byte 0x75
    .byte (a_12c7ad - . - 1) & 0xff
a_12c818:
    mov eax, ecx
a_12c81a:
    mov r12d, ebx
a_12c81d:
    imul rax, rax, 0x2e
a_12c821:
    cmp r12, rax
a_12c824:
    .byte 0x0f, 0x82
    .long a_12ca56 - . - 4
a_12c82a:
    lea rax, [r12 + rbp]
a_12c82e:
    cmp rax, qword ptr [r15]
a_12c831:
    .byte 0x0f, 0x87
    .long a_12ca56 - . - 4
a_12c837:
    and r13d, 0x800
a_12c83e:
    test ecx, ecx
a_12c840:
    mov dword ptr [rsp + 0x28], r13d
a_12c845:
    mov qword ptr [r15 + 8], rbp
a_12c849:
    .byte 0x75
    .byte (a_12c85b - . - 1) & 0xff
a_12c84b:
    cmp dword ptr [rsp + 0x28], 0
a_12c850:
    .byte 0x0f, 0x85
    .long a_12cb8e - . - 4
a_12c856:
    .byte 0xe9
    .long a_12cb1e - . - 4
a_12c85b:
    cmp r12, qword ptr [r14 + 0x10]
a_12c85f:
    .byte 0x77
    .byte (a_12c875 - . - 1) & 0xff
a_12c861:
    mov qword ptr [r14 + 8], r12
a_12c865:
    mov r14, qword ptr [r15 + 0x68]
a_12c869:
    mov r13d, dword ptr [r15 + 0x10]
a_12c86d:
    cmp r13, qword ptr [r14 + 0x30]
a_12c871:
    .byte 0x76
    .byte (a_12c8a0 - . - 1) & 0xff
a_12c873:
    .byte 0xeb
    .byte (a_12c88b - . - 1) & 0xff
a_12c875:
    xor ecx, ecx
a_12c877:
    mov rdx, r12
a_12c87a:
    mov rsi, r14
a_12c87d:
    mov rdi, r15
a_12c880:
    call a_12b8c7
a_12c885:
    test eax, eax
a_12c887:
    .byte 0x75
    .byte (a_12c861 - . - 1) & 0xff
a_12c889:
    .byte 0xeb
    .byte (a_12c8ce - . - 1) & 0xff
a_12c88b:
    xor ecx, ecx
a_12c88d:
    lea rsi, [r14 + 0x20]
a_12c891:
    mov rdx, r13
a_12c894:
    mov rdi, r15
a_12c897:
    call a_12b8c7
a_12c89c:
    test eax, eax
a_12c89e:
    .byte 0x74
    .byte (a_12c8ce - . - 1) & 0xff
a_12c8a0:
    cmp dword ptr [rsp + 0x28], 0
a_12c8a5:
    mov qword ptr [r14 + 0x28], r13
a_12c8a9:
    mov r14, qword ptr [r15 + 0x68]
a_12c8ad:
    .byte 0x75
    .byte (a_12c8df - . - 1) & 0xff
a_12c8af:
    mov r13d, dword ptr [r15 + 0x10]
a_12c8b3:
    cmp r13, qword ptr [r14 + 0x50]
a_12c8b7:
    .byte 0x76
    .byte (a_12c8db - . - 1) & 0xff
a_12c8b9:
    xor ecx, ecx
a_12c8bb:
    lea rsi, [r14 + 0x40]
a_12c8bf:
    mov rdx, r13
a_12c8c2:
    mov rdi, r15
a_12c8c5:
    call a_12b8c7
a_12c8ca:
    test eax, eax
a_12c8cc:
    .byte 0x75
    .byte (a_12c8db - . - 1) & 0xff
a_12c8ce:
    mov dword ptr [r15 + 0x1c], 0x10
a_12c8d6:
    .byte 0xe9
    .long a_12c686 - . - 4
a_12c8db:
    mov qword ptr [r14 + 0x48], r13
a_12c8df:
    mov rax, qword ptr [r15 + 0x68]
a_12c8e3:
    mov rcx, r12
a_12c8e6:
    mov rdi, qword ptr [r15 + 0x60]
a_12c8ea:
    mov rsi, rbp
a_12c8ed:
    mov rdx, qword ptr [rax]
a_12c8f0:
    call qword ptr [r15 + 0x48]
a_12c8f4:
    cmp r12, rax
a_12c8f7:
    .byte 0x0f, 0x85
    .long a_12ca2e - . - 4
a_12c8fd:
    mov rax, qword ptr [r15 + 0x68]
a_12c901:
    mov dword ptr [rsp + 0x18], 0
a_12c909:
    mov r14, qword ptr [rax]
a_12c90c:
    .byte 0xeb
    .byte (a_12c934 - . - 1) & 0xff
a_12c90e:
    movzx edx, word ptr [r14 + 0x1c]
a_12c913:
    movzx eax, word ptr [r14 + 0x1e]
a_12c918:
    lea eax, [rdx + rax + 0x2e]
a_12c91c:
    movzx edx, word ptr [r14 + 0x20]
a_12c921:
    add eax, edx
a_12c923:
    cmp ebx, eax
a_12c925:
    .byte 0x0f, 0x82
    .long a_12ca56 - . - 4
a_12c92b:
    inc dword ptr [rsp + 0x18]
a_12c92f:
    sub ebx, eax
a_12c931:
    add r14, rax
a_12c934:
    mov eax, dword ptr [rsp + 0x18]
a_12c938:
    cmp dword ptr [r15 + 0x10], eax
a_12c93c:
    .byte 0x0f, 0x86
    .long a_12c84b - . - 4
a_12c942:
    cmp ebx, 0x2d
a_12c945:
    .byte 0x0f, 0x86
    .long a_12ca56 - . - 4
a_12c94b:
    cmp dword ptr [r14], 0x2014b50
a_12c952:
    .byte 0x0f, 0x85
    .long a_12ca56 - . - 4
a_12c958:
    mov rax, qword ptr [r15 + 0x68]
a_12c95c:
    mov rsi, r14
a_12c95f:
    mov edx, dword ptr [rsp + 0x18]
a_12c963:
    sub rsi, qword ptr [rax]
a_12c966:
    mov rcx, qword ptr [rax + 0x20]
a_12c96a:
    cmp dword ptr [rsp + 0x28], 0
a_12c96f:
    mov dword ptr [rcx + rdx*4], esi
a_12c972:
    .byte 0x75
    .byte (a_12c97f - . - 1) & 0xff
a_12c974:
    mov rcx, qword ptr [rax + 0x40]
a_12c978:
    mov esi, dword ptr [rsp + 0x18]
a_12c97c:
    mov dword ptr [rcx + rdx*4], esi
a_12c97f:
    mov esi, dword ptr [r14 + 0x18]
a_12c983:
    movzx r11d, word ptr [r14 + 0x1e]
a_12c988:
    cmp dword ptr [rax + 0x68], 0
a_12c98c:
    mov r12d, dword ptr [r14 + 0x14]
a_12c990:
    mov qword ptr [rsp + 8], rsi
a_12c995:
    mov ecx, dword ptr [r14 + 0x2a]
a_12c999:
    mov dx, word ptr [r14 + 0x1c]
a_12c99e:
    mov r13, r11
a_12c9a1:
    .byte 0x0f, 0x85
    .long a_12caa0 - . - 4
a_12c9a7:
    test r11d, r11d
a_12c9aa:
    .byte 0x0f, 0x84
    .long a_12caa0 - . - 4
a_12c9b0:
    cmp r12, rsi
a_12c9b3:
    mov rax, rsi
a_12c9b6:
    cmovae rax, r12
a_12c9ba:
    mov esi, 0xffffffff
a_12c9bf:
    cmp rax, rcx
a_12c9c2:
    cmovb rax, rcx
a_12c9c6:
    cmp rax, rsi
a_12c9c9:
    .byte 0x0f, 0x85
    .long a_12caa0 - . - 4
a_12c9cf:
    movzx r9d, dx
a_12c9d3:
    mov dword ptr [rsp + 0x20], edx
a_12c9d7:
    lea eax, [r11 + r9 + 0x2e]
a_12c9dc:
    cmp eax, ebx
a_12c9de:
    .byte 0x76
    .byte (a_12ca3b - . - 1) & 0xff
a_12c9e0:
    mov dword ptr [rsp + 0x2c], r11d
a_12c9e5:
    mov rdi, r11
a_12c9e8:
    call qword ptr [rip + d_18a698]
a_12c9ee:
    test rax, rax
a_12c9f1:
    .byte 0x0f, 0x84
    .long a_12c8ce - . - 4
a_12c9f7:
    mov edx, dword ptr [rsp + 0x20]
a_12c9fb:
    mov rcx, r13
a_12c9fe:
    mov rdi, qword ptr [r15 + 0x60]
a_12ca02:
    mov qword ptr [rsp + 0x20], rax
a_12ca07:
    movzx edx, dx
a_12ca0a:
    lea rsi, [rbp + rdx + 0x2e]
a_12ca0f:
    mov rdx, rax
a_12ca12:
    call qword ptr [r15 + 0x48]
a_12ca16:
    mov r9, qword ptr [rsp + 0x20]
a_12ca1b:
    cmp r13, rax
a_12ca1e:
    mov r11d, dword ptr [rsp + 0x2c]
a_12ca23:
    mov rdi, r9
a_12ca26:
    .byte 0x74
    .byte (a_12ca44 - . - 1) & 0xff
a_12ca28:
    call qword ptr [rip + d_18a690]
a_12ca2e:
    mov dword ptr [r15 + 0x1c], 0x14
a_12ca36:
    .byte 0xe9
    .long a_12c686 - . - 4
a_12ca3b:
    add r9d, 0x2e
a_12ca3f:
    xor edi, edi
a_12ca41:
    add r9, r14
a_12ca44:
    mov r13d, 0xfffffffc
a_12ca4a:
    cmp r11d, 3
a_12ca4e:
    .byte 0x77
    .byte (a_12ca63 - . - 1) & 0xff
a_12ca50:
    call qword ptr [rip + d_18a690]
a_12ca56:
    mov dword ptr [r15 + 0x1c], 9
a_12ca5e:
    .byte 0xe9
    .long a_12c686 - . - 4
a_12ca63:
    movzx eax, word ptr [r9 + 2]
a_12ca68:
    mov si, word ptr [r9]
a_12ca6c:
    lea ecx, [rax + 4]
a_12ca6f:
    cmp r11d, ecx
a_12ca72:
    .byte 0x72
    .byte (a_12ca50 - . - 1) & 0xff
a_12ca74:
    dec si
a_12ca77:
    .byte 0x75
    .byte (a_12ca8d - . - 1) & 0xff
a_12ca79:
    mov rax, qword ptr [r15 + 0x68]
a_12ca7d:
    movabs rsi, 0x100000001
a_12ca87:
    mov qword ptr [rax + 0x64], rsi
a_12ca8b:
    .byte 0xeb
    .byte (a_12ca9a - . - 1) & 0xff
a_12ca8d:
    mov edx, r13d
a_12ca90:
    add r9, rcx
a_12ca93:
    sub edx, eax
a_12ca95:
    add r11d, edx
a_12ca98:
    .byte 0x75
    .byte (a_12ca4a - . - 1) & 0xff
a_12ca9a:
    call qword ptr [rip + d_18a690]
a_12caa0:
    mov eax, 0xffffffff
a_12caa5:
    cmp r12, rax
a_12caa8:
    .byte 0x74
    .byte (a_12cacc - . - 1) & 0xff
a_12caaa:
    cmp qword ptr [rsp + 8], rax
a_12caaf:
    .byte 0x74
    .byte (a_12cacc - . - 1) & 0xff
a_12cab1:
    cmp dword ptr [r14 + 0xa], 0
a_12cab6:
    .byte 0x75
    .byte (a_12cabf - . - 1) & 0xff
a_12cab8:
    cmp r12, qword ptr [rsp + 8]
a_12cabd:
    .byte 0x75
    .byte (a_12ca56 - . - 1) & 0xff
a_12cabf:
    cmp qword ptr [rsp + 8], 0
a_12cac5:
    .byte 0x74
    .byte (a_12cacc - . - 1) & 0xff
a_12cac7:
    test r12, r12
a_12caca:
    .byte 0x74
    .byte (a_12ca56 - . - 1) & 0xff
a_12cacc:
    movzx eax, word ptr [r14 + 0x22]
a_12cad1:
    cmp eax, 0xffff
a_12cad6:
    .byte 0x0f, 0x84
    .long a_12c7ad - . - 4
a_12cadc:
    cmp dword ptr [rsp + 0x10], eax
a_12cae0:
    .byte 0x74
    .byte (a_12caea - . - 1) & 0xff
a_12cae2:
    dec eax
a_12cae4:
    .byte 0x0f, 0x85
    .long a_12c7ad - . - 4
a_12caea:
    mov eax, 0xffffffff
a_12caef:
    cmp r12, rax
a_12caf2:
    .byte 0x74
    .byte (a_12cb06 - . - 1) & 0xff
a_12caf4:
    mov eax, dword ptr [r14 + 0x2a]
a_12caf8:
    lea rax, [r12 + rax + 0x1e]
a_12cafd:
    cmp rax, qword ptr [r15]
a_12cb00:
    .byte 0x0f, 0x87
    .long a_12ca56 - . - 4
a_12cb06:
    test byte ptr [r14 + 9], 0x20
a_12cb0b:
    .byte 0x0f, 0x84
    .long a_12c90e - . - 4
a_12cb11:
    mov dword ptr [r15 + 0x1c], 5
a_12cb19:
    .byte 0xe9
    .long a_12c686 - . - 4
a_12cb1e:
    mov r9d, dword ptr [r15 + 0x10]
a_12cb22:
    cmp r9d, 1
a_12cb26:
    .byte 0x76
    .byte (a_12cb8e - . - 1) & 0xff
a_12cb28:
    mov r15, qword ptr [r15 + 0x68]
a_12cb2c:
    lea edx, [r9 - 2]
a_12cb30:
    shr edx, 1
a_12cb32:
    mov ebx, edx
a_12cb34:
    mov qword ptr [rsp + 8], rbx
a_12cb39:
    mov ebx, r9d
a_12cb3c:
    mov rax, qword ptr [r15 + 0x40]
a_12cb40:
    mov qword ptr [rsp + 0x10], rbx
a_12cb45:
    mov rbp, qword ptr [rsp + 8]
a_12cb4a:
    lea rdi, [rbp + rbp]
a_12cb4f:
    lea rsi, [rdi + 1]
a_12cb53:
    cmp rsi, qword ptr [rsp + 0x10]
a_12cb58:
    .byte 0x72
    .byte (a_12cb98 - . - 1) & 0xff
a_12cb5a:
    dec qword ptr [rsp + 8]
a_12cb5f:
    cmp qword ptr [rsp + 8], -1
a_12cb65:
    .byte 0x75
    .byte (a_12cb45 - . - 1) & 0xff
a_12cb67:
    lea edi, [r9 - 1]
a_12cb6b:
    mov edx, dword ptr [rax + rdi*4]
a_12cb6e:
    xor r10d, r10d
a_12cb71:
    mov ecx, dword ptr [rax]
a_12cb73:
    mov dword ptr [rax + rdi*4], ecx
a_12cb76:
    mov dword ptr [rax], edx
a_12cb78:
    lea rcx, [r10 + r10]
a_12cb7c:
    lea rbp, [rcx + 1]
a_12cb80:
    cmp rdi, rbp
a_12cb83:
    .byte 0x0f, 0x87
    .long a_12ccde - . - 4
a_12cb89:
    dec rdi
a_12cb8c:
    .byte 0x75
    .byte (a_12cb6b - . - 1) & 0xff
a_12cb8e:
    mov eax, 1
a_12cb93:
    .byte 0xe9
    .long a_12ce25 - . - 4
a_12cb98:
    mov rcx, qword ptr [r15 + 0x20]
a_12cb9c:
    lea r11, [rdi + 2]
a_12cba0:
    mov edx, dword ptr [rax + rsi*4]
a_12cba3:
    xor edi, edi
a_12cba5:
    mov r10, qword ptr [r15]
a_12cba8:
    lea r8, [rsi*4]
a_12cbb0:
    mov edx, dword ptr [rcx + rdx*4]
a_12cbb3:
    add rdx, r10
a_12cbb6:
    cmp qword ptr [rsp + 0x10], r11
a_12cbbb:
    movzx ebx, word ptr [rdx + 0x1c]
a_12cbbf:
    .byte 0x76
    .byte (a_12cc36 - . - 1) & 0xff
a_12cbc1:
    mov edi, dword ptr [rax + r8 + 4]
a_12cbc6:
    add rdx, 0x2e
a_12cbca:
    mov r8d, ebx
a_12cbcd:
    mov edi, dword ptr [rcx + rdi*4]
a_12cbd0:
    add rdi, r10
a_12cbd3:
    movzx r12d, word ptr [rdi + 0x1c]
a_12cbd8:
    add rdi, 0x2e
a_12cbdc:
    cmp r12d, ebx
a_12cbdf:
    cmovbe r8, r12
a_12cbe3:
    xor r11d, r11d
a_12cbe6:
    lea r14, [rdx + r8]
a_12cbea:
    xor r8d, r8d
a_12cbed:
    cmp r14, rdx
a_12cbf0:
    .byte 0x76
    .byte (a_12cc21 - . - 1) & 0xff
a_12cbf2:
    mov r8b, byte ptr [rdx]
a_12cbf5:
    lea r11d, [r8 - 0x41]
a_12cbf9:
    cmp r11b, 0x19
a_12cbfd:
    .byte 0x77
    .byte (a_12cc03 - . - 1) & 0xff
a_12cbff:
    add r8d, 0x20
a_12cc03:
    mov r11b, byte ptr [rdi]
a_12cc06:
    lea r13d, [r11 - 0x41]
a_12cc0a:
    cmp r13b, 0x19
a_12cc0e:
    .byte 0x77
    .byte (a_12cc14 - . - 1) & 0xff
a_12cc10:
    add r11d, 0x20
a_12cc14:
    cmp r8b, r11b
a_12cc17:
    .byte 0x75
    .byte (a_12cc28 - . - 1) & 0xff
a_12cc19:
    inc rdx
a_12cc1c:
    inc rdi
a_12cc1f:
    .byte 0xeb
    .byte (a_12cbed - . - 1) & 0xff
a_12cc21:
    .byte 0x75
    .byte (a_12cc28 - . - 1) & 0xff
a_12cc23:
    cmp r12d, ebx
a_12cc26:
    .byte 0xeb
    .byte (a_12cc2b - . - 1) & 0xff
a_12cc28:
    cmp r11b, r8b
a_12cc2b:
    seta dil
a_12cc2f:
    movzx edi, dil
a_12cc33:
    and edi, 1
a_12cc36:
    movzx edi, dil
a_12cc3a:
    lea r12, [rax + rbp*4]
a_12cc3e:
    add rsi, rdi
a_12cc41:
    mov edx, dword ptr [r12]
a_12cc45:
    lea rbx, [rax + rsi*4]
a_12cc49:
    mov edi, dword ptr [rbx]
a_12cc4b:
    mov rbp, rdx
a_12cc4e:
    mov edx, dword ptr [rcx + rdx*4]
a_12cc51:
    mov ecx, dword ptr [rcx + rdi*4]
a_12cc54:
    mov r13, rdi
a_12cc57:
    add rdx, r10
a_12cc5a:
    movzx r11d, word ptr [rdx + 0x1c]
a_12cc5f:
    add rdx, 0x2e
a_12cc63:
    add rcx, r10
a_12cc66:
    movzx r10d, word ptr [rcx + 0x1c]
a_12cc6b:
    add rcx, 0x2e
a_12cc6f:
    mov edi, r10d
a_12cc72:
    cmp r11d, r10d
a_12cc75:
    cmovbe rdi, r11
a_12cc79:
    xor r8d, r8d
a_12cc7c:
    add rdi, rdx
a_12cc7f:
    mov qword ptr [rsp + 0x18], rdi
a_12cc84:
    xor edi, edi
a_12cc86:
    cmp qword ptr [rsp + 0x18], rdx
a_12cc8b:
    .byte 0x76
    .byte (a_12ccbb - . - 1) & 0xff
a_12cc8d:
    mov dil, byte ptr [rdx]
a_12cc90:
    lea r8d, [rdi - 0x41]
a_12cc94:
    cmp r8b, 0x19
a_12cc98:
    .byte 0x77
    .byte (a_12cc9d - . - 1) & 0xff
a_12cc9a:
    add edi, 0x20
a_12cc9d:
    mov r8b, byte ptr [rcx]
a_12cca0:
    lea r14d, [r8 - 0x41]
a_12cca4:
    cmp r14b, 0x19
a_12cca8:
    .byte 0x77
    .byte (a_12ccae - . - 1) & 0xff
a_12ccaa:
    add r8d, 0x20
a_12ccae:
    cmp dil, r8b
a_12ccb1:
    .byte 0x75
    .byte (a_12ccc7 - . - 1) & 0xff
a_12ccb3:
    inc rdx
a_12ccb6:
    inc rcx
a_12ccb9:
    .byte 0xeb
    .byte (a_12cc86 - . - 1) & 0xff
a_12ccbb:
    .byte 0x75
    .byte (a_12ccc7 - . - 1) & 0xff
a_12ccbd:
    cmp r11d, r10d
a_12ccc0:
    .byte 0x72
    .byte (a_12ccd0 - . - 1) & 0xff
a_12ccc2:
    .byte 0xe9
    .long a_12cb5a - . - 4
a_12ccc7:
    cmp r8b, dil
a_12ccca:
    .byte 0x0f, 0x86
    .long a_12cb5a - . - 4
a_12ccd0:
    mov dword ptr [r12], r13d
a_12ccd4:
    mov dword ptr [rbx], ebp
a_12ccd6:
    mov rbp, rsi
a_12ccd9:
    .byte 0xe9
    .long a_12cb4a - . - 4
a_12ccde:
    mov rsi, qword ptr [r15 + 0x20]
a_12cce2:
    lea r9, [rcx + 2]
a_12cce6:
    mov edx, dword ptr [rax + rbp*4]
a_12cce9:
    xor ecx, ecx
a_12cceb:
    mov r8, qword ptr [r15]
a_12ccee:
    lea r11, [rbp*4]
a_12ccf6:
    mov edx, dword ptr [rsi + rdx*4]
a_12ccf9:
    add rdx, r8
a_12ccfc:
    cmp rdi, r9
a_12ccff:
    movzx r12d, word ptr [rdx + 0x1c]
a_12cd04:
    .byte 0x76
    .byte (a_12cd78 - . - 1) & 0xff
a_12cd06:
    mov ecx, dword ptr [rax + r11 + 4]
a_12cd0b:
    add rdx, 0x2e
a_12cd0f:
    mov ebx, r12d
a_12cd12:
    mov ecx, dword ptr [rsi + rcx*4]
a_12cd15:
    add rcx, r8
a_12cd18:
    movzx r13d, word ptr [rcx + 0x1c]
a_12cd1d:
    add rcx, 0x2e
a_12cd21:
    cmp r13d, r12d
a_12cd24:
    cmovbe rbx, r13
a_12cd28:
    xor r11d, r11d
a_12cd2b:
    add rbx, rdx
a_12cd2e:
    xor r9d, r9d
a_12cd31:
    cmp rbx, rdx
a_12cd34:
    .byte 0x76
    .byte (a_12cd65 - . - 1) & 0xff
a_12cd36:
    mov r9b, byte ptr [rdx]
a_12cd39:
    lea r11d, [r9 - 0x41]
a_12cd3d:
    cmp r11b, 0x19
a_12cd41:
    .byte 0x77
    .byte (a_12cd47 - . - 1) & 0xff
a_12cd43:
    add r9d, 0x20
a_12cd47:
    mov r11b, byte ptr [rcx]
a_12cd4a:
    lea r14d, [r11 - 0x41]
a_12cd4e:
    cmp r14b, 0x19
a_12cd52:
    .byte 0x77
    .byte (a_12cd58 - . - 1) & 0xff
a_12cd54:
    add r11d, 0x20
a_12cd58:
    cmp r9b, r11b
a_12cd5b:
    .byte 0x75
    .byte (a_12cd6c - . - 1) & 0xff
a_12cd5d:
    inc rdx
a_12cd60:
    inc rcx
a_12cd63:
    .byte 0xeb
    .byte (a_12cd31 - . - 1) & 0xff
a_12cd65:
    .byte 0x75
    .byte (a_12cd6c - . - 1) & 0xff
a_12cd67:
    cmp r13d, r12d
a_12cd6a:
    .byte 0xeb
    .byte (a_12cd6f - . - 1) & 0xff
a_12cd6c:
    cmp r11b, r9b
a_12cd6f:
    seta cl
a_12cd72:
    movzx ecx, cl
a_12cd75:
    and ecx, 1
a_12cd78:
    movzx edx, cl
a_12cd7b:
    lea r13, [rax + r10*4]
a_12cd7f:
    add rdx, rbp
a_12cd82:
    mov ecx, dword ptr [r13]
a_12cd86:
    lea rbp, [rax + rdx*4]
a_12cd8a:
    mov r9d, dword ptr [rbp]
a_12cd8e:
    mov r12, rcx
a_12cd91:
    mov ecx, dword ptr [rsi + rcx*4]
a_12cd94:
    mov esi, dword ptr [rsi + r9*4]
a_12cd98:
    mov r14, r9
a_12cd9b:
    add rcx, r8
a_12cd9e:
    movzx ebx, word ptr [rcx + 0x1c]
a_12cda2:
    add rcx, 0x2e
a_12cda6:
    add rsi, r8
a_12cda9:
    movzx r11d, word ptr [rsi + 0x1c]
a_12cdae:
    add rsi, 0x2e
a_12cdb2:
    mov r10d, r11d
a_12cdb5:
    cmp ebx, r11d
a_12cdb8:
    cmovbe r10, rbx
a_12cdbc:
    xor r9d, r9d
a_12cdbf:
    add r10, rcx
a_12cdc2:
    xor r8d, r8d
a_12cdc5:
    mov qword ptr [rsp + 8], r10
a_12cdca:
    cmp qword ptr [rsp + 8], rcx
a_12cdcf:
    .byte 0x76
    .byte (a_12ce00 - . - 1) & 0xff
a_12cdd1:
    mov r8b, byte ptr [rcx]
a_12cdd4:
    lea r9d, [r8 - 0x41]
a_12cdd8:
    cmp r9b, 0x19
a_12cddc:
    .byte 0x77
    .byte (a_12cde2 - . - 1) & 0xff
a_12cdde:
    add r8d, 0x20
a_12cde2:
    mov r9b, byte ptr [rsi]
a_12cde5:
    lea r10d, [r9 - 0x41]
a_12cde9:
    cmp r10b, 0x19
a_12cded:
    .byte 0x77
    .byte (a_12cdf3 - . - 1) & 0xff
a_12cdef:
    add r9d, 0x20
a_12cdf3:
    cmp r8b, r9b
a_12cdf6:
    .byte 0x75
    .byte (a_12ce0c - . - 1) & 0xff
a_12cdf8:
    inc rcx
a_12cdfb:
    inc rsi
a_12cdfe:
    .byte 0xeb
    .byte (a_12cdca - . - 1) & 0xff
a_12ce00:
    .byte 0x75
    .byte (a_12ce0c - . - 1) & 0xff
a_12ce02:
    cmp ebx, r11d
a_12ce05:
    .byte 0x72
    .byte (a_12ce15 - . - 1) & 0xff
a_12ce07:
    .byte 0xe9
    .long a_12cb89 - . - 4
a_12ce0c:
    cmp r9b, r8b
a_12ce0f:
    .byte 0x0f, 0x86
    .long a_12cb89 - . - 4
a_12ce15:
    mov dword ptr [r13], r14d
a_12ce19:
    mov r10, rdx
a_12ce1c:
    mov dword ptr [rbp], r12d
a_12ce20:
    .byte 0xe9
    .long a_12cb78 - . - 4
a_12ce25:
    add rsp, 0x1088
a_12ce2c:
    pop rbx
a_12ce2d:
    pop rbp
a_12ce2e:
    pop r12
a_12ce30:
    pop r13
a_12ce32:
    pop r14
a_12ce34:
    pop r15
a_12ce36:
    ret
