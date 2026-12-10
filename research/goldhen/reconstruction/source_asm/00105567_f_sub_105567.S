/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_105567, "ax"
    .globl f_sub_105567
f_sub_105567:
    .globl a_105567
a_105567:
    endbr64
a_10556b:
    push r15
a_10556d:
    push r14
a_10556f:
    push r13
a_105571:
    push r12
a_105573:
    push rbp
a_105574:
    push rbx
a_105575:
    sub rsp, 0x458
a_10557c:
    test rsi, rsi
a_10557f:
    mov qword ptr [rsp + 0x18], rdx
a_105584:
    mov qword ptr [rsp + 0x20], rcx
a_105589:
    mov qword ptr [rsp + 0x48], 0
a_105592:
    .byte 0x75
    .byte (a_10559d - . - 1) & 0xff
a_105594:
    xor ebp, ebp
a_105596:
    xor ebx, ebx
a_105598:
    .byte 0xe9
    .long a_10571e - . - 4
a_10559d:
    mov r14, qword ptr [rsi + 0x10]
a_1055a1:
    mov r15, rdi
a_1055a4:
    mov r13, rsi
a_1055a7:
    xor esi, esi
a_1055a9:
    mov rdi, r14
a_1055ac:
    call a_113dbd
a_1055b1:
    xor edx, edx
a_1055b3:
    xor esi, esi
a_1055b5:
    mov rcx, r14
a_1055b8:
    mov rdi, r15
a_1055bb:
    call a_105922
a_1055c0:
    test eax, eax
a_1055c2:
    mov r12d, eax
a_1055c5:
    .byte 0x78
    .byte (a_105594 - . - 1) & 0xff
a_1055c7:
    lea rbp, [rsp + 0x50]
a_1055cc:
    lea rcx, [rsp + 0x48]
a_1055d1:
    mov r8, r14
a_1055d4:
    mov edx, 0x400
a_1055d9:
    mov rsi, rbp
a_1055dc:
    mov edi, eax
a_1055de:
    call a_105c68
a_1055e3:
    test eax, eax
a_1055e5:
    mov dword ptr [rsp + 0xc], eax
a_1055e9:
    .byte 0x79
    .byte (a_1055f4 - . - 1) & 0xff
a_1055eb:
    xor ebp, ebp
a_1055ed:
    xor ebx, ebx
a_1055ef:
    .byte 0xe9
    .long a_10570e - . - 4
a_1055f4:
    xor ebx, ebx
a_1055f6:
    xor edx, edx
a_1055f8:
    cmp edx, dword ptr [rsp + 0xc]
a_1055fc:
    .byte 0x7d
    .byte (a_10562e - . - 1) & 0xff
a_1055fe:
    movsxd rcx, edx
a_105601:
    mov dword ptr [rsp + 8], edx
a_105605:
    add rcx, rbp
a_105608:
    mov qword ptr [rsp], rcx
a_10560c:
    lea rdi, [rcx + 8]
a_105610:
    call qword ptr [rip + 0x9733a]
a_105616:
    mov rcx, qword ptr [rsp]
a_10561a:
    cmp rax, 9
a_10561e:
    mov edx, dword ptr [rsp + 8]
a_105622:
    .byte 0x75
    .byte (a_105626 - . - 1) & 0xff
a_105624:
    inc ebx
a_105626:
    movzx eax, word ptr [rcx + 4]
a_10562a:
    add edx, eax
a_10562c:
    .byte 0xeb
    .byte (a_1055f8 - . - 1) & 0xff
a_10562e:
    test ebx, ebx
a_105630:
    .byte 0x74
    .byte (a_1055eb - . - 1) & 0xff
a_105632:
    mov edi, ebx
a_105634:
    shl edi, 4
a_105637:
    call a_113e99
a_10563c:
    test rax, rax
a_10563f:
    mov rbp, rax
a_105642:
    .byte 0x0f, 0x84
    .long a_10570e - . - 4
a_105648:
    lea rax, [rsp + 0x50]
a_10564d:
    mov dword ptr [rsp + 8], 0
a_105655:
    mov dword ptr [rsp], 0
a_10565c:
    mov qword ptr [rsp + 0x28], rax
a_105661:
    mov edx, dword ptr [rsp + 0xc]
a_105665:
    cmp dword ptr [rsp], edx
a_105668:
    .byte 0x0f, 0x8d
    .long a_10570e - . - 4
a_10566e:
    movsxd rax, dword ptr [rsp]
a_105672:
    add rax, qword ptr [rsp + 0x28]
a_105677:
    lea rsi, [rax + 8]
a_10567b:
    mov qword ptr [rsp + 0x10], rax
a_105680:
    mov qword ptr [rsp + 0x30], rsi
a_105685:
    mov rdi, rsi
a_105688:
    call qword ptr [rip + 0x972c2]
a_10568e:
    cmp ebx, dword ptr [rsp + 8]
a_105692:
    .byte 0x7e
    .byte (a_1056fd - . - 1) & 0xff
a_105694:
    cmp rax, 9
a_105698:
    mov rsi, qword ptr [rsp + 0x30]
a_10569d:
    .byte 0x75
    .byte (a_1056fd - . - 1) & 0xff
a_10569f:
    movsxd rcx, dword ptr [rsp + 8]
a_1056a4:
    mov qword ptr [rsp + 0x38], rsi
a_1056a9:
    mov edx, 0xa
a_1056ae:
    shl rcx, 4
a_1056b2:
    add rcx, rbp
a_1056b5:
    mov rdi, rcx
a_1056b8:
    mov qword ptr [rsp + 0x30], rcx
a_1056bd:
    call qword ptr [rip + 0x972ad]
a_1056c3:
    mov rsi, qword ptr [rsp + 0x38]
a_1056c8:
    mov rdx, r13
a_1056cb:
    mov rdi, r15
a_1056ce:
    call a_105363
a_1056d3:
    mov rcx, qword ptr [rsp + 0x30]
a_1056d8:
    mov edx, 6
a_1056dd:
    test rax, rax
a_1056e0:
    mov rsi, rax
a_1056e3:
    lea rdi, [rcx + 0xa]
a_1056e7:
    .byte 0x74
    .byte (a_1056f1 - . - 1) & 0xff
a_1056e9:
    call qword ptr [rip + 0x97281]
a_1056ef:
    .byte 0xeb
    .byte (a_1056f9 - . - 1) & 0xff
a_1056f1:
    xor esi, esi
a_1056f3:
    call qword ptr [rip + 0x9726f]
a_1056f9:
    inc dword ptr [rsp + 8]
a_1056fd:
    mov rax, qword ptr [rsp + 0x10]
a_105702:
    movzx eax, word ptr [rax + 4]
a_105706:
    add dword ptr [rsp], eax
a_105709:
    .byte 0xe9
    .long a_105661 - . - 4
a_10570e:
    test r12d, r12d
a_105711:
    .byte 0x74
    .byte (a_10571e - . - 1) & 0xff
a_105713:
    mov rsi, r14
a_105716:
    mov edi, r12d
a_105719:
    call a_10597e
a_10571e:
    cmp qword ptr [rsp + 0x18], 0
a_105724:
    .byte 0x74
    .byte (a_10572e - . - 1) & 0xff
a_105726:
    mov rax, qword ptr [rsp + 0x18]
a_10572b:
    mov qword ptr [rax], rbp
a_10572e:
    cmp qword ptr [rsp + 0x20], 0
a_105734:
    .byte 0x74
    .byte (a_105741 - . - 1) & 0xff
a_105736:
    mov rax, qword ptr [rsp + 0x20]
a_10573b:
    movsxd rbx, ebx
a_10573e:
    mov qword ptr [rax], rbx
a_105741:
    add rsp, 0x458
a_105748:
    xor eax, eax
a_10574a:
    pop rbx
a_10574b:
    pop rbp
a_10574c:
    pop r12
a_10574e:
    pop r13
a_105750:
    pop r14
a_105752:
    pop r15
a_105754:
    ret
