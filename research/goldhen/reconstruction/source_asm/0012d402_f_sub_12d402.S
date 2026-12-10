/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_12d402, "ax"
    .globl f_sub_12d402
f_sub_12d402:
    .globl a_12d402
a_12d402:
    push r13
a_12d404:
    push r12
a_12d406:
    mov r13, rsi
a_12d409:
    push rbp
a_12d40a:
    mov r12, rdi
a_12d40d:
    push rbx
a_12d40e:
    mov esi, 8
a_12d413:
    push rcx
a_12d414:
    mov rbx, rdx
a_12d417:
    mov rdi, rdx
a_12d41a:
    call qword ptr [rip + d_18a688]
a_12d420:
    mov rbp, rax
a_12d423:
    mov eax, 0xffffffeb
a_12d428:
    test rbp, rbp
a_12d42b:
    .byte 0x0f, 0x84
    .long a_12d542 - . - 4
a_12d431:
    mov rcx, r13
a_12d434:
    xor edi, edi
a_12d436:
    cmp rdi, rbx
a_12d439:
    .byte 0x0f, 0x84
    .long a_12d4c3 - . - 4
a_12d43f:
    mov rsi, qword ptr [rcx + 0x10]
a_12d443:
    lea rax, [rdi - 1]
a_12d447:
    mov qword ptr [rbp + rdi*8], rsi
a_12d44c:
    cmp rax, -1
a_12d450:
    .byte 0x74
    .byte (a_12d463 - . - 1) & 0xff
a_12d452:
    cmp rsi, qword ptr [rbp + rax*8]
a_12d457:
    .byte 0x76
    .byte (a_12d45e - . - 1) & 0xff
a_12d459:
    inc rax
a_12d45c:
    .byte 0xeb
    .byte (a_12d465 - . - 1) & 0xff
a_12d45e:
    dec rax
a_12d461:
    .byte 0xeb
    .byte (a_12d44c - . - 1) & 0xff
a_12d463:
    xor eax, eax
a_12d465:
    cmp rdi, rax
a_12d468:
    mov rdx, rdi
a_12d46b:
    .byte 0x74
    .byte (a_12d4b4 - . - 1) & 0xff
a_12d46d:
    cmp rdx, rax
a_12d470:
    .byte 0x7e
    .byte (a_12d481 - . - 1) & 0xff
a_12d472:
    mov r8, qword ptr [rbp + rdx*8 - 8]
a_12d477:
    mov qword ptr [rbp + rdx*8], r8
a_12d47c:
    dec rdx
a_12d47f:
    .byte 0xeb
    .byte (a_12d46d - . - 1) & 0xff
a_12d481:
    mov qword ptr [rbp + rax*8], rsi
a_12d486:
    mov rdx, r13
a_12d489:
    xor r8d, r8d
a_12d48c:
    cmp rdi, r8
a_12d48f:
    .byte 0x74
    .byte (a_12d4a8 - . - 1) & 0xff
a_12d491:
    mov rsi, qword ptr [rdx]
a_12d494:
    cmp rax, rsi
a_12d497:
    .byte 0x7f
    .byte (a_12d49f - . - 1) & 0xff
a_12d499:
    inc rsi
a_12d49c:
    mov qword ptr [rdx], rsi
a_12d49f:
    inc r8
a_12d4a2:
    add rdx, 0x20
a_12d4a6:
    .byte 0xeb
    .byte (a_12d48c - . - 1) & 0xff
a_12d4a8:
    mov rdx, rax
a_12d4ab:
    shl rdx, 5
a_12d4af:
    mov qword ptr [r13 + rdx], rdi
a_12d4b4:
    mov qword ptr [rcx], rax
a_12d4b7:
    inc rdi
a_12d4ba:
    add rcx, 0x20
a_12d4be:
    .byte 0xe9
    .long a_12d436 - . - 4
a_12d4c3:
    mov esi, 8
a_12d4c8:
    call qword ptr [rip + d_18a688]
a_12d4ce:
    lea rcx, [rbx - 1]
a_12d4d2:
    mov rdi, rax
a_12d4d5:
    xor eax, eax
a_12d4d7:
    test rdi, rdi
a_12d4da:
    .byte 0x75
    .byte (a_12d4ec - . - 1) & 0xff
a_12d4dc:
    mov rdi, rbp
a_12d4df:
    call qword ptr [rip + d_18a690]
a_12d4e5:
    mov eax, 0xffffffeb
a_12d4ea:
    .byte 0xeb
    .byte (a_12d542 - . - 1) & 0xff
a_12d4ec:
    cmp rcx, rax
a_12d4ef:
    .byte 0x7e
    .byte (a_12d504 - . - 1) & 0xff
a_12d4f1:
    mov rdx, qword ptr [rbp + rax*8 + 8]
a_12d4f6:
    sub rdx, qword ptr [rbp + rax*8]
a_12d4fb:
    mov qword ptr [rdi + rax*8], rdx
a_12d4ff:
    inc rax
a_12d502:
    .byte 0xeb
    .byte (a_12d4ec - . - 1) & 0xff
a_12d504:
    mov rax, qword ptr [r12]
a_12d508:
    sub rax, qword ptr [rbp + rbx*8 - 8]
a_12d50d:
    mov qword ptr [rdi + rbx*8 - 8], rax
a_12d512:
    shl rbx, 5
a_12d516:
    xor eax, eax
a_12d518:
    cmp rbx, rax
a_12d51b:
    .byte 0x74
    .byte (a_12d531 - . - 1) & 0xff
a_12d51d:
    mov rdx, qword ptr [r13 + rax]
a_12d522:
    mov rdx, qword ptr [rdi + rdx*8]
a_12d526:
    mov qword ptr [r13 + rax + 0x18], rdx
a_12d52b:
    add rax, 0x20
a_12d52f:
    .byte 0xeb
    .byte (a_12d518 - . - 1) & 0xff
a_12d531:
    call qword ptr [rip + d_18a690]
a_12d537:
    mov rdi, rbp
a_12d53a:
    call qword ptr [rip + d_18a690]
a_12d540:
    xor eax, eax
a_12d542:
    pop rdx
a_12d543:
    pop rbx
a_12d544:
    pop rbp
a_12d545:
    pop r12
a_12d547:
    pop r13
a_12d549:
    ret
