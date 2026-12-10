/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_197384, "ax"
    .globl f_get_post_payload_payloader_load
f_get_post_payload_payloader_load:
a_197384:
    endbr64
a_197388:
    push r15
a_19738a:
    push r14
a_19738c:
    push r13
a_19738e:
    push r12
a_197390:
    push rbp
a_197391:
    push rbx
a_197392:
    sub rsp, 0x198
a_197399:
    mov r12d, edi
a_19739c:
    mov edi, 0x1000
a_1973a1:
    mov qword ptr [rsp + 0x40], rsi
a_1973a6:
    mov qword ptr [rsp + 0x48], rdx
a_1973ab:
    mov qword ptr [rsp + 0x64], 0
a_1973b4:
    mov dword ptr [rsp + 0x6c], 0
a_1973bc:
    call a_198684
a_1973c1:
    xor esi, esi
a_1973c3:
    mov edx, 0x1000
a_1973c8:
    mov rbp, rax
a_1973cb:
    mov rdi, rax
a_1973ce:
    call qword ptr [rip + d_1993dc]
a_1973d4:
    xor ecx, ecx
a_1973d6:
    mov edx, 0x1000
a_1973db:
    mov rsi, rbp
a_1973de:
    mov edi, r12d
a_1973e1:
    call qword ptr [rip + d_1993e4]
a_1973e7:
    test eax, eax
a_1973e9:
    .byte 0x0f, 0x8e
    .long a_1976c4 - . - 4
a_1973ef:
    mov r15d, eax
a_1973f2:
    mov edx, 0xc
a_1973f7:
    lea rsi, [rip + d_198b82]
a_1973fe:
    mov rdi, rbp
a_197401:
    call qword ptr [rip + d_1993a4]
a_197407:
    test eax, eax
a_197409:
    .byte 0x0f, 0x84
    .long a_19768c - . - 4
a_19740f:
    mov edx, 0xd
a_197414:
    lea rsi, [rip + d_198ba5]
a_19741b:
    mov rdi, rbp
a_19741e:
    call qword ptr [rip + d_1993a4]
a_197424:
    test eax, eax
a_197426:
    .byte 0x0f, 0x84
    .long a_19768c - . - 4
a_19742c:
    mov edx, 4
a_197431:
    lea rsi, [rip + d_198bb3]
a_197438:
    mov rdi, rbp
a_19743b:
    call qword ptr [rip + d_1993a4]
a_197441:
    test eax, eax
a_197443:
    .byte 0x0f, 0x84
    .long a_197a14 - . - 4
a_197449:
    lea rdi, [rsp + 0x70]
a_19744e:
    call qword ptr [rip + 0x1eb0]
a_197454:
    mov edi, 0x40
a_197459:
    call a_198684
a_19745e:
    mov ecx, dword ptr [rsp + 0x78]
a_197462:
    lea rdx, [rip + d_198bb8]
a_197469:
    mov rbx, rax
a_19746c:
    mov rdi, rax
a_19746f:
    mov qword ptr [rsp + 0x38], rax
a_197474:
    mov esi, 0x40
a_197479:
    xor eax, eax
a_19747b:
    call qword ptr [rip + 0x1e8b]
a_197481:
    mov edx, 0x1ff
a_197486:
    mov esi, 0x601
a_19748b:
    mov rdi, rbx
a_19748e:
    call a_198704
a_197493:
    test eax, eax
a_197495:
    mov r14d, eax
a_197498:
    .byte 0x0f, 0x88
    .long a_1979c4 - . - 4
a_19749e:
    lea rbx, [rsp + 0x90]
a_1974a6:
    lea rdx, [rip + d_198c94]
a_1974ad:
    mov esi, 0x100
a_1974b2:
    mov rdi, rbx
a_1974b5:
    xor eax, eax
a_1974b7:
    mov qword ptr [rsp + 0x30], rbx
a_1974bc:
    call qword ptr [rip + 0x1e4a]
a_1974c2:
    mov rsi, rbx
a_1974c5:
    mov edi, 2
a_1974ca:
    call a_198034
a_1974cf:
    mov edx, 5
a_1974d4:
    lea rsi, [rip + d_198bce]
a_1974db:
    mov rdi, rbp
a_1974de:
    call qword ptr [rip + d_1993a4]
a_1974e4:
    test eax, eax
a_1974e6:
    .byte 0x0f, 0x85
    .long a_1976d4 - . - 4
a_1974ec:
    mov rdi, rbx
a_1974ef:
    lea rdx, [rip + d_198bd4]
a_1974f6:
    mov esi, 0x100
a_1974fb:
    mov r13, 0xffffffffffffffff
a_197502:
    call qword ptr [rip + 0x1e04]
a_197508:
    mov rsi, rbx
a_19750b:
    mov edi, 2
a_197510:
    call a_198034
a_197515:
    lea rax, [rsp + 0x80]
a_19751d:
    xor ebx, ebx
a_19751f:
    mov qword ptr [rsp + 0x28], rax
a_197524:
    mov eax, r12d
a_197527:
    mov dword ptr [rsp + 0xc], r15d
a_19752c:
    movsxd rcx, r15d
a_19752f:
    mov r12, rbp
a_197532:
    mov dword ptr [rsp + 0x80], 0xa0d0a0d
a_19753d:
    mov qword ptr [rsp + 0x10], 0xffffffffffffffff
a_197546:
    mov r15, rbx
a_197549:
    mov ebp, eax
a_19754b:
    .byte 0xeb
    .byte (a_197557 - . - 1) & 0xff
    .byte 0x0f, 0x1f, 0x80, 0x00, 0x00, 0x00, 0x00
a_197554:
    mov r13, rbx
a_197557:
    cmp r13, -1
a_19755b:
    .byte 0x0f, 0x84
    .long a_197904 - . - 4
a_197561:
    test r13, r13
a_197564:
    mov rbx, r13
a_197567:
    setg byte ptr [rsp + 0x18]
a_19756c:
    cmp qword ptr [rsp + 0x10], -1
a_197572:
    .byte 0x0f, 0x84
    .long a_1978a4 - . - 4
a_197578:
    mov rdx, rcx
a_19757b:
    mov rsi, r12
a_19757e:
    mov edi, r14d
a_197581:
    mov qword ptr [rsp + 0x20], rcx
a_197586:
    call a_1986e4
a_19758b:
    mov rcx, qword ptr [rsp + 0x20]
a_197590:
    add r15, rcx
a_197593:
    cmp rbx, r15
a_197596:
    .byte 0x7f
    .byte (a_1975a3 - . - 1) & 0xff
a_197598:
    cmp byte ptr [rsp + 0x18], 0
a_19759d:
    .byte 0x0f, 0x85
    .long a_197a34 - . - 4
a_1975a3:
    xor ecx, ecx
a_1975a5:
    mov edx, 0x1000
a_1975aa:
    mov rsi, r12
a_1975ad:
    mov edi, ebp
a_1975af:
    call qword ptr [rip + d_1993e4]
a_1975b5:
    movsxd rcx, eax
a_1975b8:
    test ecx, ecx
a_1975ba:
    .byte 0x0f, 0x8e
    .long a_197a74 - . - 4
a_1975c0:
    add dword ptr [rsp + 0xc], ecx
a_1975c4:
    inc r13
a_1975c7:
    .byte 0x74
    .byte (a_197554 - . - 1) & 0xff
a_1975c9:
    mov r13, r12
a_1975cc:
    mov eax, ecx
a_1975ce:
    mov r12, rbx
a_1975d1:
    mov rbx, r15
a_1975d4:
    .byte 0xeb
    .byte (a_197623 - . - 1) & 0xff
    .byte 0x66, 0x0f, 0x1f, 0x44, 0x00, 0x00
a_1975dc:
    movsxd rdx, eax
a_1975df:
    mov rsi, r13
a_1975e2:
    mov edi, r14d
a_1975e5:
    mov qword ptr [rsp + 0x18], rdx
a_1975ea:
    call a_1986e4
a_1975ef:
    mov rdx, qword ptr [rsp + 0x18]
a_1975f4:
    add rbx, rdx
a_1975f7:
    cmp r12, rbx
a_1975fa:
    .byte 0x7f
    .byte (a_197605 - . - 1) & 0xff
a_1975fc:
    test r15b, r15b
a_1975ff:
    .byte 0x0f, 0x85
    .long a_197a5c - . - 4
a_197605:
    xor ecx, ecx
a_197607:
    mov edx, 0x1000
a_19760c:
    mov rsi, r13
a_19760f:
    mov edi, ebp
a_197611:
    call qword ptr [rip + d_1993e4]
a_197617:
    test eax, eax
a_197619:
    .byte 0x0f, 0x8e
    .long a_197a64 - . - 4
a_19761f:
    add dword ptr [rsp + 0xc], eax
a_197623:
    test r12, r12
a_197626:
    setg r15b
a_19762a:
    cmp qword ptr [rsp + 0x10], -1
a_197630:
    .byte 0x75
    .byte (a_1975dc - . - 1) & 0xff
a_197632:
    movsxd rsi, dword ptr [rsp + 0xc]
a_197637:
    mov ecx, 4
a_19763c:
    mov rdx, qword ptr [rsp + 0x28]
a_197641:
    mov rdi, r13
a_197644:
    call a_198764
a_197649:
    test rax, rax
a_19764c:
    .byte 0x74
    .byte (a_1975f7 - . - 1) & 0xff
a_19764e:
    sub rax, r13
a_197651:
    lea rcx, [rax + 4]
a_197655:
    mov eax, dword ptr [rsp + 0xc]
a_197659:
    mov qword ptr [rsp + 0x10], rcx
a_19765e:
    sub eax, ecx
a_197660:
    test eax, eax
a_197662:
    .byte 0x7e
    .byte (a_1975f7 - . - 1) & 0xff
a_197664:
    movsxd rdx, eax
a_197667:
    lea rsi, [r13 + rcx]
a_19766c:
    mov edi, r14d
a_19766f:
    mov qword ptr [rsp + 0x18], rdx
a_197674:
    call a_1986e4
a_197679:
    mov rdx, qword ptr [rsp + 0x18]
a_19767e:
    add rbx, rdx
a_197681:
    .byte 0xe9
    .long a_1975f7 - . - 4
    .byte 0x66, 0x0f, 0x1f, 0x44, 0x00, 0x00
a_19768c:
    mov edi, r12d
a_19768f:
    lea rdx, [rip + d_198b8f]
a_197696:
    mov esi, 0xc8
a_19769b:
    call a_197184
a_1976a0:
    mov rdi, rbp
a_1976a3:
    call qword ptr [rip + d_19945c]
a_1976a9:
    add rsp, 0x198
a_1976b0:
    mov eax, r15d
a_1976b3:
    pop rbx
a_1976b4:
    pop rbp
a_1976b5:
    pop r12
a_1976b7:
    pop r13
a_1976b9:
    pop r14
a_1976bb:
    pop r15
a_1976bd:
    ret
    .byte 0x66, 0x0f, 0x1f, 0x44, 0x00, 0x00
a_1976c4:
    mov rdi, rbp
a_1976c7:
    xor r15d, r15d
a_1976ca:
    call qword ptr [rip + d_19945c]
a_1976d0:
    .byte 0xeb
    .byte (a_1976a9 - . - 1) & 0xff
    .byte 0x66, 0x90
a_1976d4:
    mov rbx, qword ptr [rsp + 0x30]
a_1976d9:
    lea rdx, [rip + d_198bf9]
a_1976e0:
    mov esi, 0x100
a_1976e5:
    xor eax, eax
a_1976e7:
    mov rdi, rbx
a_1976ea:
    call qword ptr [rip + 0x1c1c]
a_1976f0:
    mov rsi, rbx
a_1976f3:
    mov edi, 2
a_1976f8:
    call a_198034
a_1976fd:
    movsxd rdx, r15d
a_197700:
    mov rsi, rbp
a_197703:
    mov edi, r14d
a_197706:
    call a_1986e4
a_19770b:
    .byte 0xeb
    .byte (a_197725 - . - 1) & 0xff
    .byte 0x0f, 0x1f, 0x80, 0x00, 0x00, 0x00, 0x00
a_197714:
    movsxd rdx, ebx
a_197717:
    mov rsi, rbp
a_19771a:
    mov edi, r14d
a_19771d:
    add r15d, ebx
a_197720:
    call a_1986e4
a_197725:
    xor ecx, ecx
a_197727:
    mov edx, 0x1000
a_19772c:
    mov rsi, rbp
a_19772f:
    mov edi, r12d
a_197732:
    call qword ptr [rip + d_1993e4]
a_197738:
    test eax, eax
a_19773a:
    mov ebx, eax
a_19773c:
    .byte 0x7f
    .byte (a_197714 - . - 1) & 0xff
a_19773e:
    lea rax, [rsp + 0x80]
a_197746:
    mov qword ptr [rsp + 0x28], rax
a_19774b:
    mov edi, r14d
a_19774e:
    call a_198724
a_197753:
    mov rdi, rbp
a_197756:
    call qword ptr [rip + d_19945c]
a_19775c:
    mov r14, qword ptr [rsp + 0x28]
a_197761:
    lea rsi, [rsp + 0x44]
a_197766:
    mov ecx, 0x10
a_19776b:
    mov edi, 2
a_197770:
    mov rdx, r14
a_197773:
    call qword ptr [rip + 0x1bbb]
a_197779:
    mov rbx, qword ptr [rsp + 0x30]
a_19777e:
    mov r9, r14
a_197781:
    mov rbp, qword ptr [rsp + 0x38]
a_197786:
    mov r8d, r15d
a_197789:
    lea rdx, [rip + d_198d34]
a_197790:
    mov esi, 0x100
a_197795:
    xor eax, eax
a_197797:
    mov rdi, rbx
a_19779a:
    mov rcx, rbp
a_19779d:
    call qword ptr [rip + 0x1b69]
a_1977a3:
    mov rsi, rbx
a_1977a6:
    mov edi, 2
a_1977ab:
    call a_198034
a_1977b0:
    mov rcx, r14
a_1977b3:
    lea rdx, [rip + d_198c46]
a_1977ba:
    mov esi, 0x100
a_1977bf:
    mov rdi, rbx
a_1977c2:
    xor eax, eax
a_1977c4:
    call qword ptr [rip + 0x1b42]
a_1977ca:
    mov rsi, rbx
a_1977cd:
    mov edi, 4
a_1977d2:
    call a_198034
a_1977d7:
    xor esi, esi
a_1977d9:
    mov rdi, rbp
a_1977dc:
    mov edx, 0x1ff
a_1977e1:
    call a_198704
a_1977e6:
    test eax, eax
a_1977e8:
    mov ebp, eax
a_1977ea:
    .byte 0x78
    .byte (a_197837 - . - 1) & 0xff
a_1977ec:
    lea rsi, [rsp + 0x5c]
a_1977f1:
    mov edx, 8
a_1977f6:
    mov edi, ebp
a_1977f8:
    call a_1986c4
a_1977fd:
    mov edi, ebp
a_1977ff:
    call a_198724
a_197804:
    cmp r15d, 4
a_197808:
    .byte 0x7e
    .byte (a_197837 - . - 1) & 0xff
a_19780a:
    mov eax, dword ptr [rsp + 0x5c]
a_19780e:
    cmp eax, 0x464c457f
a_197813:
    .byte 0x0f, 0x84
    .long a_197b02 - . - 4
a_197819:
    cmp eax, 0xe5894855
a_19781e:
    .byte 0x0f, 0x84
    .long a_197a8f - . - 4
a_197824:
    cmp byte ptr [rsp + 0x5c], 0xe9
a_197829:
    .byte 0x0f, 0x84
    .long a_197a79 - . - 4
a_19782f:
    mov dword ptr [rsp + 0x6c], 0xffffffff
a_197837:
    mov rbx, qword ptr [rsp + 0x30]
a_19783c:
    lea rdx, [rip + d_198ce4]
a_197843:
    mov esi, 0x100
a_197848:
    xor eax, eax
a_19784a:
    mov rdi, rbx
a_19784d:
    call qword ptr [rip + 0x1ab9]
a_197853:
    mov rsi, rbx
a_197856:
    mov edi, 2
a_19785b:
    call a_198034
a_197860:
    lea rdx, [rip + d_198d14]
a_197867:
    mov esi, 0x100
a_19786c:
    mov rdi, rbx
a_19786f:
    xor eax, eax
a_197871:
    call qword ptr [rip + 0x1a95]
a_197877:
    mov rsi, rbx
a_19787a:
    mov edi, 4
a_19787f:
    call a_198034
a_197884:
    mov rbx, qword ptr [rsp + 0x38]
a_197889:
    mov rdi, rbx
a_19788c:
    call a_198744
a_197891:
    mov rdi, rbx
a_197894:
    call qword ptr [rip + d_19945c]
a_19789a:
    .byte 0xe9
    .long a_1976a9 - . - 4
    .byte 0x0f, 0x1f, 0x44, 0x00, 0x00
a_1978a4:
    movsxd rsi, dword ptr [rsp + 0xc]
a_1978a9:
    mov ecx, 4
a_1978ae:
    mov rdx, qword ptr [rsp + 0x28]
a_1978b3:
    mov rdi, r12
a_1978b6:
    call a_198764
a_1978bb:
    test rax, rax
a_1978be:
    .byte 0x0f, 0x84
    .long a_197593 - . - 4
a_1978c4:
    sub rax, r12
a_1978c7:
    lea rdi, [rax + 4]
a_1978cb:
    mov eax, dword ptr [rsp + 0xc]
a_1978cf:
    mov qword ptr [rsp + 0x10], rdi
a_1978d4:
    sub eax, edi
a_1978d6:
    test eax, eax
a_1978d8:
    .byte 0x0f, 0x8e
    .long a_197593 - . - 4
a_1978de:
    movsxd rdx, eax
a_1978e1:
    lea rsi, [r12 + rdi]
a_1978e5:
    mov edi, r14d
a_1978e8:
    mov qword ptr [rsp + 0x20], rdx
a_1978ed:
    call a_1986e4
a_1978f2:
    mov rdx, qword ptr [rsp + 0x20]
a_1978f7:
    add r15, rdx
a_1978fa:
    .byte 0xe9
    .long a_197593 - . - 4
    .byte 0x0f, 0x1f, 0x44, 0x00, 0x00
a_197904:
    mov rdi, r12
a_197907:
    lea rsi, [rip + d_198bea]
a_19790e:
    mov dword ptr [rsp + 0x18], ecx
a_197912:
    call a_1970c4
a_197917:
    movsxd rcx, dword ptr [rsp + 0x18]
a_19791c:
    test rax, rax
a_19791f:
    mov rdi, rax
a_197922:
    .byte 0x0f, 0x84
    .long a_1979ac - . - 4
a_197928:
    mov rdx, qword ptr [rsp + 0x30]
a_19792d:
    xor eax, eax
a_19792f:
    lea rsi, [rip + d_198bcb]
a_197936:
    call qword ptr [rip + d_1993bc]
a_19793c:
    dec eax
a_19793e:
    .byte 0x74
    .byte (a_19798c - . - 1) & 0xff
a_197940:
    mov rbx, qword ptr [rsp + 0x30]
a_197945:
    mov eax, ebp
a_197947:
    lea rdx, [rip + d_198cbc]
a_19794e:
    mov esi, 0x100
a_197953:
    mov rbp, r12
a_197956:
    mov r12d, eax
a_197959:
    xor eax, eax
a_19795b:
    mov rdi, rbx
a_19795e:
    call qword ptr [rip + 0x19a8]
a_197964:
    mov rsi, rbx
a_197967:
    mov edi, 2
a_19796c:
    call a_198034
a_197971:
    xor edx, edx
a_197973:
    mov esi, 0x190
a_197978:
    mov edi, r12d
a_19797b:
    call a_197184
a_197980:
    mov r15d, dword ptr [rsp + 0xc]
a_197985:
    .byte 0xe9
    .long a_19774b - . - 4
    .byte 0x66, 0x90
a_19798c:
    mov ebx, dword ptr [rsp + 0x90]
a_197993:
    movsxd rcx, dword ptr [rsp + 0x18]
a_197998:
    test rbx, rbx
a_19799b:
    .byte 0x74
    .byte (a_197940 - . - 1) & 0xff
a_19799d:
    mov byte ptr [rsp + 0x18], 1
a_1979a2:
    .byte 0xe9
    .long a_19756c - . - 4
    .byte 0x0f, 0x1f, 0x44, 0x00, 0x00
a_1979ac:
    mov byte ptr [rsp + 0x18], 0
a_1979b1:
    mov rbx, 0xffffffffffffffff
a_1979b8:
    .byte 0xe9
    .long a_19756c - . - 4
    .byte 0x0f, 0x1f, 0x80, 0x00, 0x00, 0x00, 0x00
a_1979c4:
    mov rbx, qword ptr [rsp + 0x38]
a_1979c9:
    lea r12, [rsp + 0x90]
a_1979d1:
    lea rdx, [rip + d_198c64]
a_1979d8:
    mov esi, 0x100
a_1979dd:
    mov rdi, r12
a_1979e0:
    xor eax, eax
a_1979e2:
    xor r15d, r15d
a_1979e5:
    mov rcx, rbx
a_1979e8:
    call qword ptr [rip + 0x191e]
a_1979ee:
    mov rsi, r12
a_1979f1:
    mov edi, 2
a_1979f6:
    call a_198034
a_1979fb:
    mov rdi, rbp
a_1979fe:
    call qword ptr [rip + d_19945c]
a_197a04:
    mov rdi, rbx
a_197a07:
    call qword ptr [rip + d_19945c]
a_197a0d:
    .byte 0xe9
    .long a_1976a9 - . - 4
    .byte 0x66, 0x90
a_197a14:
    mov edi, r12d
a_197a17:
    xor edx, edx
a_197a19:
    mov esi, 0x195
a_197a1e:
    call a_197184
a_197a23:
    mov rdi, rbp
a_197a26:
    call qword ptr [rip + d_19945c]
a_197a2c:
    .byte 0xe9
    .long a_1976a9 - . - 4
    .byte 0x0f, 0x1f, 0x00
a_197a34:
    mov eax, ebp
a_197a36:
    mov rbp, r12
a_197a39:
    mov r12d, eax
a_197a3c:
    xor edx, edx
a_197a3e:
    mov esi, 0xc8
a_197a43:
    mov edi, r12d
a_197a46:
    call a_197184
a_197a4b:
    mov r15d, dword ptr [rsp + 0xc]
a_197a50:
    .byte 0xe9
    .long a_19774b - . - 4
    .byte 0x0f, 0x1f, 0x80, 0x00, 0x00, 0x00, 0x00
a_197a5c:
    mov r12d, ebp
a_197a5f:
    mov rbp, r13
a_197a62:
    .byte 0xeb
    .byte (a_197a3c - . - 1) & 0xff
a_197a64:
    mov rbp, r13
a_197a67:
    mov r15d, dword ptr [rsp + 0xc]
a_197a6c:
    .byte 0xe9
    .long a_19774b - . - 4
    .byte 0x0f, 0x1f, 0x00
a_197a74:
    mov rbp, r12
a_197a77:
    .byte 0xeb
    .byte (a_197a67 - . - 1) & 0xff
a_197a79:
    mov eax, dword ptr [rsp + 0x5d]
a_197a7d:
    add eax, 5
a_197a80:
    .byte 0x0f, 0x88
    .long a_19782f - . - 4
a_197a86:
    cmp eax, r15d
a_197a89:
    .byte 0x0f, 0x8f
    .long a_19782f - . - 4
a_197a8f:
    xor eax, eax
a_197a91:
    mov dword ptr [rsp + 0x6c], eax
a_197a95:
    mov eax, dword ptr [rip + d_199464]
a_197a9b:
    test eax, eax
a_197a9d:
    .byte 0x75
    .byte (a_197adc - . - 1) & 0xff
a_197a9f:
    mov rax, qword ptr [rsp + 0x38]
a_197aa4:
    mov dword ptr [rip + d_199464], 1
a_197aae:
    lea rcx, [rsp + 0x64]
a_197ab3:
    lea r8, [rip + d_198c0e]
a_197aba:
    lea rdx, [rip + d_196d04]
a_197ac1:
    xor esi, esi
a_197ac3:
    lea rdi, [rip + d_19948c]
a_197aca:
    mov qword ptr [rsp + 0x64], rax
a_197acf:
    call qword ptr [rip + 0x1947]
a_197ad5:
    .byte 0xe9
    .long a_1976a9 - . - 4
    .byte 0x66, 0x90
a_197adc:
    mov rbx, qword ptr [rsp + 0x30]
a_197ae1:
    lea rdx, [rip + d_198c28]
a_197ae8:
    mov rcx, qword ptr [rsp + 0x28]
a_197aed:
    mov esi, 0x100
a_197af2:
    xor eax, eax
a_197af4:
    mov rdi, rbx
a_197af7:
    call qword ptr [rip + 0x180f]
a_197afd:
    .byte 0xe9
    .long a_197877 - . - 4
a_197b02:
    mov eax, 1
a_197b07:
    .byte 0xeb
    .byte (a_197a91 - . - 1) & 0xff
