/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_19137c, "ax"
    .globl f_open_connection_closed_transfer
f_open_connection_closed_transfer:
    .globl a_19137c
a_19137c:
    push r15
a_19137e:
    push r14
a_191380:
    push r13
a_191382:
    push r12
a_191384:
    push rbp
a_191385:
    push rbx
a_191386:
    lea r11, [rsp - 0x20000]
a_19138e:
    sub rsp, 0x1000
a_191395:
    or dword ptr [rsp], 0
a_191399:
    cmp rsp, r11
a_19139c:
    .byte 0x75
    .byte (a_19138e - . - 1) & 0xff
a_19139e:
    sub rsp, 0x28
a_1913a2:
    xor edx, edx
a_1913a4:
    mov qword ptr [rsp + 8], rdi
a_1913a9:
    mov rdi, rsi
a_1913ac:
    xor esi, esi
a_1913ae:
    call a_18c83c
a_1913b3:
    test eax, eax
a_1913b5:
    mov dword ptr [rsp + 0x14], eax
a_1913b9:
    .byte 0x0f, 0x88
    .long a_191564 - . - 4
a_1913bf:
    lea rbp, [rip + 0x2b76]
a_1913c6:
    lea r12, [rip + d_1936ec]
a_1913cd:
    lea rax, [rip + 0x2c88]
a_1913d4:
    mov rdi, r12
a_1913d7:
    mov rbx, qword ptr [rbp]
a_1913db:
    call qword ptr [rax]
a_1913dd:
    mov r15, qword ptr [rsp + 8]
a_1913e2:
    mov ecx, 0x20000
a_1913e7:
    mov rdx, rax
a_1913ea:
    mov rsi, r12
a_1913ed:
    mov edi, dword ptr [r15 + 8]
a_1913f1:
    call rbx
a_1913f3:
    mov rdi, r15
a_1913f6:
    call a_18eca4
a_1913fb:
    test eax, eax
a_1913fd:
    .byte 0x0f, 0x88
    .long a_1915aa - . - 4
a_191403:
    mov rax, qword ptr [rsp + 8]
a_191408:
    mov r14d, dword ptr [rax + 0x10]
a_19140c:
    cmp dword ptr [rax + 0x34], 1
a_191410:
    cmove r14d, dword ptr [rax + 0xc]
a_191415:
    lea rax, [rsp + 0x20]
a_19141a:
    mov qword ptr [rsp], rax
a_19141e:
    mov rsi, qword ptr [rsp]
a_191422:
    mov edx, 0x20000
a_191427:
    mov edi, dword ptr [rsp + 0x14]
a_19142b:
    call a_18c824
a_191430:
    test eax, eax
a_191432:
    mov qword ptr [rsp + 0x18], rax
a_191437:
    mov r12d, eax
a_19143a:
    .byte 0x0f, 0x8e
    .long a_1915f0 - . - 4
a_191440:
    mov r13, qword ptr [rsp]
a_191444:
    xor ebx, ebx
a_191446:
    xor edx, edx
a_191448:
    mov r15d, r14d
a_19144b:
    mov r8d, r12d
a_19144e:
    .byte 0xeb
    .byte (a_19145c - . - 1) & 0xff
    .byte 0x0f, 0x1f, 0x40, 0x00
a_191454:
    inc r13
a_191457:
    cmp r8d, ebx
a_19145a:
    .byte 0x74
    .byte (a_1914ad - . - 1) & 0xff
a_19145c:
    mov r12d, ebx
a_19145f:
    inc ebx
a_191461:
    cmp byte ptr [r13], 0xa
a_191466:
    mov rax, qword ptr [rbp]
a_19146a:
    .byte 0x75
    .byte (a_191454 - . - 1) & 0xff
a_19146c:
    mov r14d, ebx
a_19146f:
    movsxd rsi, edx
a_191472:
    sub r14d, edx
a_191475:
    add rsi, qword ptr [rsp]
a_191479:
    movsxd r9, r14d
a_19147c:
    mov byte ptr [r13], 0xd
a_191481:
    mov ecx, 0x20000
a_191486:
    mov dword ptr [rsp + 0x10], r8d
a_19148b:
    mov rdx, r9
a_19148e:
    mov edi, r15d
a_191491:
    call rax
a_191493:
    mov r8d, dword ptr [rsp + 0x10]
a_191498:
    cmp r14d, eax
a_19149b:
    .byte 0x75
    .byte (a_1914e4 - . - 1) & 0xff
a_19149d:
    mov byte ptr [r13], 0xa
a_1914a2:
    inc r13
a_1914a5:
    cmp r8d, ebx
a_1914a8:
    movsxd rdx, r12d
a_1914ab:
    .byte 0x75
    .byte (a_19145c - . - 1) & 0xff
a_1914ad:
    mov r13d, dword ptr [rsp + 0x18]
a_1914b2:
    mov ecx, 0x20000
a_1914b7:
    mov rax, qword ptr [rsp]
a_1914bb:
    mov edi, r15d
a_1914be:
    mov r14d, r15d
a_1914c1:
    sub r13d, edx
a_1914c4:
    movsxd r8, r13d
a_1914c7:
    lea rsi, [rax + rdx]
a_1914cb:
    mov rdx, r8
a_1914ce:
    call qword ptr [rbp]
a_1914d1:
    cmp r13d, eax
a_1914d4:
    .byte 0x0f, 0x84
    .long a_19141e - . - 4
a_1914da:
    .byte 0x66, 0x2e, 0x0f, 0x1f, 0x84, 0x00, 0x00, 0x00, 0x00, 0x00
a_1914e4:
    mov edi, dword ptr [rsp + 0x14]
a_1914e8:
    call a_18c848
a_1914ed:
    mov r15, qword ptr [rsp + 8]
a_1914f2:
    mov edx, dword ptr [r15 + 0x34]
a_1914f6:
    test edx, edx
a_1914f8:
    .byte 0x74
    .byte (a_191524 - . - 1) & 0xff
a_1914fa:
    lea rbx, [rip + 0x2ac3]
a_191501:
    mov edi, dword ptr [r15 + 0xc]
a_191505:
    call qword ptr [rbx]
a_191507:
    cmp dword ptr [r15 + 0x34], 2
a_19150c:
    .byte 0x75
    .byte (a_191518 - . - 1) & 0xff
a_19150e:
    mov rax, qword ptr [rsp + 8]
a_191513:
    mov edi, dword ptr [rax + 0x10]
a_191516:
    call qword ptr [rbx]
a_191518:
    mov rax, qword ptr [rsp + 8]
a_19151d:
    mov dword ptr [rax + 0x34], 0
a_191524:
    lea rax, [rip + 0x2b31]
a_19152b:
    mov rbx, qword ptr [rbp]
a_19152f:
    lea rbp, [rip + d_193764]
a_191536:
    mov rdi, rbp
a_191539:
    call qword ptr [rax]
a_19153b:
    mov rdx, rax
a_19153e:
    mov rax, qword ptr [rsp + 8]
a_191543:
    mov rsi, rbp
a_191546:
    mov ecx, 0x20000
a_19154b:
    mov edi, dword ptr [rax + 8]
a_19154e:
    call rbx
a_191550:
    add rsp, 0x20028
a_191557:
    pop rbx
a_191558:
    pop rbp
a_191559:
    pop r12
a_19155b:
    pop r13
a_19155d:
    pop r14
a_19155f:
    pop r15
a_191561:
    ret
    .byte 0x66, 0x90
a_191564:
    lea rax, [rip + 0x29d1]
a_19156b:
    lea rbp, [rip + d_1933e4]
a_191572:
    mov rdi, rbp
a_191575:
    mov rbx, qword ptr [rax]
a_191578:
    lea rax, [rip + 0x2add]
a_19157f:
    call qword ptr [rax]
a_191581:
    mov rsi, rbp
a_191584:
    mov ecx, 0x20000
a_191589:
    mov rdx, rax
a_19158c:
    mov rax, qword ptr [rsp + 8]
a_191591:
    mov edi, dword ptr [rax + 8]
a_191594:
    add rsp, 0x20028
a_19159b:
    mov rax, rbx
a_19159e:
    pop rbx
a_19159f:
    pop rbp
a_1915a0:
    pop r12
a_1915a2:
    pop r13
a_1915a4:
    pop r14
a_1915a6:
    pop r15
a_1915a8:
    jmp rax
a_1915aa:
    lea rax, [rip + 0x2aab]
a_1915b1:
    mov rbx, qword ptr [rbp]
a_1915b5:
    lea rbp, [rip + d_19367c]
a_1915bc:
    mov rdi, rbp
a_1915bf:
    call qword ptr [rax]
a_1915c1:
    mov rsi, rbp
a_1915c4:
    mov ecx, 0x20000
a_1915c9:
    mov rdx, rax
a_1915cc:
    mov rax, qword ptr [rsp + 8]
a_1915d1:
    mov edi, dword ptr [rax + 8]
a_1915d4:
    call rbx
a_1915d6:
    mov edi, dword ptr [rsp + 0x14]
a_1915da:
    add rsp, 0x20028
a_1915e1:
    pop rbx
a_1915e2:
    pop rbp
a_1915e3:
    pop r12
a_1915e5:
    pop r13
a_1915e7:
    pop r14
a_1915e9:
    pop r15
a_1915eb:
    jmp a_18c848
a_1915f0:
    mov edi, dword ptr [rsp + 0x14]
a_1915f4:
    call a_18c848
a_1915f9:
    mov r15, qword ptr [rsp + 8]
a_1915fe:
    mov eax, dword ptr [r15 + 0x34]
a_191602:
    test eax, eax
a_191604:
    .byte 0x74
    .byte (a_191630 - . - 1) & 0xff
a_191606:
    lea rbx, [rip + 0x29b7]
a_19160d:
    mov edi, dword ptr [r15 + 0xc]
a_191611:
    call qword ptr [rbx]
a_191613:
    cmp dword ptr [r15 + 0x34], 2
a_191618:
    .byte 0x75
    .byte (a_191624 - . - 1) & 0xff
a_19161a:
    mov rax, qword ptr [rsp + 8]
a_19161f:
    mov edi, dword ptr [rax + 0x10]
a_191622:
    call qword ptr [rbx]
a_191624:
    mov rax, qword ptr [rsp + 8]
a_191629:
    mov dword ptr [rax + 0x34], 0
a_191630:
    lea rax, [rip + 0x2a25]
a_191637:
    test r12d, r12d
a_19163a:
    mov rbx, qword ptr [rbp]
a_19163e:
    lea rbp, [rip + d_1934e4]
a_191645:
    mov rax, qword ptr [rax]
a_191648:
    .byte 0x75
    .byte (a_191651 - . - 1) & 0xff
a_19164a:
    lea rbp, [rip + d_1936a4]
a_191651:
    mov rdi, rbp
a_191654:
    call rax
a_191656:
    .byte 0xe9
    .long a_19153b - . - 4
