/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_128378, "ax"
    .globl f_net_web_client_get
f_net_web_client_get:
    .globl a_128378
a_128378:
    endbr64
a_12837c:
    push r15
a_12837e:
    push r14
a_128380:
    push r13
a_128382:
    push r12
a_128384:
    push rbp
a_128385:
    push rbx
a_128386:
    sub rsp, 0x38
a_12838a:
    test rdi, rdi
a_12838d:
    mov qword ptr [rsp], rdi
a_128391:
    .byte 0x75
    .byte (a_12839b - . - 1) & 0xff
a_128393:
    xor r12d, r12d
a_128396:
    .byte 0xe9
    .long a_12863d - . - 4
a_12839b:
    mov rdi, qword ptr [rip + d_18a970]
a_1283a2:
    lea r12, [rip + d_188cf8]
a_1283a9:
    mov r13, rsi
a_1283ac:
    lea rdx, [rip + d_188d92]
a_1283b3:
    mov rsi, r12
a_1283b6:
    mov qword ptr [rsp + 0x10], 0
a_1283bf:
    call a_11e562
a_1283c4:
    test rax, rax
a_1283c7:
    mov rbp, rax
a_1283ca:
    .byte 0x74
    .byte (a_128393 - . - 1) & 0xff
a_1283cc:
    mov rdi, qword ptr [rip + d_18a9d0]
a_1283d3:
    mov rsi, rax
a_1283d6:
    call qword ptr [rip + d_18a450]
a_1283dc:
    xor edx, edx
a_1283de:
    mov rdi, rbp
a_1283e1:
    mov r15, rax
a_1283e4:
    lea rsi, [rip + d_188d9c]
a_1283eb:
    call qword ptr [rip + d_18a430]
a_1283f1:
    test rax, rax
a_1283f4:
    mov rdi, rax
a_1283f7:
    .byte 0x74
    .byte (a_128393 - . - 1) & 0xff
a_1283f9:
    mov qword ptr [rsp + 0x10], 0
a_128402:
    lea r14, [rsp + 0x10]
a_128407:
    xor edx, edx
a_128409:
    mov rcx, r14
a_12840c:
    mov rsi, r15
a_12840f:
    call qword ptr [rip + d_18a480]
a_128415:
    cmp qword ptr [rsp + 0x10], 0
a_12841b:
    mov qword ptr [rsp + 8], rax
a_128420:
    .byte 0x0f, 0x85
    .long a_128393 - . - 4
a_128426:
    mov rdi, qword ptr [rip + d_18a970]
a_12842d:
    mov rsi, r12
a_128430:
    lea rdx, [rip + d_188da8]
a_128437:
    call a_11e562
a_12843c:
    test rax, rax
a_12843f:
    mov r12, rax
a_128442:
    .byte 0x0f, 0x84
    .long a_128393 - . - 4
a_128448:
    mov rdi, qword ptr [rip + d_18a9a0]
a_12844f:
    lea rdx, [rip + d_188dd5]
a_128456:
    lea rsi, [rip + d_188dbc]
a_12845d:
    call a_11e562
a_128462:
    xor edx, edx
a_128464:
    lea rsi, [rip + d_188dc8]
a_12846b:
    mov rdi, rax
a_12846e:
    call qword ptr [rip + d_18a430]
a_128474:
    mov qword ptr [rsp + 0x10], 0
a_12847d:
    xor edx, edx
a_12847f:
    xor esi, esi
a_128481:
    mov rdi, rax
a_128484:
    mov rcx, r14
a_128487:
    call qword ptr [rip + d_18a480]
a_12848d:
    cmp qword ptr [rsp + 0x10], 0
a_128493:
    mov rbx, rax
a_128496:
    .byte 0x0f, 0x85
    .long a_128393 - . - 4
a_12849c:
    mov edx, 1
a_1284a1:
    lea rsi, [rip + d_188dd1]
a_1284a8:
    mov rdi, rbp
a_1284ab:
    call qword ptr [rip + d_18a430]
a_1284b1:
    mov qword ptr [rsp + 0x18], rbx
a_1284b6:
    lea rdx, [rsp + 0x18]
a_1284bb:
    mov qword ptr [rsp + 0x10], 0
a_1284c4:
    mov rdi, rax
a_1284c7:
    mov rcx, r14
a_1284ca:
    mov rsi, r15
a_1284cd:
    call qword ptr [rip + d_18a480]
a_1284d3:
    cmp qword ptr [rsp + 0x10], 0
a_1284d9:
    .byte 0x0f, 0x85
    .long a_128393 - . - 4
a_1284df:
    mov edx, 1
a_1284e4:
    lea rsi, [rip + d_187039]
a_1284eb:
    mov rdi, r12
a_1284ee:
    call qword ptr [rip + d_18a430]
a_1284f4:
    test rax, rax
a_1284f7:
    mov rbx, rax
a_1284fa:
    .byte 0x0f, 0x84
    .long a_128393 - . - 4
a_128500:
    lea rdi, [rip + d_188dde]
a_128507:
    xor eax, eax
a_128509:
    call a_11e5a2
a_12850e:
    mov qword ptr [rsp + 0x10], 0
a_128517:
    mov rsi, qword ptr [rsp + 8]
a_12851c:
    mov qword ptr [rsp + 0x20], rax
a_128521:
    lea rdx, [rsp + 0x20]
a_128526:
    mov rcx, r14
a_128529:
    mov rdi, rbx
a_12852c:
    call qword ptr [rip + d_18a480]
a_128532:
    mov r12, qword ptr [rsp + 0x10]
a_128537:
    test r12, r12
a_12853a:
    .byte 0x0f, 0x85
    .long a_128393 - . - 4
a_128540:
    test r13, r13
a_128543:
    .byte 0x74
    .byte (a_128586 - . - 1) & 0xff
a_128545:
    cmp byte ptr [r13], 0
a_12854a:
    .byte 0x74
    .byte (a_128586 - . - 1) & 0xff
a_12854c:
    mov rdi, r13
a_12854f:
    xor eax, eax
a_128551:
    call a_11e5a2
a_128556:
    mov qword ptr [rsp + 0x10], 0
a_12855f:
    mov rsi, qword ptr [rsp + 8]
a_128564:
    mov qword ptr [rsp + 0x28], rax
a_128569:
    lea rdx, [rsp + 0x28]
a_12856e:
    mov rcx, r14
a_128571:
    mov rdi, rbx
a_128574:
    call qword ptr [rip + d_18a480]
a_12857a:
    cmp qword ptr [rsp + 0x10], 0
a_128580:
    .byte 0x0f, 0x85
    .long a_12863d - . - 4
a_128586:
    mov rdi, rbp
a_128589:
    mov edx, 1
a_12858e:
    lea rsi, [rip + d_188ded]
a_128595:
    call qword ptr [rip + d_18a430]
a_12859b:
    test rax, rax
a_12859e:
    mov rbp, rax
a_1285a1:
    .byte 0x0f, 0x84
    .long a_128393 - . - 4
a_1285a7:
    mov rdi, qword ptr [rsp]
a_1285ab:
    xor eax, eax
a_1285ad:
    call a_11e5a2
a_1285b2:
    mov qword ptr [rsp + 0x10], 0
a_1285bb:
    mov rdi, rbp
a_1285be:
    mov qword ptr [rsp + 0x28], rax
a_1285c3:
    lea rdx, [rsp + 0x28]
a_1285c8:
    mov rcx, r14
a_1285cb:
    mov rsi, r15
a_1285ce:
    call qword ptr [rip + d_18a480]
a_1285d4:
    mov r8, qword ptr [rsp + 0x10]
a_1285d9:
    mov rdi, rax
a_1285dc:
    test r8, r8
a_1285df:
    .byte 0x74
    .byte (a_128634 - . - 1) & 0xff
a_1285e1:
    xor esi, esi
a_1285e3:
    mov rdi, r8
a_1285e6:
    call qword ptr [rip + d_18a3c0]
a_1285ec:
    mov rdi, rax
a_1285ef:
    call qword ptr [rip + d_18a3f8]
a_1285f5:
    mov rdi, rax
a_1285f8:
    mov qword ptr [rsp + 8], rax
a_1285fd:
    call a_128357
a_128602:
    mov rdi, qword ptr [rsp + 8]
a_128607:
    test al, al
a_128609:
    mov rax, qword ptr [rip + d_18a3c8]
a_128610:
    .byte 0x74
    .byte (a_128630 - . - 1) & 0xff
a_128612:
    cmp byte ptr [rip + 0xbc787], 0
a_128619:
    .byte 0x75
    .byte (a_128630 - . - 1) & 0xff
a_12861b:
    call rax
a_12861d:
    call a_1281db
a_128622:
    mov rdi, qword ptr [rsp]
a_128626:
    mov rsi, r13
a_128629:
    .byte 0xe8
    .long a_128378 - . - 4
a_12862e:
    .byte 0xeb
    .byte (a_12863a - . - 1) & 0xff
a_128630:
    call rax
a_128632:
    .byte 0xeb
    .byte (a_12863d - . - 1) & 0xff
a_128634:
    call qword ptr [rip + d_18a3f8]
a_12863a:
    mov r12, rax
a_12863d:
    add rsp, 0x38
a_128641:
    mov rax, r12
a_128644:
    pop rbx
a_128645:
    pop rbp
a_128646:
    pop r12
a_128648:
    pop r13
a_12864a:
    pop r14
a_12864c:
    pop r15
a_12864e:
    ret
