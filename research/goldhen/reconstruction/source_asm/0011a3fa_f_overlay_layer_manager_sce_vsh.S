/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11a3fa, "ax"
    .globl f_overlay_layer_manager_sce_vsh
f_overlay_layer_manager_sce_vsh:
    .globl a_11a3fa
a_11a3fa:
    endbr64
a_11a3fe:
    push r15
a_11a400:
    push r14
a_11a402:
    push r13
a_11a404:
    push r12
a_11a406:
    push rbp
a_11a407:
    push rbx
a_11a408:
    push r8
a_11a40a:
    mov r12b, byte ptr [rip + d_18a308]
a_11a411:
    test r12b, r12b
a_11a414:
    .byte 0x0f, 0x85
    .long a_11a708 - . - 4
a_11a41a:
    mov bl, byte ptr [rip + d_18aa78]
a_11a420:
    test bl, bl
a_11a422:
    .byte 0x0f, 0x84
    .long a_11a708 - . - 4
a_11a428:
    mov rdi, qword ptr [rip + d_18a9c0]
a_11a42f:
    lea rdx, [rip + d_185578]
a_11a436:
    lea rsi, [rip + d_185585]
a_11a43d:
    call a_11e562
a_11a442:
    lea rdi, [rip + d_18559f]
a_11a449:
    mov rbp, rax
a_11a44c:
    xor eax, eax
a_11a44e:
    call a_11e5a2
a_11a453:
    mov rdi, qword ptr [rip + d_18a9c0]
a_11a45a:
    xor edx, edx
a_11a45c:
    mov r8, rax
a_11a45f:
    lea rcx, [rip + d_1855a4]
a_11a466:
    mov rsi, rbp
a_11a469:
    call a_138cbb
a_11a46e:
    test rax, rax
a_11a471:
    mov rdi, rax
a_11a474:
    .byte 0x0f, 0x84
    .long a_11a708 - . - 4
a_11a47a:
    lea rsi, [rip + d_1855bd]
a_11a481:
    call a_1380ed
a_11a486:
    mov rsi, qword ptr [rip + d_18a958]
a_11a48d:
    lea rdx, [rip + d_185333]
a_11a494:
    mov rdi, qword ptr [rip + d_18a9b0]
a_11a49b:
    mov qword ptr [rip + d_18a2f8], rax
a_11a4a2:
    call a_11e562
a_11a4a7:
    mov rdi, rax
a_11a4aa:
    mov r12, rax
a_11a4ad:
    call a_11e56c
a_11a4b2:
    mov rbp, rax
a_11a4b5:
    mov rdi, rax
a_11a4b8:
    call qword ptr [rip + d_18a420]
a_11a4be:
    lea rdi, [rip + d_18586b]
a_11a4c5:
    xor eax, eax
a_11a4c7:
    call a_11e5a2
a_11a4cc:
    lea rdx, [rip + d_185d39]
a_11a4d3:
    mov rsi, rbp
a_11a4d6:
    mov rcx, rax
a_11a4d9:
    mov rdi, r12
a_11a4dc:
    call a_1381ec
a_11a4e1:
    vmovss xmm0, dword ptr [rip + d_1858d0]
a_11a4e9:
    lea rdx, [rip + d_185570]
a_11a4f0:
    mov rsi, rbp
a_11a4f3:
    mov rdi, r12
a_11a4f6:
    call a_13855f
a_11a4fb:
    vmovss xmm0, dword ptr [rip + d_1858d4]
a_11a503:
    lea rdx, [rip + d_18669f]
a_11a50a:
    mov rsi, rbp
a_11a50d:
    mov rdi, r12
a_11a510:
    call a_13855f
a_11a515:
    vxorps xmm0, xmm0, xmm0
a_11a519:
    lea rdx, [rip + d_18591e]
a_11a520:
    mov rsi, rbp
a_11a523:
    mov rdi, r12
a_11a526:
    call a_13855f
a_11a52b:
    vxorps xmm0, xmm0, xmm0
a_11a52f:
    lea rdx, [rip + d_185576]
a_11a536:
    mov rsi, rbp
a_11a539:
    mov rdi, r12
a_11a53c:
    call a_13855f
a_11a541:
    xor ecx, ecx
a_11a543:
    lea rdx, [rip + d_18587c]
a_11a54a:
    mov rsi, rbp
a_11a54d:
    mov rdi, r12
a_11a550:
    call a_138681
a_11a555:
    mov ecx, 1
a_11a55a:
    lea rdx, [rip + d_187e3f]
a_11a561:
    mov rsi, rbp
a_11a564:
    mov rdi, r12
a_11a567:
    call a_138681
a_11a56c:
    mov rdi, rbp
a_11a56f:
    call a_11a2d2
a_11a574:
    mov rsi, qword ptr [rip + d_18a960]
a_11a57b:
    lea rdx, [rip + d_185886]
a_11a582:
    mov rdi, qword ptr [rip + d_18a9b0]
a_11a589:
    call a_11e562
a_11a58e:
    mov rdi, rax
a_11a591:
    mov r13, rax
a_11a594:
    call a_11e56c
a_11a599:
    lea rdi, [rip + d_185893]
a_11a5a0:
    mov r14, rax
a_11a5a3:
    xor eax, eax
a_11a5a5:
    call a_11e5a2
a_11a5aa:
    mov rdi, qword ptr [rip + d_18a9c0]
a_11a5b1:
    mov ecx, 2
a_11a5b6:
    lea rdx, [rip + d_1853f1]
a_11a5bd:
    mov rsi, r13
a_11a5c0:
    mov r15, rax
a_11a5c3:
    call a_11e7be
a_11a5c8:
    test rax, rax
a_11a5cb:
    .byte 0x74
    .byte (a_11a5eb - . - 1) & 0xff
a_11a5cd:
    test r14, r14
a_11a5d0:
    .byte 0x74
    .byte (a_11a5e1 - . - 1) & 0xff
a_11a5d2:
    mov edx, 0x989680
a_11a5d7:
    mov rsi, r15
a_11a5da:
    mov rdi, r14
a_11a5dd:
    call rax
a_11a5df:
    .byte 0xeb
    .byte (a_11a5eb - . - 1) & 0xff
a_11a5e1:
    mov esi, 0x989680
a_11a5e6:
    mov rdi, r15
a_11a5e9:
    call rax
a_11a5eb:
    mov edi, 0x40
a_11a5f0:
    call a_11c085
a_11a5f5:
    mov rdi, rax
a_11a5f8:
    mov r15, rax
a_11a5fb:
    call a_118ea8
a_11a600:
    mov rsi, qword ptr [rip + d_18a9c8]
a_11a607:
    lea rax, [rip + d_11a1ba]
a_11a60e:
    push rcx
a_11a60f:
    mov r9d, 5
a_11a615:
    push rax
a_11a616:
    lea r8, [rip + d_1858a9]
a_11a61d:
    lea rcx, [rip + d_185842]
a_11a624:
    lea rdx, [rip + d_18584d]
a_11a62b:
    mov rdi, r15
a_11a62e:
    mov qword ptr [rip + d_18a300], r15
a_11a635:
    call a_118dec
a_11a63a:
    lea rdi, [rip + d_185818]
a_11a641:
    xor eax, eax
a_11a643:
    call a_11e5a2
a_11a648:
    mov rdi, qword ptr [rip + d_18a9c0]
a_11a64f:
    mov rsi, r13
a_11a652:
    mov r8, rax
a_11a655:
    lea rcx, [rip + d_1858b2]
a_11a65c:
    mov rdx, r14
a_11a65f:
    call a_138cbb
a_11a664:
    mov rdi, r12
a_11a667:
    lea rdx, [rip + d_18583c]
a_11a66e:
    mov rcx, rax
a_11a671:
    mov rsi, rbp
a_11a674:
    call a_1385f1
a_11a679:
    mov rsi, qword ptr [rip + d_18a958]
a_11a680:
    lea rdx, [rip + d_18884a]
a_11a687:
    mov rdi, qword ptr [rip + d_18a9b0]
a_11a68e:
    call a_11e562
a_11a693:
    mov rdi, qword ptr [rip + d_18a9c0]
a_11a69a:
    mov ecx, 1
a_11a69f:
    mov rsi, rax
a_11a6a2:
    mov r13, qword ptr [rip + d_18a2f8]
a_11a6a9:
    lea rdx, [rip + d_185492]
a_11a6b0:
    mov r12, rax
a_11a6b3:
    call a_11e7be
a_11a6b8:
    pop rsi
a_11a6b9:
    test rax, rax
a_11a6bc:
    pop rdi
a_11a6bd:
    .byte 0x74
    .byte (a_11a6d3 - . - 1) & 0xff
a_11a6bf:
    test r13, r13
a_11a6c2:
    .byte 0x74
    .byte (a_11a6ce - . - 1) & 0xff
a_11a6c4:
    mov rsi, rbp
a_11a6c7:
    mov rdi, r13
a_11a6ca:
    call rax
a_11a6cc:
    .byte 0xeb
    .byte (a_11a6d3 - . - 1) & 0xff
a_11a6ce:
    mov rdi, rbp
a_11a6d1:
    call rax
a_11a6d3:
    mov rdi, qword ptr [rip + d_18a9c0]
a_11a6da:
    xor ecx, ecx
a_11a6dc:
    lea rdx, [rip + d_1858c1]
a_11a6e3:
    mov rsi, r12
a_11a6e6:
    call a_11e7be
a_11a6eb:
    test rax, rax
a_11a6ee:
    .byte 0x74
    .byte (a_11a6fe - . - 1) & 0xff
a_11a6f0:
    test rbp, rbp
a_11a6f3:
    .byte 0x74
    .byte (a_11a6fc - . - 1) & 0xff
a_11a6f5:
    mov rdi, rbp
a_11a6f8:
    call rax
a_11a6fa:
    .byte 0xeb
    .byte (a_11a6fe - . - 1) & 0xff
a_11a6fc:
    call rax
a_11a6fe:
    mov byte ptr [rip + d_18a308], 1
a_11a705:
    mov r12d, ebx
a_11a708:
    pop rdx
a_11a709:
    mov eax, r12d
a_11a70c:
    pop rbx
a_11a70d:
    pop rbp
a_11a70e:
    pop r12
a_11a710:
    pop r13
a_11a712:
    pop r14
a_11a714:
    pop r15
a_11a716:
    ret
