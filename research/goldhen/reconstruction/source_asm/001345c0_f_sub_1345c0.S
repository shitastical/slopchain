/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1345c0, "ax"
    .globl f_sub_1345c0
f_sub_1345c0:
    .globl a_1345c0
a_1345c0:
    push r15
a_1345c2:
    push r14
a_1345c4:
    push r13
a_1345c6:
    push r12
a_1345c8:
    push rbp
a_1345c9:
    push rbx
a_1345ca:
    sub rsp, 0x1000
a_1345d1:
    or qword ptr [rsp], 0
a_1345d6:
    sub rsp, 0x1000
a_1345dd:
    or qword ptr [rsp], 0
a_1345e2:
    sub rsp, 0x568
a_1345e9:
    mov rax, qword ptr [rsp + 0x25a8]
a_1345f1:
    test rdi, rdi
a_1345f4:
    mov qword ptr [rsp], r9
a_1345f8:
    .byte 0x74
    .byte (a_134637 - . - 1) & 0xff
a_1345fa:
    cmp qword ptr [rdi + 0x68], 0
a_1345ff:
    mov rbx, rdi
a_134602:
    .byte 0x74
    .byte (a_134630 - . - 1) & 0xff
a_134604:
    test rcx, rcx
a_134607:
    mov r14, rdx
a_13460a:
    mov r12, rcx
a_13460d:
    mov ebp, r8d
a_134610:
    .byte 0x74
    .byte (a_134617 - . - 1) & 0xff
a_134612:
    test rdx, rdx
a_134615:
    .byte 0x74
    .byte (a_134630 - . - 1) & 0xff
a_134617:
    cmp qword ptr [rsp + 0x25a0], 0
a_134620:
    .byte 0x74
    .byte (a_134629 - . - 1) & 0xff
a_134622:
    cmp qword ptr [rsp], 0
a_134627:
    .byte 0x74
    .byte (a_134630 - . - 1) & 0xff
a_134629:
    cmp qword ptr [rbx + 0x48], 0
a_13462e:
    .byte 0x75
    .byte (a_13463f - . - 1) & 0xff
a_134630:
    mov dword ptr [rbx + 0x1c], 0x18
a_134637:
    xor r15d, r15d
a_13463a:
    .byte 0xe9
    .long a_13495c - . - 4
a_13463f:
    test rax, rax
a_134642:
    lea rdx, [rsp + 0x50]
a_134647:
    .byte 0x74
    .byte (a_134658 - . - 1) & 0xff
a_134649:
    mov ecx, 0x116
a_13464e:
    mov rdi, rdx
a_134651:
    mov rsi, rax
a_134654:
    .byte 0xf3, 0xa5
a_134656:
    .byte 0xeb
    .byte (a_134664 - . - 1) & 0xff
a_134658:
    mov rdi, rbx
a_13465b:
    call a_134588
a_134660:
    test eax, eax
a_134662:
    .byte 0x74
    .byte (a_134637 - . - 1) & 0xff
a_134664:
    mov r15d, dword ptr [rsp + 0x94]
a_13466c:
    test r15d, r15d
a_13466f:
    .byte 0x74
    .byte (a_13467c - . - 1) & 0xff
a_134671:
    mov r15d, 1
a_134677:
    .byte 0xe9
    .long a_13495c - . - 4
a_13467c:
    mov r13, qword ptr [rsp + 0x70]
a_134681:
    test r13, r13
a_134684:
    .byte 0x74
    .byte (a_134671 - . - 1) & 0xff
a_134686:
    test byte ptr [rsp + 0x64], 0x61
a_13468b:
    .byte 0x74
    .byte (a_134699 - . - 1) & 0xff
a_13468d:
    mov dword ptr [rbx + 0x1c], 5
a_134694:
    .byte 0xe9
    .long a_13495c - . - 4
a_134699:
    and ebp, 0x400
a_13469f:
    .byte 0x75
    .byte (a_1346bb - . - 1) & 0xff
a_1346a1:
    test word ptr [rsp + 0x66], 0xfff7
a_1346a8:
    .byte 0x74
    .byte (a_1346b6 - . - 1) & 0xff
a_1346aa:
    mov dword ptr [rbx + 0x1c], 4
a_1346b1:
    .byte 0xe9
    .long a_13495c - . - 4
a_1346b6:
    mov r13, qword ptr [rsp + 0x78]
a_1346bb:
    cmp r13, r12
a_1346be:
    .byte 0x76
    .byte (a_1346cc - . - 1) & 0xff
a_1346c0:
    mov dword ptr [rbx + 0x1c], 0x1a
a_1346c7:
    .byte 0xe9
    .long a_13495c - . - 4
a_1346cc:
    mov rsi, qword ptr [rsp + 0x88]
a_1346d4:
    lea rdx, [rsp + 0x30]
a_1346d9:
    mov rdi, qword ptr [rbx + 0x60]
a_1346dd:
    mov ecx, 0x1e
a_1346e2:
    mov qword ptr [rsp + 8], rsi
a_1346e7:
    call qword ptr [rbx + 0x48]
a_1346ea:
    mov rsi, qword ptr [rsp + 8]
a_1346ef:
    cmp rax, 0x1e
a_1346f3:
    .byte 0x74
    .byte (a_134701 - . - 1) & 0xff
a_1346f5:
    mov dword ptr [rbx + 0x1c], 0x14
a_1346fc:
    .byte 0xe9
    .long a_13495c - . - 4
a_134701:
    cmp dword ptr [rsp + 0x30], 0x4034b50
a_134709:
    .byte 0x74
    .byte (a_134717 - . - 1) & 0xff
a_13470b:
    mov dword ptr [rbx + 0x1c], 9
a_134712:
    .byte 0xe9
    .long a_13495c - . - 4
a_134717:
    movzx eax, word ptr [rsp + 0x4c]
a_13471c:
    movzx edx, word ptr [rsp + 0x4a]
a_134721:
    mov r10, qword ptr [rsp + 0x70]
a_134726:
    lea r12d, [rdx + rax + 0x1e]
a_13472b:
    add r12, rsi
a_13472e:
    lea rax, [r10 + r12]
a_134732:
    cmp rax, qword ptr [rbx]
a_134735:
    .byte 0x77
    .byte (a_13470b - . - 1) & 0xff
a_134737:
    test ebp, ebp
a_134739:
    .byte 0x75
    .byte (a_134743 - . - 1) & 0xff
a_13473b:
    cmp word ptr [rsp + 0x66], 0
a_134741:
    .byte 0x75
    .byte (a_13478b - . - 1) & 0xff
a_134743:
    mov rdi, qword ptr [rbx + 0x60]
a_134747:
    mov rcx, r13
a_13474a:
    mov rdx, r14
a_13474d:
    mov rsi, r12
a_134750:
    call qword ptr [rbx + 0x48]
a_134753:
    cmp rax, r13
a_134756:
    .byte 0x75
    .byte (a_1346f5 - . - 1) & 0xff
a_134758:
    test ebp, ebp
a_13475a:
    .byte 0x0f, 0x85
    .long a_134671 - . - 4
a_134760:
    mov rdx, qword ptr [rsp + 0x78]
a_134765:
    xor edi, edi
a_134767:
    mov rsi, r14
a_13476a:
    call a_12d66b
a_13476f:
    mov r8, rax
a_134772:
    mov eax, dword ptr [rsp + 0x68]
a_134776:
    cmp r8, rax
a_134779:
    .byte 0x0f, 0x84
    .long a_134671 - . - 4
a_13477f:
    mov dword ptr [rbx + 0x1c], 0xe
a_134786:
    .byte 0xe9
    .long a_13495c - . - 4
a_13478b:
    mov rax, qword ptr [rbx + 0x68]
a_13478f:
    mov dword ptr [rsp + 0x4a8], 0
a_13479a:
    mov r11, qword ptr [rax + 0x80]
a_1347a1:
    test r11, r11
a_1347a4:
    .byte 0x74
    .byte (a_1347ba - . - 1) & 0xff
a_1347a6:
    mov qword ptr [rsp + 0x25a0], r10
a_1347ae:
    mov rbp, r10
a_1347b1:
    lea r13, [r11 + r12]
a_1347b5:
    xor r10d, r10d
a_1347b8:
    .byte 0xeb
    .byte (a_134814 - . - 1) & 0xff
a_1347ba:
    cmp qword ptr [rsp], 0
a_1347bf:
    .byte 0x74
    .byte (a_1347d5 - . - 1) & 0xff
a_1347c1:
    cmp qword ptr [rsp + 0x25a0], 0
a_1347ca:
    mov r13, qword ptr [rsp]
a_1347ce:
    .byte 0x75
    .byte (a_134812 - . - 1) & 0xff
a_1347d0:
    .byte 0xe9
    .long a_134637 - . - 4
a_1347d5:
    mov r13d, 0x10000
a_1347db:
    mov rdi, qword ptr [rbx + 0x40]
a_1347df:
    cmp r10, r13
a_1347e2:
    cmovbe r13, r10
a_1347e6:
    mov esi, 1
a_1347eb:
    mov qword ptr [rsp + 0x25a0], r13
a_1347f3:
    mov rdx, r13
a_1347f6:
    call qword ptr [rbx + 0x28]
a_1347f9:
    test rax, rax
a_1347fc:
    mov r13, rax
a_1347ff:
    .byte 0x75
    .byte (a_13480d - . - 1) & 0xff
a_134801:
    mov dword ptr [rbx + 0x1c], 0x10
a_134808:
    .byte 0xe9
    .long a_13495c - . - 4
a_13480d:
    mov r10, qword ptr [rsp + 0x70]
a_134812:
    xor ebp, ebp
a_134814:
    lea rax, [rsp + 0x28]
a_134819:
    xor r11d, r11d
a_13481c:
    mov qword ptr [rsp + 8], rax
a_134821:
    xor r15d, r15d
a_134824:
    mov rax, qword ptr [rsp + 0x78]
a_134829:
    sub rax, r15
a_13482c:
    test rbp, rbp
a_13482f:
    mov qword ptr [rsp + 0x28], rax
a_134834:
    .byte 0x75
    .byte (a_13488c - . - 1) & 0xff
a_134836:
    mov rax, qword ptr [rbx + 0x68]
a_13483a:
    cmp qword ptr [rax + 0x80], 0
a_134842:
    .byte 0x75
    .byte (a_13488c - . - 1) & 0xff
a_134844:
    cmp r10, qword ptr [rsp + 0x25a0]
a_13484c:
    mov rbp, r10
a_13484f:
    cmova rbp, qword ptr [rsp + 0x25a0]
a_134858:
    mov qword ptr [rsp + 0x10], r10
a_13485d:
    mov rdi, qword ptr [rbx + 0x60]
a_134861:
    mov rdx, r13
a_134864:
    mov rsi, r12
a_134867:
    mov rcx, rbp
a_13486a:
    call qword ptr [rbx + 0x48]
a_13486d:
    mov r10, qword ptr [rsp + 0x10]
a_134872:
    cmp rbp, rax
a_134875:
    .byte 0x74
    .byte (a_134883 - . - 1) & 0xff
a_134877:
    mov dword ptr [rbx + 0x1c], 0xb
a_13487e:
    .byte 0xe9
    .long a_13492f - . - 4
a_134883:
    add r12, rbp
a_134886:
    sub r10, rbp
a_134889:
    xor r11d, r11d
a_13488c:
    cmp r10, 1
a_134890:
    mov qword ptr [rsp + 0x18], r10
a_134895:
    sbb eax, eax
a_134897:
    mov qword ptr [rsp + 0x20], rbp
a_13489c:
    and eax, 0xfffffffe
a_13489f:
    mov qword ptr [rsp + 0x10], r11
a_1348a4:
    add eax, 6
a_1348a7:
    lea rdx, [rsp + 0x20]
a_1348ac:
    lea rdi, [rsp + 0x4a8]
a_1348b4:
    push rcx
a_1348b5:
    push rax
a_1348b6:
    mov r9, qword ptr [rsp + 0x18]
a_1348bb:
    lea rsi, [r13 + r11]
a_1348c0:
    lea r8, [r14 + r15]
a_1348c4:
    mov rcx, r14
a_1348c7:
    call a_12ed1b
a_1348cc:
    mov r11, qword ptr [rsp + 0x20]
a_1348d1:
    mov ecx, eax
a_1348d3:
    mov rax, qword ptr [rsp + 0x30]
a_1348d8:
    add r15, qword ptr [rsp + 0x38]
a_1348dd:
    pop rsi
a_1348de:
    pop rdi
a_1348df:
    sub rbp, rax
a_1348e2:
    mov r10, qword ptr [rsp + 0x18]
a_1348e7:
    add r11, rax
a_1348ea:
    cmp ecx, 1
a_1348ed:
    .byte 0x0f, 0x84
    .long a_134824 - . - 4
a_1348f3:
    test ecx, ecx
a_1348f5:
    .byte 0x75
    .byte (a_134932 - . - 1) & 0xff
a_1348f7:
    cmp qword ptr [rsp + 0x78], r15
a_1348fc:
    .byte 0x74
    .byte (a_134907 - . - 1) & 0xff
a_1348fe:
    mov dword ptr [rbx + 0x1c], 0xd
a_134905:
    .byte 0xeb
    .byte (a_13492f - . - 1) & 0xff
a_134907:
    xor edi, edi
a_134909:
    mov rdx, r15
a_13490c:
    mov rsi, r14
a_13490f:
    mov dword ptr [rsp + 8], ecx
a_134913:
    call a_12d66b
a_134918:
    mov ecx, dword ptr [rsp + 8]
a_13491c:
    mov r8, rax
a_13491f:
    mov eax, dword ptr [rsp + 0x68]
a_134923:
    cmp r8, rax
a_134926:
    .byte 0x74
    .byte (a_134932 - . - 1) & 0xff
a_134928:
    mov dword ptr [rbx + 0x1c], 0xe
a_13492f:
    or ecx, 0xffffffff
a_134932:
    mov rax, qword ptr [rbx + 0x68]
a_134936:
    mov rdx, qword ptr [rsp]
a_13493a:
    or rdx, qword ptr [rax + 0x80]
a_134941:
    .byte 0x75
    .byte (a_134953 - . - 1) & 0xff
a_134943:
    mov rdi, qword ptr [rbx + 0x40]
a_134947:
    mov dword ptr [rsp], ecx
a_13494a:
    mov rsi, r13
a_13494d:
    call qword ptr [rbx + 0x30]
a_134950:
    mov ecx, dword ptr [rsp]
a_134953:
    xor r15d, r15d
a_134956:
    test ecx, ecx
a_134958:
    sete r15b
a_13495c:
    add rsp, 0x2568
a_134963:
    mov eax, r15d
a_134966:
    pop rbx
a_134967:
    pop rbp
a_134968:
    pop r12
a_13496a:
    pop r13
a_13496c:
    pop r14
a_13496e:
    pop r15
a_134970:
    ret
