/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1165e4, "ax"
    .globl f_cheat_gold_hen_cheats_mc4
f_cheat_gold_hen_cheats_mc4:
    .globl a_1165e4
a_1165e4:
    endbr64
a_1165e8:
    push r15
a_1165ea:
    push r14
a_1165ec:
    push r13
a_1165ee:
    push r12
a_1165f0:
    push rbp
a_1165f1:
    push rbx
a_1165f2:
    sub rsp, 0x378
a_1165f9:
    movzx ecx, byte ptr [rip + d_18a2a0]
a_116600:
    lea rbp, [rsp + 0x170]
a_116608:
    mov rsi, rdi
a_11660b:
    imul rax, rcx, 0xa0
a_116612:
    mov dword ptr [rsp + 0x40], ecx
a_116616:
    lea rcx, [rip + d_189d48]
a_11661d:
    lea r13, [rcx + rax + 0x5c]
a_116622:
    mov rdi, r13
a_116625:
    call qword ptr [rip + d_18a620]
a_11662b:
    mov rcx, r13
a_11662e:
    lea rdx, [rip + d_184f48]
a_116635:
    lea rsi, [rip + d_185051]
a_11663c:
    mov rdi, rbp
a_11663f:
    xor eax, eax
a_116641:
    call qword ptr [rip + d_18a670]
a_116647:
    lea rdx, [rsp + 0x80]
a_11664f:
    lea rsi, [rsp + 0x78]
a_116654:
    mov ecx, 0x40
a_116659:
    mov rdi, rbp
a_11665c:
    call a_127b39
a_116661:
    test eax, eax
a_116663:
    .byte 0x74
    .byte (a_11666c - . - 1) & 0xff
a_116665:
    xor eax, eax
a_116667:
    .byte 0xe9
    .long a_116eb0 - . - 4
a_11666c:
    mov rdi, qword ptr [rsp + 0x80]
a_116674:
    mov qword ptr [rsp + 0x88], rdi
a_11667c:
    call qword ptr [rip + d_18a698]
a_116682:
    mov rsi, qword ptr [rsp + 0x80]
a_11668a:
    lea rcx, [rsp + 0x88]
a_116692:
    mov rdi, qword ptr [rsp + 0x78]
a_116697:
    mov rdx, rax
a_11669a:
    mov r14, rax
a_11669d:
    call a_127937
a_1166a2:
    mov rdi, qword ptr [rsp + 0x78]
a_1166a7:
    call qword ptr [rip + d_18a690]
a_1166ad:
    mov r13, qword ptr [rsp + 0x88]
a_1166b5:
    mov rax, r13
a_1166b8:
    and eax, 0xf
a_1166bb:
    .byte 0x74
    .byte (a_1166c4 - . - 1) & 0xff
a_1166bd:
    add r13, 0x10
a_1166c1:
    sub r13, rax
a_1166c4:
    lea r15, [r13 + 1]
a_1166c8:
    mov ebx, 4
a_1166cd:
    mov rdi, r15
a_1166d0:
    call qword ptr [rip + d_18a698]
a_1166d6:
    mov rdx, r15
a_1166d9:
    xor esi, esi
a_1166db:
    mov rbp, rax
a_1166de:
    mov rdi, rax
a_1166e1:
    call qword ptr [rip + d_18a650]
a_1166e7:
    mov rdx, qword ptr [rsp + 0x88]
a_1166ef:
    mov rsi, r14
a_1166f2:
    mov rdi, rbp
a_1166f5:
    call qword ptr [rip + d_18a658]
a_1166fb:
    mov rdi, r14
a_1166fe:
    lea r15, [rsp + 0xa0]
a_116706:
    call qword ptr [rip + d_18a690]
a_11670c:
    lea rdi, [rsp + 0xa0]
a_116714:
    lea rsi, [rip + d_185125]
a_11671b:
    mov ecx, 8
a_116720:
    movabs rax, 0x54935cf46cb815aa
a_11672a:
    .byte 0xf3, 0xa5
a_11672c:
    mov qword ptr [rsp + 0x90], rax
a_116734:
    movabs rax, 0x24095c883f12586f
a_11673e:
    mov qword ptr [rsp + 0x98], rax
a_116746:
    mov r14, r15
a_116749:
    mov esi, ebx
a_11674b:
    inc ebx
a_11674d:
    mov edi, ebx
a_11674f:
    and esi, 7
a_116752:
    and edi, 7
a_116755:
    xor dil, byte ptr [r15]
a_116758:
    inc r15
a_11675b:
    movzx edi, dil
a_11675f:
    call a_1280d4
a_116764:
    mov byte ptr [r15 - 1], al
a_116768:
    cmp ebx, 0x24
a_11676b:
    .byte 0x75
    .byte (a_116749 - . - 1) & 0xff
a_11676d:
    lea r12, [rsp + 0x90]
a_116775:
    mov ebx, 5
a_11677a:
    mov r15, r12
a_11677d:
    lea edi, [rbx - 1]
a_116780:
    mov esi, ebx
a_116782:
    and edi, 7
a_116785:
    xor dil, byte ptr [r12]
a_116789:
    and esi, 7
a_11678c:
    inc ebx
a_11678e:
    inc r12
a_116791:
    movzx edi, dil
a_116795:
    call a_1280f2
a_11679a:
    mov byte ptr [r12 - 1], al
a_11679f:
    cmp ebx, 0x15
a_1167a2:
    .byte 0x75
    .byte (a_11677d - . - 1) & 0xff
a_1167a4:
    lea r12, [rsp + 0x270]
a_1167ac:
    mov rdx, r15
a_1167af:
    mov rsi, r14
a_1167b2:
    mov rdi, r12
a_1167b5:
    call a_128f2f
a_1167ba:
    mov rdx, r13
a_1167bd:
    mov rsi, rbp
a_1167c0:
    mov rdi, r12
a_1167c3:
    lea r13, [rip + d_1850a6]
a_1167ca:
    call a_128ff3
a_1167cf:
    lea rdx, [rip + d_185092]
a_1167d6:
    lea rsi, [rip + d_185094]
a_1167dd:
    mov rdi, rbp
a_1167e0:
    call a_127ef8
a_1167e5:
    lea rdx, [rip + d_18510e]
a_1167ec:
    lea rsi, [rip + d_185099]
a_1167f3:
    mov rdi, rbp
a_1167f6:
    call a_127ef8
a_1167fb:
    mov rdx, r13
a_1167fe:
    lea rsi, [rip + d_18509e]
a_116805:
    mov rdi, rbp
a_116808:
    call a_127ef8
a_11680d:
    lea rdx, [rip + d_1850a5]
a_116814:
    lea rsi, [rip + d_1850a8]
a_11681b:
    mov rdi, rbp
a_11681e:
    call a_127ef8
a_116823:
    mov rdx, r13
a_116826:
    lea rsi, [rip + d_1850a9]
a_11682d:
    mov rdi, rbp
a_116830:
    call a_127ef8
a_116835:
    lea rdx, [rip + d_1850ad]
a_11683c:
    lea rsi, [rip + d_1850ac]
a_116843:
    mov rdi, rbp
a_116846:
    call a_127ef8
a_11684b:
    mov rdi, rbp
a_11684e:
    call qword ptr [rip + d_18a628]
a_116854:
    mov qword ptr [rsp + 0x88], rax
a_11685c:
    lea rcx, [rax - 0xa]
a_116860:
    cmp byte ptr [rbp + rax], 0xfd
a_116865:
    lea rdx, [rbp + rax]
a_11686a:
    .byte 0x75
    .byte (a_116876 - . - 1) & 0xff
a_11686c:
    dec rax
a_11686f:
    cmp rcx, rax
a_116872:
    .byte 0x75
    .byte (a_116860 - . - 1) & 0xff
a_116874:
    .byte 0xeb
    .byte (a_116881 - . - 1) & 0xff
a_116876:
    mov qword ptr [rsp + 0x88], rax
a_11687e:
    mov byte ptr [rdx], 0
a_116881:
    mov rax, qword ptr [rsp + 0x88]
a_116889:
    movzx r9d, byte ptr [rbp + rax - 1]
a_11688f:
    test r9d, r9d
a_116892:
    mov esi, r9d
a_116895:
    .byte 0x74
    .byte (a_1168d7 - . - 1) & 0xff
a_116897:
    movzx r8d, r9b
a_11689b:
    cmp rax, r8
a_11689e:
    .byte 0x76
    .byte (a_1168d7 - . - 1) & 0xff
a_1168a0:
    lea rdi, [rbp + rax]
a_1168a5:
    xor ecx, ecx
a_1168a7:
    mov edx, 1
a_1168ac:
    xor r10d, r10d
a_1168af:
    inc ecx
a_1168b1:
    cmp r9d, ecx
a_1168b4:
    .byte 0x7e
    .byte (a_1168c3 - . - 1) & 0xff
a_1168b6:
    cmp sil, byte ptr [rdi - 2]
a_1168ba:
    cmovne edx, r10d
a_1168be:
    dec rdi
a_1168c1:
    .byte 0xeb
    .byte (a_1168af - . - 1) & 0xff
a_1168c3:
    dec edx
a_1168c5:
    .byte 0x75
    .byte (a_1168d7 - . - 1) & 0xff
a_1168c7:
    sub rax, r8
a_1168ca:
    mov qword ptr [rsp + 0x88], rax
a_1168d2:
    mov byte ptr [rbp + rax], 0
a_1168d7:
    mov rdx, qword ptr [rsp + 0x88]
a_1168df:
    test rdx, rdx
a_1168e2:
    .byte 0x74
    .byte (a_11690c - . - 1) & 0xff
a_1168e4:
    lea r13, [rip + d_18511a]
a_1168eb:
    mov rdi, rbp
a_1168ee:
    mov rsi, r13
a_1168f1:
    call a_127ddc
a_1168f6:
    test rax, rax
a_1168f9:
    mov rbx, rax
a_1168fc:
    .byte 0x74
    .byte (a_11690c - . - 1) & 0xff
a_1168fe:
    mov rdi, r13
a_116901:
    call qword ptr [rip + d_18a628]
a_116907:
    .byte 0xe9
    .long a_116a21 - . - 4
a_11690c:
    mov rdx, qword ptr [rsp + 0x88]
a_116914:
    test rdx, rdx
a_116917:
    .byte 0x0f, 0x84
    .long a_116a36 - . - 4
a_11691d:
    lea r15, [rip + d_1850fa]
a_116924:
    mov rdi, rbp
a_116927:
    mov rsi, r15
a_11692a:
    lea r14, [rip + d_185103]
a_116931:
    call a_127ddc
a_116936:
    mov rdx, qword ptr [rsp + 0x88]
a_11693e:
    mov rsi, r14
a_116941:
    mov rdi, rbp
a_116944:
    mov r13, rax
a_116947:
    call a_127ddc
a_11694c:
    test r13, r13
a_11694f:
    mov rbx, rax
a_116952:
    .byte 0x0f, 0x84
    .long a_116a36 - . - 4
a_116958:
    test rax, rax
a_11695b:
    .byte 0x0f, 0x84
    .long a_116a36 - . - 4
a_116961:
    cmp r13, rax
a_116964:
    .byte 0x73
    .byte (a_1169cf - . - 1) & 0xff
a_116966:
    mov rcx, qword ptr [rip + d_18a658]
a_11696d:
    lea r12, [rip + d_185110]
a_116974:
    mov rdi, r12
a_116977:
    mov qword ptr [rsp + 8], rcx
a_11697c:
    call qword ptr [rip + d_18a628]
a_116982:
    mov rdi, r14
a_116985:
    mov qword ptr [rsp], rax
a_116989:
    call qword ptr [rip + d_18a628]
a_11698f:
    mov rdx, qword ptr [rsp]
a_116993:
    mov rsi, r12
a_116996:
    mov rcx, qword ptr [rsp + 8]
a_11699b:
    lea rdi, [rbx + rax]
a_11699f:
    call rcx
a_1169a1:
    mov rdi, r14
a_1169a4:
    call qword ptr [rip + d_18a628]
a_1169aa:
    mov rdi, r12
a_1169ad:
    mov r14, rax
a_1169b0:
    call qword ptr [rip + d_18a628]
a_1169b6:
    add r14, rbx
a_1169b9:
    mov rdi, rbp
a_1169bc:
    mov byte ptr [r14 + rax], 0
a_1169c1:
    call qword ptr [rip + d_18a628]
a_1169c7:
    mov qword ptr [rsp + 0x88], rax
a_1169cf:
    cmp r13, rbx
a_1169d2:
    mov rax, qword ptr [rip + d_18a628]
a_1169d9:
    .byte 0x76
    .byte (a_116a36 - . - 1) & 0xff
a_1169db:
    lea r14, [rip + d_185119]
a_1169e2:
    mov rbx, qword ptr [rip + d_18a658]
a_1169e9:
    mov rdi, r14
a_1169ec:
    call rax
a_1169ee:
    mov rdi, r15
a_1169f1:
    mov qword ptr [rsp], rax
a_1169f5:
    call qword ptr [rip + d_18a628]
a_1169fb:
    mov rdx, qword ptr [rsp]
a_1169ff:
    mov rsi, r14
a_116a02:
    lea rdi, [r13 + rax]
a_116a07:
    call rbx
a_116a09:
    mov rdi, r15
a_116a0c:
    call qword ptr [rip + d_18a628]
a_116a12:
    mov rdi, r14
a_116a15:
    mov rbx, rax
a_116a18:
    call qword ptr [rip + d_18a628]
a_116a1e:
    add rbx, r13
a_116a21:
    mov byte ptr [rbx + rax], 0
a_116a25:
    mov rdi, rbp
a_116a28:
    call qword ptr [rip + d_18a628]
a_116a2e:
    mov qword ptr [rsp + 0x88], rax
a_116a36:
    mov rdi, rbp
a_116a39:
    call qword ptr [rip + d_18a628]
a_116a3f:
    mov rdi, rbp
a_116a42:
    movsxd rsi, eax
a_116a45:
    call a_12a19c
a_116a4a:
    test rax, rax
a_116a4d:
    mov qword ptr [rsp], rax
a_116a51:
    .byte 0x0f, 0x84
    .long a_116665 - . - 4
a_116a57:
    mov rdi, rax
a_116a5a:
    call a_129a47
a_116a5f:
    lea rsi, [rip + d_1850af]
a_116a66:
    mov rdi, rax
a_116a69:
    mov r13, rax
a_116a6c:
    call a_12a323
a_116a71:
    lea rsi, [rip + d_1850b5]
a_116a78:
    mov rdi, r13
a_116a7b:
    mov r14, rax
a_116a7e:
    call a_12a323
a_116a83:
    test rax, rax
a_116a86:
    .byte 0x0f, 0x84
    .long a_116665 - . - 4
a_116a8c:
    mov edi, 0x10
a_116a91:
    call a_11c085
a_116a96:
    test r14, r14
a_116a99:
    mov qword ptr [rax], 0
a_116aa0:
    mov rbx, rax
a_116aa3:
    mov qword ptr [rax + 8], 0
a_116aab:
    .byte 0x0f, 0x84
    .long a_116665 - . - 4
a_116ab1:
    mov rsi, r14
a_116ab4:
    mov rdi, rax
a_116ab7:
    call a_137eda
a_116abc:
    movsxd rax, dword ptr [rsp + 0x40]
a_116ac1:
    lea rcx, [rip + d_189d48]
a_116ac8:
    mov edi, 0x10
a_116acd:
    mov qword ptr [rsp + 0x38], rax
a_116ad2:
    imul rax, rax, 0xa0
a_116ad9:
    lea r12, [rcx + rax]
a_116add:
    mov qword ptr [r12 + 0xe8], rbx
a_116ae5:
    call a_11c085
a_116aea:
    mov dword ptr [r12 + 0xf0], 0
a_116af6:
    mov rdi, r13
a_116af9:
    mov qword ptr [rax], 0
a_116b00:
    mov r15, rax
a_116b03:
    mov qword ptr [rax + 8], 0
a_116b0b:
    call a_129a61
a_116b10:
    mov qword ptr [rsp + 8], 0
a_116b19:
    mov dword ptr [rsp + 0x44], eax
a_116b1d:
    mov ecx, dword ptr [rsp + 8]
a_116b21:
    cmp dword ptr [rsp + 0x44], ecx
a_116b25:
    .byte 0x0f, 0x8e
    .long a_116e76 - . - 4
a_116b2b:
    mov rsi, qword ptr [rsp + 8]
a_116b30:
    mov rdi, r13
a_116b33:
    call a_129a78
a_116b38:
    mov rdi, rax
a_116b3b:
    mov rbx, rax
a_116b3e:
    call a_129a50
a_116b43:
    lea rsi, [rip + d_1851e9]
a_116b4a:
    mov rdx, qword ptr [rax + 8]
a_116b4e:
    mov r12, rax
a_116b51:
    mov rdi, qword ptr [rax]
a_116b54:
    call qword ptr [rip + d_18a630]
a_116b5a:
    test eax, eax
a_116b5c:
    .byte 0x75
    .byte (a_116b8d - . - 1) & 0xff
a_116b5e:
    lea rsi, [rip + d_188dc3]
a_116b65:
    mov rdi, rbx
a_116b68:
    call a_12a323
a_116b6d:
    lea rsi, [rip + d_1850bd]
a_116b74:
    mov rdi, rbx
a_116b77:
    mov qword ptr [rsp + 0x18], rax
a_116b7c:
    call a_12a323
a_116b81:
    mov byte ptr [rsp + 0x6e], 0
a_116b86:
    mov qword ptr [rsp + 0x20], rax
a_116b8b:
    .byte 0xeb
    .byte (a_116bd8 - . - 1) & 0xff
a_116b8d:
    mov rdx, qword ptr [r12 + 8]
a_116b92:
    lea rsi, [rip + d_1850c9]
a_116b99:
    mov rdi, qword ptr [r12]
a_116b9d:
    call qword ptr [rip + d_18a630]
a_116ba3:
    test eax, eax
a_116ba5:
    .byte 0x0f, 0x85
    .long a_116e6c - . - 4
a_116bab:
    lea rsi, [rip + d_188dc3]
a_116bb2:
    mov rdi, rbx
a_116bb5:
    call a_12a323
a_116bba:
    lea rsi, [rip + d_1850bd]
a_116bc1:
    mov rdi, rbx
a_116bc4:
    mov qword ptr [rsp + 0x18], rax
a_116bc9:
    call a_12a323
a_116bce:
    mov byte ptr [rsp + 0x6e], 1
a_116bd3:
    mov qword ptr [rsp + 0x20], rax
a_116bd8:
    mov edi, 0x10
a_116bdd:
    call a_11c085
a_116be2:
    mov rdi, rbx
a_116be5:
    mov qword ptr [rax], 0
a_116bec:
    mov r14, rax
a_116bef:
    mov qword ptr [rax + 8], 0
a_116bf7:
    call a_129a61
a_116bfc:
    mov qword ptr [rsp + 0x10], 0
a_116c05:
    mov dword ptr [rsp + 0x68], eax
a_116c09:
    mov ecx, dword ptr [rsp + 0x10]
a_116c0d:
    cmp dword ptr [rsp + 0x68], ecx
a_116c11:
    .byte 0x0f, 0x8e
    .long a_116dc2 - . - 4
a_116c17:
    mov rsi, qword ptr [rsp + 0x10]
a_116c1c:
    mov rdi, rbx
a_116c1f:
    call a_129a78
a_116c24:
    lea rsi, [rip + d_1850d1]
a_116c2b:
    mov rdi, rax
a_116c2e:
    mov r12, rax
a_116c31:
    call a_12a48c
a_116c36:
    xor ecx, ecx
a_116c38:
    test rax, rax
a_116c3b:
    mov rdi, rax
a_116c3e:
    .byte 0x74
    .byte (a_116c48 - . - 1) & 0xff
a_116c40:
    call qword ptr [rip + d_18a690]
a_116c46:
    mov cl, 1
a_116c48:
    mov rdi, r12
a_116c4b:
    lea rsi, [rip + d_1850da]
a_116c52:
    mov byte ptr [rsp + 0x6f], cl
a_116c56:
    call a_12a48c
a_116c5b:
    mov rdi, r12
a_116c5e:
    lea rsi, [rip + d_1850e1]
a_116c65:
    mov qword ptr [rsp + 0x28], rax
a_116c6a:
    call a_12a48c
a_116c6f:
    mov rdi, r12
a_116c72:
    lea rsi, [rip + d_1850e9]
a_116c79:
    mov qword ptr [rsp + 0x30], rax
a_116c7e:
    call a_12a48c
a_116c83:
    mov esi, 0x2d
a_116c88:
    mov rdi, rax
a_116c8b:
    mov qword ptr [rsp + 0x48], rax
a_116c90:
    call a_127da2
a_116c95:
    mov rdi, r12
a_116c98:
    lea rsi, [rip + d_1850f1]
a_116c9f:
    call a_12a48c
a_116ca4:
    mov esi, 0x2d
a_116ca9:
    mov rdi, rax
a_116cac:
    mov r12, rax
a_116caf:
    call a_127da2
a_116cb4:
    mov rdi, qword ptr [rsp + 0x28]
a_116cb9:
    mov edx, 0x10
a_116cbe:
    xor esi, esi
a_116cc0:
    call qword ptr [rip + d_18a5a8]
a_116cc6:
    lea rsi, [rsp + 0xc0]
a_116cce:
    mov rdi, r12
a_116cd1:
    mov qword ptr [rsp + 0x60], rax
a_116cd6:
    call a_127894
a_116cdb:
    mov r8, qword ptr [rsp + 0x48]
a_116ce0:
    lea rsi, [rsp + 0x120]
a_116ce8:
    mov qword ptr [rsp + 0x58], rax
a_116ced:
    mov rdi, r8
a_116cf0:
    mov qword ptr [rsp + 0x50], r8
a_116cf5:
    call a_127894
a_116cfa:
    mov rdi, qword ptr [rsp + 0x30]
a_116cff:
    mov qword ptr [rsp + 0x48], rax
a_116d04:
    call qword ptr [rip + d_18a5d8]
a_116d0a:
    mov r10, qword ptr [rsp + 0x60]
a_116d0f:
    sub rsp, 0x40
a_116d13:
    mov dword ptr [rsp + 0x128], eax
a_116d1a:
    mov rax, qword ptr [rsp + 0x100]
a_116d22:
    mov r9, qword ptr [rsp + 0x98]
a_116d2a:
    mov rdx, qword ptr [rsp + 0x88]
a_116d32:
    mov cl, byte ptr [rsp + 0xaf]
a_116d39:
    mov qword ptr [rsp + 0x130], r10
a_116d41:
    mov qword ptr [rsp + 0x148], rax
a_116d49:
    mov rax, qword ptr [rsp + 0x160]
a_116d51:
    mov qword ptr [rsp + 0x140], r9
a_116d59:
    mov qword ptr [rsp + 0x150], rdx
a_116d61:
    mov byte ptr [rsp + 0x138], cl
a_116d68:
    mov ecx, 0xe
a_116d6d:
    mov qword ptr [rsp + 0x158], rax
a_116d75:
    lea rsi, [rsp + 0x128]
a_116d7d:
    mov rdi, rsp
a_116d80:
    .byte 0xf3, 0xa5
a_116d82:
    mov rdi, r14
a_116d85:
    call a_137f5a
a_116d8a:
    mov rdi, qword ptr [rsp + 0x68]
a_116d8f:
    add rsp, 0x40
a_116d93:
    call qword ptr [rip + d_18a690]
a_116d99:
    mov rdi, qword ptr [rsp + 0x30]
a_116d9e:
    call qword ptr [rip + d_18a690]
a_116da4:
    mov rdi, qword ptr [rsp + 0x50]
a_116da9:
    call qword ptr [rip + d_18a690]
a_116daf:
    mov rdi, r12
a_116db2:
    call qword ptr [rip + d_18a690]
a_116db8:
    inc qword ptr [rsp + 0x10]
a_116dbd:
    .byte 0xe9
    .long a_116c09 - . - 4
a_116dc2:
    imul rdx, qword ptr [rsp + 0x38], 0xa0
a_116dcb:
    lea rax, [rip + d_189d48]
a_116dd2:
    lea r12, [rsp + 0x120]
a_116dda:
    lea rsi, [rip + d_185048]
a_116de1:
    mov rdi, r12
a_116de4:
    add rax, rdx
a_116de7:
    mov edx, dword ptr [rax + 0xf0]
a_116ded:
    lea ecx, [rdx + 1]
a_116df0:
    mov dword ptr [rax + 0xf0], ecx
a_116df6:
    xor eax, eax
a_116df8:
    call qword ptr [rip + d_18a670]
a_116dfe:
    mov rdi, r12
a_116e01:
    call qword ptr [rip + d_18a5e8]
a_116e07:
    mov dword ptr [rsp + 0xdc], 0
a_116e12:
    sub rsp, 0x30
a_116e16:
    mov qword ptr [rsp + 0xf0], rax
a_116e1e:
    mov rax, qword ptr [rsp + 0x48]
a_116e23:
    mov qword ptr [rsp + 0x110], r14
a_116e2b:
    mov ecx, 0xa
a_116e30:
    mov qword ptr [rsp + 0xf8], rax
a_116e38:
    mov rax, qword ptr [rsp + 0x50]
a_116e3d:
    mov qword ptr [rsp + 0x100], rax
a_116e45:
    mov al, byte ptr [rsp + 0x9e]
a_116e4c:
    mov byte ptr [rsp + 0x108], al
a_116e53:
    lea rsi, [rsp + 0xf0]
a_116e5b:
    mov rdi, rsp
a_116e5e:
    .byte 0xf3, 0xa5
a_116e60:
    mov rdi, r15
a_116e63:
    call a_137ff8
a_116e68:
    add rsp, 0x30
a_116e6c:
    inc qword ptr [rsp + 8]
a_116e71:
    .byte 0xe9
    .long a_116b1d - . - 4
a_116e76:
    mov rdi, qword ptr [rsp]
a_116e7a:
    xor esi, esi
a_116e7c:
    call a_129a18
a_116e81:
    mov rdi, rbp
a_116e84:
    call qword ptr [rip + d_18a690]
a_116e8a:
    movsxd rdx, dword ptr [rsp + 0x40]
a_116e8f:
    lea rax, [rip + d_189d48]
a_116e96:
    imul rdx, rdx, 0xa0
a_116e9d:
    add rax, rdx
a_116ea0:
    mov dword ptr [rax + 0x58], 2
a_116ea7:
    mov qword ptr [rax + 0xe0], r15
a_116eae:
    mov al, 1
a_116eb0:
    add rsp, 0x378
a_116eb7:
    pop rbx
a_116eb8:
    pop rbp
a_116eb9:
    pop r12
a_116ebb:
    pop r13
a_116ebd:
    pop r14
a_116ebf:
    pop r15
a_116ec1:
    ret
