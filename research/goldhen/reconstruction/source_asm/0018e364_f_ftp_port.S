/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_18e364, "ax"
    .globl f_ftp_port
f_ftp_port:
a_18e364:
    endbr64
a_18e368:
    push r15
a_18e36a:
    push r14
a_18e36c:
    push r13
a_18e36e:
    push r12
a_18e370:
    push rbp
a_18e371:
    push rbx
a_18e372:
    sub rsp, 0x38
a_18e376:
    test rdi, rdi
a_18e379:
    lea r13, [rip + d_19305a]
a_18e380:
    .byte 0x74
    .byte (a_18e385 - . - 1) & 0xff
a_18e382:
    mov r13, rdi
a_18e385:
    call a_18d304
a_18e38a:
    test eax, eax
a_18e38c:
    .byte 0x0f, 0x85
    .long a_18e5f9 - . - 4
a_18e392:
    lea rax, [rip + 0x5b4b]
a_18e399:
    xor ecx, ecx
a_18e39b:
    mov edx, 1
a_18e3a0:
    mov esi, 2
a_18e3a5:
    lea rdi, [rip + d_19320d]
a_18e3ac:
    call qword ptr [rax]
a_18e3ae:
    lea rcx, [rsp + 8]
a_18e3b3:
    mov dword ptr [rip + 0x5aa3], eax
a_18e3b9:
    mov r8d, 4
a_18e3bf:
    mfence
a_18e3c2:
    mov dword ptr [rsp + 8], 1
a_18e3ca:
    lea rax, [rip + 0x5beb]
a_18e3d1:
    mov edx, 4
a_18e3d6:
    mov esi, 0xffff
a_18e3db:
    mov rax, qword ptr [rax]
a_18e3de:
    mov edi, dword ptr [rip + 0x5a78]
a_18e3e4:
    call rax
a_18e3e6:
    lea rax, [rip + 0x5b8f]
a_18e3ed:
    mov word ptr [rsp + 0x10], 0x210
a_18e3f4:
    xor edi, edi
a_18e3f6:
    call qword ptr [rax]
a_18e3f8:
    movzx edi, word ptr [rip + 0x5a6d]
a_18e3ff:
    mov dword ptr [rsp + 0x14], eax
a_18e403:
    lea rax, [rip + 0x5b1a]
a_18e40a:
    call qword ptr [rax]
a_18e40c:
    lea rsi, [rsp + 0x10]
a_18e411:
    mov edx, 0x10
a_18e416:
    mov word ptr [rsp + 0x12], ax
a_18e41b:
    lea rax, [rip + 0x5be2]
a_18e422:
    mov rax, qword ptr [rax]
a_18e425:
    mov edi, dword ptr [rip + 0x5a31]
a_18e42b:
    call rax
a_18e42d:
    test eax, eax
a_18e42f:
    .byte 0x0f, 0x88
    .long a_18e5e4 - . - 4
a_18e435:
    lea rax, [rip + 0x5c08]
a_18e43c:
    mov esi, 0x80
a_18e441:
    lea r14, [rsp + 0xc]
a_18e446:
    lea rbx, [rsp + 0x20]
a_18e44b:
    lea r12, [rip + d_193e4c]
a_18e452:
    mov rax, qword ptr [rax]
a_18e455:
    mov edi, dword ptr [rip + 0x5a01]
a_18e45b:
    call rax
a_18e45d:
    .byte 0x0f, 0x1f, 0x80, 0x00, 0x00, 0x00, 0x00
a_18e464:
    lea rax, [rip + 0x5c11]
a_18e46b:
    mov dword ptr [rsp + 0xc], 0x10
a_18e473:
    mov rdx, r14
a_18e476:
    mov rsi, rbx
a_18e479:
    mov rax, qword ptr [rax]
a_18e47c:
    mov edi, dword ptr [rip + 0x59da]
a_18e482:
    call rax
a_18e484:
    test eax, eax
a_18e486:
    mov r15d, eax
a_18e489:
    .byte 0x0f, 0x88
    .long a_18e5bc - . - 4
a_18e48f:
    lea rax, [rip + 0x5a7e]
a_18e496:
    mov esi, 1
a_18e49b:
    mov edi, 0xd80
a_18e4a0:
    call qword ptr [rax]
a_18e4a2:
    test rax, rax
a_18e4a5:
    mov rbp, rax
a_18e4a8:
    .byte 0x0f, 0x84
    .long a_18e588 - . - 4
a_18e4ae:
    lea rdi, [rax + 0x540]
a_18e4b5:
    mov dword ptr [rax + 8], r15d
a_18e4b9:
    mov dword ptr [rax + 0x34], 0
a_18e4c0:
    lea rax, [rip + 0x5ac5]
a_18e4c7:
    mov edx, 0x400
a_18e4cc:
    mov rsi, r13
a_18e4cf:
    call qword ptr [rax]
a_18e4d1:
    lea rax, [rip + 0x59ec]
a_18e4d8:
    lea rdi, [rbp + 0x14]
a_18e4dc:
    mov edx, 0x10
a_18e4e1:
    mov rsi, rbx
a_18e4e4:
    call qword ptr [rax]
a_18e4e6:
    vmovdqa xmm0, xmmword ptr [rip + d_193824]
a_18e4ee:
    movabs rax, 0x100000001
a_18e4f8:
    mov qword ptr [rbp + 0xd60], rax
a_18e4ff:
    lea rax, [rip + 0x5b4e]
a_18e506:
    mov dword ptr [rbp + 0xd68], 1
a_18e510:
    mov rdi, r12
a_18e513:
    vmovdqu xmmword ptr [rbp + 0xd50], xmm0
a_18e51b:
    call qword ptr [rax]
a_18e51d:
    mov rax, qword ptr [rip + 0x5930]
a_18e524:
    test rax, rax
a_18e527:
    .byte 0x74
    .byte (a_18e59c - . - 1) & 0xff
a_18e529:
    mov qword ptr [rbp + 0xd70], rax
a_18e530:
    mov qword ptr [rip + 0x591d], rbp
a_18e537:
    mov qword ptr [rax + 0xd78], rbp
a_18e53e:
    mov qword ptr [rbp + 0xd78], 0
a_18e549:
    lea rax, [rip + 0x5a84]
a_18e550:
    mov rdi, r12
a_18e553:
    call qword ptr [rax]
a_18e555:
    lea rax, [rip + 0x5af0]
a_18e55c:
    xor esi, esi
a_18e55e:
    lea r8, [rip + d_19320d]
a_18e565:
    mov rcx, rbp
a_18e568:
    lea rdx, [rip + 0x16ed]
a_18e56f:
    mov rdi, rbp
a_18e572:
    call qword ptr [rax]
a_18e574:
    test eax, eax
a_18e576:
    .byte 0x0f, 0x84
    .long a_18e464 - . - 4
a_18e57c:
    lea rax, [rip + 0x5b19]
a_18e583:
    mov rdi, rbp
a_18e586:
    call qword ptr [rax]
a_18e588:
    lea rax, [rip + 0x5a35]
a_18e58f:
    mov edi, r15d
a_18e592:
    call qword ptr [rax]
a_18e594:
    .byte 0xe9
    .long a_18e464 - . - 4
    .byte 0x0f, 0x1f, 0x00
a_18e59c:
    mov qword ptr [rip + 0x58b1], rbp
a_18e5a3:
    mov qword ptr [rbp + 0xd78], 0
a_18e5ae:
    mov qword ptr [rbp + 0xd70], 0
a_18e5b9:
    .byte 0xeb
    .byte (a_18e549 - . - 1) & 0xff
    .byte 0x90
a_18e5bc:
    lea rax, [rip + 0x5a01]
a_18e5c3:
    mov rax, qword ptr [rax]
a_18e5c6:
    mov edi, dword ptr [rip + 0x5890]
a_18e5cc:
    call rax
a_18e5ce:
    add rsp, 0x38
a_18e5d2:
    xor eax, eax
a_18e5d4:
    pop rbx
a_18e5d5:
    pop rbp
a_18e5d6:
    pop r12
a_18e5d8:
    pop r13
a_18e5da:
    pop r14
a_18e5dc:
    pop r15
a_18e5de:
    ret
    .byte 0x0f, 0x1f, 0x44, 0x00, 0x00
a_18e5e4:
    movzx esi, word ptr [rip + 0x5881]
a_18e5eb:
    lea rdi, [rip + d_1931d8]
a_18e5f2:
    xor eax, eax
a_18e5f4:
    call a_1920e4
a_18e5f9:
    lea rax, [rip + 0x587c]
a_18e600:
    mov dword ptr [rax], 0
a_18e606:
    mfence
a_18e609:
    .byte 0xeb
    .byte (a_18e5ce - . - 1) & 0xff
