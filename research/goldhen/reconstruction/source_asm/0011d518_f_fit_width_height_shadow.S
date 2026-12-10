/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11d518, "ax"
    .globl f_fit_width_height_shadow
f_fit_width_height_shadow:
    .globl a_11d518
a_11d518:
    endbr64
a_11d51c:
    push r15
a_11d51e:
    push r14
a_11d520:
    push r13
a_11d522:
    push r12
a_11d524:
    push rbp
a_11d525:
    push rbx
a_11d526:
    sub rsp, 0x28
a_11d52a:
    mov r12d, r8d
a_11d52d:
    mov r13d, r9d
a_11d530:
    mov r8d, dword ptr [rsp + 0x60]
a_11d535:
    mov r9d, dword ptr [rsp + 0x68]
a_11d53a:
    mov rbx, rdi
a_11d53d:
    vmovss dword ptr [rsp + 4], xmm4
a_11d543:
    mov ebp, ecx
a_11d545:
    vmovss dword ptr [rsp], xmm5
a_11d54a:
    mov r15, rsi
a_11d54d:
    mov dword ptr [rsp + 0x14], r8d
a_11d552:
    mov r14, rdx
a_11d555:
    mov dword ptr [rsp + 0x10], r9d
a_11d55a:
    vmovss dword ptr [rsp + 0xc], xmm2
a_11d560:
    vmovss dword ptr [rsp + 8], xmm3
a_11d566:
    vmovss dword ptr [rsp + 0x1c], xmm0
a_11d56c:
    vmovss dword ptr [rsp + 0x18], xmm1
a_11d572:
    call a_1288ac
a_11d577:
    mov rsi, qword ptr [rip + d_18a958]
a_11d57e:
    lea rdx, [rip + d_185414]
a_11d585:
    mov rdi, qword ptr [rip + d_18a9b0]
a_11d58c:
    call a_11e562
a_11d591:
    mov qword ptr [rbx + 0x38], rax
a_11d595:
    mov rdi, rax
a_11d598:
    call a_11e56c
a_11d59d:
    mov qword ptr [rbx], rax
a_11d5a0:
    mov rdi, rax
a_11d5a3:
    call qword ptr [rip + d_18a420]
a_11d5a9:
    mov rdi, r15
a_11d5ac:
    xor eax, eax
a_11d5ae:
    call a_11e5a2
a_11d5b3:
    mov rdi, qword ptr [rbx]
a_11d5b6:
    lea rsi, [rip + d_185d39]
a_11d5bd:
    mov rdx, rax
a_11d5c0:
    call a_138534
a_11d5c5:
    vmovss xmm1, dword ptr [rsp + 0x18]
a_11d5cb:
    mov rdi, rbx
a_11d5ce:
    vmovss xmm0, dword ptr [rsp + 0x1c]
a_11d5d4:
    call a_11d3b0
a_11d5d9:
    mov rdi, r14
a_11d5dc:
    xor eax, eax
a_11d5de:
    call a_11e5a2
a_11d5e3:
    mov rsi, qword ptr [rbx]
a_11d5e6:
    lea rdx, [rip + d_188dc3]
a_11d5ed:
    mov rdi, qword ptr [rbx + 0x38]
a_11d5f1:
    mov rcx, rax
a_11d5f4:
    call a_1381ec
a_11d5f9:
    vmovss xmm0, dword ptr [rbx + 0x18]
a_11d5fe:
    mov rdi, rbx
a_11d601:
    vmovss xmm1, dword ptr [rbx + 0x1c]
a_11d606:
    call a_11d3b0
a_11d60b:
    mov ecx, r13d
a_11d60e:
    mov edx, r12d
a_11d611:
    mov esi, ebp
a_11d613:
    mov rdi, rbx
a_11d616:
    call a_11d276
a_11d61b:
    mov edx, dword ptr [rsp + 0x10]
a_11d61f:
    mov rdi, rbx
a_11d622:
    mov esi, dword ptr [rsp + 0x14]
a_11d626:
    call a_11d434
a_11d62b:
    vmovss xmm7, dword ptr [rsp + 8]
a_11d631:
    mov rdi, rbx
a_11d634:
    vmovss xmm6, dword ptr [rsp + 0xc]
a_11d63a:
    vmovss xmm3, dword ptr [rsp]
a_11d63f:
    vmovss xmm2, dword ptr [rsp + 4]
a_11d645:
    vmovss xmm1, xmm7, xmm7
a_11d649:
    vmovss xmm0, xmm6, xmm6
a_11d64d:
    call a_11d29c
a_11d652:
    mov rdi, qword ptr [rbx]
a_11d655:
    mov edx, 1
a_11d65a:
    lea rsi, [rip + d_1866b8]
a_11d661:
    call a_1386e0
a_11d666:
    mov rdi, qword ptr [rbx]
a_11d669:
    lea rsi, [rip + d_18542f]
a_11d670:
    mov edx, 1
a_11d675:
    call a_1386e0
a_11d67a:
    vxorps xmm2, xmm2, xmm2
a_11d67e:
    vmovss xmm1, xmm2, xmm2
a_11d682:
    vmovss xmm0, xmm2, xmm2
a_11d686:
    call a_11d2f6
a_11d68b:
    mov rsi, qword ptr [rbx]
a_11d68e:
    test rsi, rsi
a_11d691:
    .byte 0x74
    .byte (a_11d6b2 - . - 1) & 0xff
a_11d693:
    mov rcx, rax
a_11d696:
    mov rax, qword ptr [rsi]
a_11d699:
    test rax, rax
a_11d69c:
    .byte 0x74
    .byte (a_11d6b2 - . - 1) & 0xff
a_11d69e:
    mov rdi, qword ptr [rax]
a_11d6a1:
    test rdi, rdi
a_11d6a4:
    .byte 0x74
    .byte (a_11d6b2 - . - 1) & 0xff
a_11d6a6:
    lea rdx, [rip + d_185424]
a_11d6ad:
    call a_1385f1
a_11d6b2:
    mov rdi, qword ptr [rbx]
a_11d6b5:
    xor edx, edx
a_11d6b7:
    lea rsi, [rip + d_18543f]
a_11d6be:
    call a_1386e0
a_11d6c3:
    mov rdi, qword ptr [rbx]
a_11d6c6:
    xor edx, edx
a_11d6c8:
    lea rsi, [rip + d_185451]
a_11d6cf:
    call a_1386e0
a_11d6d4:
    mov rsi, qword ptr [rbx]
a_11d6d7:
    test rsi, rsi
a_11d6da:
    .byte 0x74
    .byte (a_11d70b - . - 1) & 0xff
a_11d6dc:
    mov rax, qword ptr [rsi]
a_11d6df:
    test rax, rax
a_11d6e2:
    .byte 0x74
    .byte (a_11d70b - . - 1) & 0xff
a_11d6e4:
    mov rdi, qword ptr [rax]
a_11d6e7:
    test rdi, rdi
a_11d6ea:
    .byte 0x74
    .byte (a_11d70b - . - 1) & 0xff
a_11d6ec:
    add rsp, 0x28
a_11d6f0:
    mov ecx, 1
a_11d6f5:
    pop rbx
a_11d6f6:
    lea rdx, [rip + d_185469]
a_11d6fd:
    pop rbp
a_11d6fe:
    pop r12
a_11d700:
    pop r13
a_11d702:
    pop r14
a_11d704:
    pop r15
a_11d706:
    jmp a_13870b
a_11d70b:
    add rsp, 0x28
a_11d70f:
    pop rbx
a_11d710:
    pop rbp
a_11d711:
    pop r12
a_11d713:
    pop r13
a_11d715:
    pop r14
a_11d717:
    pop r15
a_11d719:
    ret
