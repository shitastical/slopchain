/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_119392, "ax"
    .globl f_overlay_find_widget_name_color
f_overlay_find_widget_name_color:
    .globl a_119392
a_119392:
    push r13
a_119394:
    push r12
a_119396:
    push rbp
a_119397:
    push rbx
a_119398:
    sub rsp, 0x18
a_11939c:
    xor eax, eax
a_11939e:
    vmovss dword ptr [rsp + 0xc], xmm0
a_1193a4:
    mov r12, rsi
a_1193a7:
    vmovss dword ptr [rsp + 8], xmm1
a_1193ad:
    mov ebx, edx
a_1193af:
    call a_11e5a2
a_1193b4:
    mov rsi, qword ptr [rip + d_18a2d0]
a_1193bb:
    mov ecx, 1
a_1193c0:
    mov rdi, qword ptr [rip + d_18a9c0]
a_1193c7:
    mov rbp, rax
a_1193ca:
    mov rax, qword ptr [rip + d_18a2d8]
a_1193d1:
    lea rdx, [rip + d_185371]
a_1193d8:
    mov r13, qword ptr [rax]
a_1193db:
    call a_11e7be
a_1193e0:
    test rax, rax
a_1193e3:
    .byte 0x0f, 0x84
    .long a_119580 - . - 4
a_1193e9:
    test r13, r13
a_1193ec:
    .byte 0x74
    .byte (a_1193f8 - . - 1) & 0xff
a_1193ee:
    mov rsi, rbp
a_1193f1:
    mov rdi, r13
a_1193f4:
    call rax
a_1193f6:
    .byte 0xeb
    .byte (a_1193fd - . - 1) & 0xff
a_1193f8:
    mov rdi, rbp
a_1193fb:
    call rax
a_1193fd:
    test rax, rax
a_119400:
    mov rbp, rax
a_119403:
    .byte 0x0f, 0x84
    .long a_119580 - . - 4
a_119409:
    test bl, bl
a_11940b:
    lea r13, [rip + d_18541a]
a_119412:
    .byte 0x75
    .byte (a_119445 - . - 1) & 0xff
a_119414:
    vmovss xmm2, dword ptr [rip + d_1854d4]
a_11941c:
    vxorps xmm3, xmm3, xmm3
a_119420:
    vmovss xmm1, xmm2, xmm2
a_119424:
    vmovss xmm0, xmm2, xmm2
a_119428:
    call a_1264a2
a_11942d:
    add rsp, 0x18
a_119431:
    mov rsi, r13
a_119434:
    pop rbx
a_119435:
    mov rdi, rbp
a_119438:
    pop rbp
a_119439:
    mov rdx, rax
a_11943c:
    pop r12
a_11943e:
    pop r13
a_119440:
    jmp a_138305
a_119445:
    vmovss xmm3, dword ptr [rip + d_1854d4]
a_11944d:
    vmovss xmm2, dword ptr [rip + d_189740]
a_119455:
    vmovss xmm1, dword ptr [rip + d_18973c]
a_11945d:
    vmovss xmm0, dword ptr [rip + d_189738]
a_119465:
    call a_1264a2
a_11946a:
    mov rsi, r13
a_11946d:
    mov rdi, rbp
a_119470:
    mov rdx, rax
a_119473:
    call a_138305
a_119478:
    mov rax, qword ptr [rbp]
a_11947c:
    test rax, rax
a_11947f:
    .byte 0x74
    .byte (a_11949b - . - 1) & 0xff
a_119481:
    mov rdi, qword ptr [rax]
a_119484:
    test rdi, rdi
a_119487:
    .byte 0x74
    .byte (a_11949b - . - 1) & 0xff
a_119489:
    mov rcx, r12
a_11948c:
    lea rdx, [rip + d_188dc3]
a_119493:
    mov rsi, rbp
a_119496:
    call a_1381ec
a_11949b:
    mov rax, qword ptr [rbp]
a_11949f:
    test rax, rax
a_1194a2:
    .byte 0x74
    .byte (a_1194c1 - . - 1) & 0xff
a_1194a4:
    mov rdi, qword ptr [rax]
a_1194a7:
    test rdi, rdi
a_1194aa:
    .byte 0x74
    .byte (a_1194c1 - . - 1) & 0xff
a_1194ac:
    mov ecx, dword ptr [rip + d_18a2e0]
a_1194b2:
    lea rdx, [rip + d_185476]
a_1194b9:
    mov rsi, rbp
a_1194bc:
    call a_138797
a_1194c1:
    cmp dword ptr [rip + d_18a2e0], 2
a_1194c8:
    vmovss xmm0, dword ptr [rip + d_1856f8]
a_1194d0:
    .byte 0x75
    .byte (a_11954a - . - 1) & 0xff
a_1194d2:
    mov rax, qword ptr [rip + d_18a2d8]
a_1194d9:
    lea rsi, [rip + d_185570]
a_1194e0:
    mov rdi, qword ptr [rax]
a_1194e3:
    call a_1382a9
a_1194e8:
    vmovss xmm4, dword ptr [rsp + 8]
a_1194ee:
    vsubss xmm0, xmm0, dword ptr [rip + d_1856f8]
a_1194f6:
    vmovss dword ptr [rip + d_189748], xmm0
a_1194fe:
    vxorps xmm0, xmm0, xmm0
a_119502:
    vcomiss xmm4, xmm0
a_119506:
    .byte 0x77
    .byte (a_11953c - . - 1) & 0xff
a_119508:
    mov rsi, qword ptr [rip + d_18a2c8]
a_11950f:
    xor ecx, ecx
a_119511:
    mov rdi, qword ptr [rip + d_18a9c0]
a_119518:
    lea rdx, [rip + d_185569]
a_11951f:
    call a_11e7be
a_119524:
    mov dword ptr [rsp + 8], 0
a_11952c:
    test rax, rax
a_11952f:
    .byte 0x74
    .byte (a_11953c - . - 1) & 0xff
a_119531:
    mov rdi, rbp
a_119534:
    call rax
a_119536:
    vmovss dword ptr [rsp + 8], xmm0
a_11953c:
    vmovss xmm0, dword ptr [rip + d_189748]
a_119544:
    vsubss xmm0, xmm0, dword ptr [rsp + 8]
a_11954a:
    mov rdi, rbp
a_11954d:
    lea rsi, [rip + d_18591e]
a_119554:
    vmovss dword ptr [rip + d_189748], xmm0
a_11955c:
    call a_1385c9
a_119561:
    vmovss xmm0, dword ptr [rsp + 0xc]
a_119567:
    add rsp, 0x18
a_11956b:
    pop rbx
a_11956c:
    mov rdi, rbp
a_11956f:
    pop rbp
a_119570:
    lea rsi, [rip + d_185576]
a_119577:
    pop r12
a_119579:
    pop r13
a_11957b:
    jmp a_1385c9
a_119580:
    add rsp, 0x18
a_119584:
    pop rbx
a_119585:
    pop rbp
a_119586:
    pop r12
a_119588:
    pop r13
a_11958a:
    ret
