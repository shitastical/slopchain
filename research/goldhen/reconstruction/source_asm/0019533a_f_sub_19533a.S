/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_19533a, "ax"
    .globl f_sub_19533a
f_sub_19533a:
    .globl a_19533a
a_19533a:
    endbr64
a_19533e:
    push r15
a_195340:
    push r14
a_195342:
    push r13
a_195344:
    push r12
a_195346:
    push rbp
a_195347:
    push rbx
a_195348:
    sub rsp, 0x28
a_19534c:
    mov qword ptr [rsp], rdi
a_195350:
    mov rdi, rsi
a_195353:
    lea rsi, [rip + d_1960a5]
a_19535a:
    call qword ptr [rip + 0x179c]
a_195360:
    mov r15, rax
a_195363:
    xor eax, eax
a_195365:
    test r15, r15
a_195368:
    .byte 0x0f, 0x84
    .long a_1955e9 - . - 4
a_19536e:
    mov edi, 0x80
a_195373:
    xor ebx, ebx
a_195375:
    call qword ptr [rip + d_196ab4]
a_19537b:
    mov edx, 0x80
a_195380:
    xor esi, esi
a_195382:
    mov rbp, rax
a_195385:
    mov rdi, rax
a_195388:
    call qword ptr [rip + 0x1776]
a_19538e:
    mov dword ptr [rsp + 8], 0x80
a_195396:
    xor r13d, r13d
a_195399:
    xor r8d, r8d
a_19539c:
    xor r12d, r12d
a_19539f:
    xor r14d, r14d
a_1953a2:
    mov rdi, r15
a_1953a5:
    mov dword ptr [rsp + 0xc], r8d
a_1953aa:
    call qword ptr [rip + 0x176c]
a_1953b0:
    mov edi, eax
a_1953b2:
    mov ecx, eax
a_1953b4:
    call a_195318
a_1953b9:
    cmp eax, ecx
a_1953bb:
    .byte 0x0f, 0x84
    .long a_1955b4 - . - 4
a_1953c1:
    cmp ecx, 0xd
a_1953c4:
    mov r8d, dword ptr [rsp + 0xc]
a_1953c9:
    .byte 0x74
    .byte (a_1953a2 - . - 1) & 0xff
a_1953cb:
    mov eax, dword ptr [rsp + 8]
a_1953cf:
    dec eax
a_1953d1:
    cmp eax, r12d
a_1953d4:
    .byte 0x7f
    .byte (a_195440 - . - 1) & 0xff
a_1953d6:
    mov edx, dword ptr [rsp + 8]
a_1953da:
    xor r9d, r9d
a_1953dd:
    sub edx, -0x80
a_1953e0:
    test r13, r13
a_1953e3:
    mov dword ptr [rsp + 8], edx
a_1953e7:
    .byte 0x74
    .byte (a_1953ef - . - 1) & 0xff
a_1953e9:
    mov r9, r13
a_1953ec:
    sub r9, rbp
a_1953ef:
    mov dword ptr [rsp + 0x1c], r8d
a_1953f4:
    movsxd rsi, edx
a_1953f7:
    mov dword ptr [rsp + 0x18], ecx
a_1953fb:
    mov rdi, rbp
a_1953fe:
    mov qword ptr [rsp + 0x10], r9
a_195403:
    mov dword ptr [rsp + 0xc], edx
a_195407:
    call qword ptr [rip + 0x16e7]
a_19540d:
    mov edx, dword ptr [rsp + 0xc]
a_195411:
    movsxd rdi, r12d
a_195414:
    add rdi, rax
a_195417:
    xor esi, esi
a_195419:
    mov rbp, rax
a_19541c:
    sub edx, r12d
a_19541f:
    movsxd rdx, edx
a_195422:
    call qword ptr [rip + 0x16dc]
a_195428:
    test r13, r13
a_19542b:
    mov ecx, dword ptr [rsp + 0x18]
a_19542f:
    mov r8d, dword ptr [rsp + 0x1c]
a_195434:
    .byte 0x74
    .byte (a_195440 - . - 1) & 0xff
a_195436:
    mov r9, qword ptr [rsp + 0x10]
a_19543b:
    lea r13, [rbp + r9]
a_195440:
    cmp ecx, 0x3b
a_195443:
    .byte 0x74
    .byte (a_1954a5 - . - 1) & 0xff
a_195445:
    .byte 0x7f
    .byte (a_19545c - . - 1) & 0xff
a_195447:
    cmp ecx, 0xa
a_19544a:
    .byte 0x74
    .byte (a_1954b1 - . - 1) & 0xff
a_19544c:
    cmp ecx, 0x20
a_19544f:
    .byte 0x74
    .byte (a_19547c - . - 1) & 0xff
a_195451:
    cmp ecx, -1
a_195454:
    .byte 0x0f, 0x85
    .long a_195564 - . - 4
a_19545a:
    .byte 0xeb
    .byte (a_1954b1 - . - 1) & 0xff
a_19545c:
    cmp ecx, 0x5b
a_19545f:
    .byte 0x0f, 0x84
    .long a_19539f - . - 4
a_195465:
    cmp ecx, 0x5d
a_195468:
    .byte 0x0f, 0x84
    .long a_19552e - . - 4
a_19546e:
    cmp ecx, 0x3d
a_195471:
    .byte 0x0f, 0x84
    .long a_19555e - . - 4
a_195477:
    .byte 0xe9
    .long a_195564 - . - 4
a_19547c:
    cmp r14d, 2
a_195480:
    .byte 0x75
    .byte (a_195489 - . - 1) & 0xff
a_195482:
    cmp byte ptr [r13], 1
a_195487:
    .byte 0xeb
    .byte (a_19548d - . - 1) & 0xff
a_195489:
    cmp byte ptr [rbp], 1
a_19548d:
    sbb r8d, -1
a_195491:
    .byte 0xe9
    .long a_1953a2 - . - 4
a_195496:
    cmp eax, ecx
a_195498:
    .byte 0x74
    .byte (a_1954b1 - . - 1) & 0xff
a_19549a:
    mov rdi, r15
a_19549d:
    call qword ptr [rip + 0x1679]
a_1954a3:
    mov ecx, eax
a_1954a5:
    mov edi, ecx
a_1954a7:
    call a_195318
a_1954ac:
    cmp ecx, 0xa
a_1954af:
    .byte 0x75
    .byte (a_195496 - . - 1) & 0xff
a_1954b1:
    cmp r14d, 2
a_1954b5:
    .byte 0x75
    .byte (a_1954e2 - . - 1) & 0xff
a_1954b7:
    test rbx, rbx
a_1954ba:
    .byte 0x75
    .byte (a_1954cf - . - 1) & 0xff
a_1954bc:
    mov rdi, qword ptr [rsp]
a_1954c0:
    lea rsi, [rip + d_196571]
a_1954c7:
    call a_19513c
a_1954cc:
    mov rbx, rax
a_1954cf:
    mov rdx, r13
a_1954d2:
    mov rsi, rbp
a_1954d5:
    mov rdi, rbx
a_1954d8:
    xor r13d, r13d
a_1954db:
    call a_1951c7
a_1954e0:
    .byte 0xeb
    .byte (a_19553d - . - 1) & 0xff
a_1954e2:
    mov rdi, rbp
a_1954e5:
    call qword ptr [rip + 0x1659]
a_1954eb:
    cmp rax, 1
a_1954ef:
    .byte 0x76
    .byte (a_1954fc - . - 1) & 0xff
a_1954f1:
    test r12d, r12d
a_1954f4:
    .byte 0x74
    .byte (a_1954fc - . - 1) & 0xff
a_1954f6:
    cmp r14d, 1
a_1954fa:
    .byte 0x74
    .byte (a_195502 - . - 1) & 0xff
a_1954fc:
    cmp r14d, 3
a_195500:
    .byte 0x75
    .byte (a_19553d - . - 1) & 0xff
a_195502:
    test rbx, rbx
a_195505:
    .byte 0x75
    .byte (a_19551a - . - 1) & 0xff
a_195507:
    mov rdi, qword ptr [rsp]
a_19550b:
    lea rsi, [rip + d_196571]
a_195512:
    call a_19513c
a_195517:
    mov rbx, rax
a_19551a:
    lea rdx, [rip + d_196571]
a_195521:
    mov rsi, rbp
a_195524:
    mov rdi, rbx
a_195527:
    call a_1951c7
a_19552c:
    .byte 0xeb
    .byte (a_19553d - . - 1) & 0xff
a_19552e:
    mov rdi, qword ptr [rsp]
a_195532:
    mov rsi, rbp
a_195535:
    call a_19513c
a_19553a:
    mov rbx, rax
a_19553d:
    movsxd rdx, dword ptr [rsp + 8]
a_195542:
    xor esi, esi
a_195544:
    mov rdi, rbp
a_195547:
    xor r12d, r12d
a_19554a:
    mov r14d, 1
a_195550:
    call qword ptr [rip + 0x15ae]
a_195556:
    xor r8d, r8d
a_195559:
    .byte 0xe9
    .long a_1953a2 - . - 4
a_19555e:
    cmp r14d, 1
a_195562:
    .byte 0x74
    .byte (a_19556f - . - 1) & 0xff
a_195564:
    movsxd rax, r12d
a_195567:
    movsxd rdx, r8d
a_19556a:
    add rdx, rax
a_19556d:
    .byte 0xeb
    .byte (a_195594 - . - 1) & 0xff
a_19556f:
    lea eax, [r12 + 1]
a_195574:
    movsxd r12, r12d
a_195577:
    movsxd r13, eax
a_19557a:
    mov byte ptr [rbp + r12], 0
a_195580:
    add r13, rbp
a_195583:
    mov r12d, eax
a_195586:
    xor r8d, r8d
a_195589:
    mov r14d, 2
a_19558f:
    .byte 0xe9
    .long a_1953a2 - . - 4
a_195594:
    cmp rax, rdx
a_195597:
    .byte 0x74
    .byte (a_1955a3 - . - 1) & 0xff
a_195599:
    mov byte ptr [rbp + rax], 0x20
a_19559e:
    inc rax
a_1955a1:
    .byte 0xeb
    .byte (a_195594 - . - 1) & 0xff
a_1955a3:
    lea r12d, [r12 + r8 + 1]
a_1955a8:
    mov byte ptr [rbp + rax], cl
a_1955ac:
    xor r8d, r8d
a_1955af:
    .byte 0xe9
    .long a_1953a2 - . - 4
a_1955b4:
    mov rdi, rbp
a_1955b7:
    call qword ptr [rip + 0x158f]
a_1955bd:
    mov rdi, r15
a_1955c0:
    call qword ptr [rip + d_196abc]
a_1955c6:
    test eax, eax
a_1955c8:
    .byte 0x75
    .byte (a_1955de - . - 1) & 0xff
a_1955ca:
    mov rdi, r15
a_1955cd:
    mov rbx, qword ptr [rip + 0x1550]
a_1955d4:
    call qword ptr [rip + 0x1562]
a_1955da:
    mov edi, eax
a_1955dc:
    call rbx
a_1955de:
    mov rdi, r15
a_1955e1:
    call qword ptr [rip + 0x1525]
a_1955e7:
    mov al, 1
a_1955e9:
    add rsp, 0x28
a_1955ed:
    pop rbx
a_1955ee:
    pop rbp
a_1955ef:
    pop r12
a_1955f1:
    pop r13
a_1955f3:
    pop r14
a_1955f5:
    pop r15
a_1955f7:
    ret
