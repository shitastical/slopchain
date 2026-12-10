/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_104425, "ax"
    .globl f_libkernel_sprx_web_104425
f_libkernel_sprx_web_104425:
    .globl a_104425
a_104425:
    endbr64
a_104429:
    push r15
a_10442b:
    push r14
a_10442d:
    push r13
a_10442f:
    push r12
a_104431:
    push rbp
a_104432:
    push rbx
a_104433:
    sub rsp, 0x218
a_10443a:
    mov eax, dword ptr [rip + d_18bc04]
a_104440:
    mov byte ptr [rsp + 0xc], dl
a_104444:
    xor ecx, ecx
a_104446:
    mov r14, rsi
a_104449:
    lea rsi, [rsp + 0x20]
a_10444e:
    mov qword ptr [rsp + 0x20], 0
a_104457:
    lea r12d, [rax + 0x83fff]
a_10445e:
    mov qword ptr [rsp + 0x28], 0
a_104467:
    and r12d, 0xffffc000
a_10446e:
    mov qword ptr [rsp + 0x30], 0
a_104477:
    movsxd r12, r12d
a_10447a:
    mov qword ptr [rsp + 0x38], 0
a_104483:
    mov rdx, r12
a_104486:
    mov byte ptr [rsp + 0x1f], 0
a_10448b:
    mov qword ptr [rsp + 0x40], 0
a_104494:
    mov rbp, rdi
a_104497:
    call a_103d45
a_10449c:
    test eax, eax
a_10449e:
    .byte 0x0f, 0x85
    .long a_104693 - . - 4
a_1044a4:
    xor ecx, ecx
a_1044a6:
    lea rsi, [rsp + 0x28]
a_1044ab:
    mov edx, 0x80000
a_1044b0:
    mov rdi, rbp
a_1044b3:
    call a_103d45
a_1044b8:
    mov rbx, qword ptr [rsp + 0x20]
a_1044bd:
    test eax, eax
a_1044bf:
    .byte 0x0f, 0x85
    .long a_104693 - . - 4
a_1044c5:
    movsxd rdx, dword ptr [rip + d_18bc04]
a_1044cc:
    lea r13, [rsp + 0x30]
a_1044d1:
    mov r8, r13
a_1044d4:
    lea rcx, [rip + d_18b984]
a_1044db:
    mov rsi, rbx
a_1044de:
    mov rdi, rbp
a_1044e1:
    call a_103d36
a_1044e6:
    test eax, eax
a_1044e8:
    .byte 0x0f, 0x85
    .long a_104693 - . - 4
a_1044ee:
    mov rax, qword ptr [rbp + 0x340]
a_1044f5:
    mov r15, qword ptr [rax]
a_1044f8:
    xor eax, eax
a_1044fa:
    call a_113620
a_1044ff:
    lea rdi, [rsp + 0x48]
a_104504:
    movzx esi, ax
a_104507:
    call a_105ffe
a_10450c:
    test r15, r15
a_10450f:
    .byte 0x0f, 0x84
    .long a_10459f - . - 4
a_104515:
    mov rdi, qword ptr [r15 + 8]
a_104519:
    call a_105f0c
a_10451e:
    mov edx, 0x12
a_104523:
    lea rsi, [rip + d_19aefb]
a_10452a:
    mov rdi, rax
a_10452d:
    mov qword ptr [rsp], rax
a_104531:
    call qword ptr [rip + 0x98429]
a_104537:
    mov rdi, qword ptr [rsp]
a_10453b:
    test eax, eax
a_10453d:
    .byte 0x75
    .byte (a_104548 - . - 1) & 0xff
a_10453f:
    mov eax, dword ptr [rsp + 0x1d8]
a_104546:
    .byte 0xeb
    .byte (a_10456d - . - 1) & 0xff
a_104548:
    mov qword ptr [rsp], rdi
a_10454c:
    mov edx, 0x12
a_104551:
    lea rsi, [rip + d_19af0e]
a_104558:
    call qword ptr [rip + 0x98402]
a_10455e:
    mov rdi, qword ptr [rsp]
a_104562:
    test eax, eax
a_104564:
    .byte 0x75
    .byte (a_104578 - . - 1) & 0xff
a_104566:
    mov eax, dword ptr [rsp + 0x1d4]
a_10456d:
    add rax, qword ptr [r15 + 0x30]
a_104571:
    mov qword ptr [rsp + 0x38], rax
a_104576:
    .byte 0xeb
    .byte (a_10459f - . - 1) & 0xff
a_104578:
    mov edx, 0xe
a_10457d:
    lea rsi, [rip + d_19af21]
a_104584:
    call qword ptr [rip + 0x983d6]
a_10458a:
    test eax, eax
a_10458c:
    .byte 0x75
    .byte (a_104597 - . - 1) & 0xff
a_10458e:
    mov eax, dword ptr [rsp + 0x1d0]
a_104595:
    .byte 0xeb
    .byte (a_10456d - . - 1) & 0xff
a_104597:
    mov r15, qword ptr [r15]
a_10459a:
    .byte 0xe9
    .long a_10450c - . - 4
a_10459f:
    cmp qword ptr [rsp + 0x38], 0
a_1045a5:
    .byte 0x0f, 0x84
    .long a_104693 - . - 4
a_1045ab:
    mov rdi, r14
a_1045ae:
    call qword ptr [rip + 0x9839c]
a_1045b4:
    lea rsi, [rbx + 0x15]
a_1045b8:
    mov r8, r13
a_1045bb:
    mov rdx, rax
a_1045be:
    mov rcx, r14
a_1045c1:
    mov rdi, rbp
a_1045c4:
    call a_103d36
a_1045c9:
    test eax, eax
a_1045cb:
    .byte 0x0f, 0x85
    .long a_104693 - . - 4
a_1045d1:
    lea rcx, [rsp + 0x38]
a_1045d6:
    lea rsi, [rbx + 0xc]
a_1045da:
    mov r8, r13
a_1045dd:
    mov edx, 8
a_1045e2:
    mov rdi, rbp
a_1045e5:
    call a_103d36
a_1045ea:
    test eax, eax
a_1045ec:
    .byte 0x0f, 0x85
    .long a_104693 - . - 4
a_1045f2:
    cmp byte ptr [rsp + 0xc], 1
a_1045f7:
    .byte 0x74
    .byte (a_104636 - . - 1) & 0xff
a_1045f9:
    mov rdx, qword ptr [rip + d_18b988]
a_104600:
    push rax
a_104601:
    mov rdi, qword ptr [rbp + 0x10]
a_104605:
    push 0
a_104607:
    push 0
a_104609:
    push 0
a_10460b:
    push 0
a_10460d:
    push 0
a_10460f:
    mov r8, qword ptr [rsp + 0x58]
a_104614:
    add rdx, rbx
a_104617:
    xor ecx, ecx
a_104619:
    xor esi, esi
a_10461b:
    mov r9d, 0x80000
a_104621:
    call qword ptr [rip + 0x98319]
a_104627:
    add rsp, 0x30
a_10462b:
    test eax, eax
a_10462d:
    lea r14, [rsp + 0x1f]
a_104632:
    .byte 0x74
    .byte (a_104673 - . - 1) & 0xff
a_104634:
    .byte 0xeb
    .byte (a_104693 - . - 1) & 0xff
a_104636:
    lea rcx, [rsp + 0xc]
a_10463b:
    lea rsi, [rbx + 0x81]
a_104642:
    mov r8, r13
a_104645:
    mov edx, 1
a_10464a:
    mov rdi, rbp
a_10464d:
    call a_103d36
a_104652:
    test eax, eax
a_104654:
    .byte 0x74
    .byte (a_1045f9 - . - 1) & 0xff
a_104656:
    .byte 0xeb
    .byte (a_104693 - . - 1) & 0xff
a_104658:
    lea rsi, [rbx + 0x14]
a_10465c:
    mov r8, r13
a_10465f:
    mov rcx, r14
a_104662:
    mov edx, 1
a_104667:
    mov rdi, rbp
a_10466a:
    call a_103d2a
a_10466f:
    test eax, eax
a_104671:
    .byte 0x75
    .byte (a_104693 - . - 1) & 0xff
a_104673:
    cmp byte ptr [rsp + 0x1f], 0
a_104678:
    .byte 0x74
    .byte (a_104658 - . - 1) & 0xff
a_10467a:
    lea rcx, [rsp + 0x40]
a_10467f:
    lea rsi, [rbx + 0x79]
a_104683:
    mov r8, r13
a_104686:
    mov edx, 8
a_10468b:
    mov rdi, rbp
a_10468e:
    call a_103d2a
a_104693:
    mov rsi, qword ptr [rsp + 0x20]
a_104698:
    test rsi, rsi
a_10469b:
    .byte 0x74
    .byte (a_1046a8 - . - 1) & 0xff
a_10469d:
    mov rdx, r12
a_1046a0:
    mov rdi, rbp
a_1046a3:
    call a_103e16
a_1046a8:
    mov rsi, qword ptr [rsp + 0x28]
a_1046ad:
    test rsi, rsi
a_1046b0:
    .byte 0x74
    .byte (a_1046bf - . - 1) & 0xff
a_1046b2:
    mov edx, 0x80000
a_1046b7:
    mov rdi, rbp
a_1046ba:
    call a_103e16
a_1046bf:
    mov eax, dword ptr [rsp + 0x40]
a_1046c3:
    add rsp, 0x218
a_1046ca:
    pop rbx
a_1046cb:
    pop rbp
a_1046cc:
    pop r12
a_1046ce:
    pop r13
a_1046d0:
    pop r14
a_1046d2:
    pop r15
a_1046d4:
    ret
