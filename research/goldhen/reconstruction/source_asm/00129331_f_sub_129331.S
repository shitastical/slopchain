/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_129331, "ax"
    .globl f_sub_129331
f_sub_129331:
    .globl a_129331
a_129331:
    endbr64
a_129335:
    push r15
a_129337:
    push r14
a_129339:
    push r13
a_12933b:
    push r12
a_12933d:
    push rbp
a_12933e:
    push rbx
a_12933f:
    sub rsp, 0x18
a_129343:
    mov rbp, rsi
a_129346:
    call a_129229
a_12934b:
    test rax, rax
a_12934e:
    .byte 0x75
    .byte (a_129358 - . - 1) & 0xff
a_129350:
    xor r12d, r12d
a_129353:
    .byte 0xe9
    .long a_1296a3 - . - 4
a_129358:
    mov r15, rax
a_12935b:
    mov al, byte ptr [rax]
a_12935d:
    and eax, 0xffffffdf
a_129360:
    cmp al, 0x5b
a_129362:
    .byte 0x75
    .byte (a_129350 - . - 1) & 0xff
a_129364:
    mov rdi, rbp
a_129367:
    call qword ptr [rbp]
a_12936a:
    mov qword ptr [rax + 8], 0
a_129372:
    mov r12, rax
a_129375:
    mov qword ptr [rax], 0
a_12937c:
    mov rbx, r12
a_12937f:
    mov qword ptr [rax + 0x10], 0
a_129387:
    xor eax, eax
a_129389:
    cmp byte ptr [r15], 0x7b
a_12938d:
    setne al
a_129390:
    inc r15
a_129393:
    mov dword ptr [r12 + 0x20], eax
a_129398:
    mov rdi, r15
a_12939b:
    call a_129229
a_1293a0:
    test rax, rax
a_1293a3:
    mov r13, rax
a_1293a6:
    .byte 0x74
    .byte (a_129350 - . - 1) & 0xff
a_1293a8:
    mov dl, byte ptr [rax]
a_1293aa:
    lea r15, [rax + 1]
a_1293ae:
    cmp dl, 0x2c
a_1293b1:
    .byte 0x74
    .byte (a_129398 - . - 1) & 0xff
a_1293b3:
    cmp dword ptr [rbx + 0x20], 1
a_1293b7:
    sbb eax, eax
a_1293b9:
    and eax, 0x20
a_1293bc:
    add eax, 0x5d
a_1293bf:
    cmp dl, al
a_1293c1:
    .byte 0x75
    .byte (a_1293e4 - . - 1) & 0xff
a_1293c3:
    mov byte ptr [r13], 0
a_1293c8:
    mov rax, qword ptr [rbx]
a_1293cb:
    test rax, rax
a_1293ce:
    .byte 0x0f, 0x84
    .long a_1296a3 - . - 4
a_1293d4:
    mov qword ptr [rbx], 0
a_1293db:
    lea r15, [r13 + 1]
a_1293df:
    mov rbx, rax
a_1293e2:
    .byte 0xeb
    .byte (a_129398 - . - 1) & 0xff
a_1293e4:
    mov rdi, rbp
a_1293e7:
    call qword ptr [rbp + 8]
a_1293ea:
    test rax, rax
a_1293ed:
    mov r14, rax
a_1293f0:
    .byte 0x0f, 0x84
    .long a_129350 - . - 4
a_1293f6:
    cmp dword ptr [rbx + 0x20], 1
a_1293fa:
    .byte 0x74
    .byte (a_12944d - . - 1) & 0xff
a_1293fc:
    cmp byte ptr [r13], 0x22
a_129401:
    .byte 0x0f, 0x85
    .long a_129350 - . - 4
a_129407:
    lea rdi, [r13 + 1]
a_12940b:
    mov qword ptr [rax + 8], rdi
a_12940f:
    call a_129112
a_129414:
    test rax, rax
a_129417:
    mov rdi, rax
a_12941a:
    .byte 0x0f, 0x84
    .long a_129350 - . - 4
a_129420:
    call a_129229
a_129425:
    test rax, rax
a_129428:
    .byte 0x0f, 0x84
    .long a_129350 - . - 4
a_12942e:
    cmp byte ptr [rax], 0x3a
a_129431:
    .byte 0x0f, 0x85
    .long a_129350 - . - 4
a_129437:
    lea rdi, [rax + 1]
a_12943b:
    call a_129229
a_129440:
    test rax, rax
a_129443:
    mov r13, rax
a_129446:
    .byte 0x75
    .byte (a_129455 - . - 1) & 0xff
a_129448:
    .byte 0xe9
    .long a_129350 - . - 4
a_12944d:
    mov qword ptr [rax + 8], 0
a_129455:
    cmp qword ptr [rbx + 0x10], 0
a_12945a:
    mov qword ptr [r14], 0
a_129461:
    .byte 0x75
    .byte (a_129469 - . - 1) & 0xff
a_129463:
    mov qword ptr [rbx + 0x10], r14
a_129467:
    .byte 0xeb
    .byte (a_129470 - . - 1) & 0xff
a_129469:
    mov rax, qword ptr [rbx + 0x18]
a_12946d:
    mov qword ptr [rax], r14
a_129470:
    mov qword ptr [rbx + 0x18], r14
a_129474:
    mov qword ptr [r14 + 0x10], r13
a_129478:
    mov al, byte ptr [r13]
a_12947c:
    cmp al, 0x6e
a_12947e:
    .byte 0x0f, 0x84
    .long a_12950c - . - 4
a_129484:
    .byte 0x7f
    .byte (a_1294a3 - . - 1) & 0xff
a_129486:
    cmp al, 0x5b
a_129488:
    .byte 0x74
    .byte (a_1294b9 - . - 1) & 0xff
a_12948a:
    cmp al, 0x66
a_12948c:
    mov ecx, 3
a_129491:
    lea rdx, [rip + d_188e5e]
a_129498:
    .byte 0x74
    .byte (a_129518 - . - 1) & 0xff
a_12949a:
    cmp al, 0x22
a_12949c:
    .byte 0x74
    .byte (a_1294d8 - . - 1) & 0xff
a_12949e:
    .byte 0xe9
    .long a_129534 - . - 4
a_1294a3:
    cmp al, 0x74
a_1294a5:
    .byte 0x74
    .byte (a_1294fe - . - 1) & 0xff
a_1294a7:
    cmp al, 0x7b
a_1294a9:
    .byte 0x0f, 0x85
    .long a_12953b - . - 4
a_1294af:
    mov dword ptr [r14 + 0x20], 0
a_1294b7:
    .byte 0xeb
    .byte (a_1294c1 - . - 1) & 0xff
a_1294b9:
    mov dword ptr [r14 + 0x20], 1
a_1294c1:
    mov qword ptr [r14], rbx
a_1294c4:
    lea r15, [r13 + 1]
a_1294c8:
    mov qword ptr [r14 + 0x10], 0
a_1294d0:
    mov rbx, r14
a_1294d3:
    .byte 0xe9
    .long a_129398 - . - 4
a_1294d8:
    lea rdi, [r13 + 1]
a_1294dc:
    mov qword ptr [r14 + 0x10], rdi
a_1294e0:
    call a_129112
a_1294e5:
    test rax, rax
a_1294e8:
    mov r15, rax
a_1294eb:
    .byte 0x0f, 0x84
    .long a_129350 - . - 4
a_1294f1:
    mov dword ptr [r14 + 0x20], 2
a_1294f9:
    .byte 0xe9
    .long a_129398 - . - 4
a_1294fe:
    mov ecx, 3
a_129503:
    lea rdx, [rip + d_1852c4]
a_12950a:
    .byte 0xeb
    .byte (a_129518 - . - 1) & 0xff
a_12950c:
    mov ecx, 6
a_129511:
    lea rdx, [rip + d_188e64]
a_129518:
    mov rsi, r14
a_12951b:
    mov rdi, r13
a_12951e:
    call a_129254
a_129523:
    test rax, rax
a_129526:
    mov r15, rax
a_129529:
    .byte 0x0f, 0x85
    .long a_129398 - . - 4
a_12952f:
    .byte 0xe9
    .long a_129350 - . - 4
a_129534:
    cmp al, 0x2d
a_129536:
    .byte 0x75
    .byte (a_12953b - . - 1) & 0xff
a_129538:
    inc r13
a_12953b:
    movsx edi, byte ptr [r13]
a_129540:
    call qword ptr [rip + d_18a4e8]
a_129546:
    test eax, eax
a_129548:
    .byte 0x0f, 0x84
    .long a_129350 - . - 4
a_12954e:
    cmp byte ptr [r13], 0x30
a_129553:
    .byte 0x74
    .byte (a_12956a - . - 1) & 0xff
a_129555:
    mov rdi, r13
a_129558:
    call a_1291e4
a_12955d:
    test rax, rax
a_129560:
    mov r15, rax
a_129563:
    .byte 0x75
    .byte (a_129581 - . - 1) & 0xff
a_129565:
    .byte 0xe9
    .long a_129350 - . - 4
a_12956a:
    movsx edi, byte ptr [r13 + 1]
a_12956f:
    lea r15, [r13 + 1]
a_129573:
    call qword ptr [rip + d_18a4e8]
a_129579:
    test eax, eax
a_12957b:
    .byte 0x0f, 0x85
    .long a_129350 - . - 4
a_129581:
    mov dword ptr [r14 + 0x20], 4
a_129589:
    cmp byte ptr [r15], 0x2e
a_12958d:
    .byte 0x75
    .byte (a_1295bf - . - 1) & 0xff
a_12958f:
    movsx edi, byte ptr [r15 + 1]
a_129594:
    call qword ptr [rip + d_18a4e8]
a_12959a:
    test eax, eax
a_12959c:
    .byte 0x0f, 0x84
    .long a_129350 - . - 4
a_1295a2:
    lea rdi, [r15 + 2]
a_1295a6:
    call a_1291e4
a_1295ab:
    test rax, rax
a_1295ae:
    mov r15, rax
a_1295b1:
    .byte 0x0f, 0x84
    .long a_129350 - . - 4
a_1295b7:
    mov dword ptr [r14 + 0x20], 5
a_1295bf:
    mov al, byte ptr [r15]
a_1295c2:
    and eax, 0xffffffdf
a_1295c5:
    cmp al, 0x45
a_1295c7:
    .byte 0x75
    .byte (a_12960f - . - 1) & 0xff
a_1295c9:
    mov al, byte ptr [r15 + 1]
a_1295cd:
    xor r13d, r13d
a_1295d0:
    sub eax, 0x2b
a_1295d3:
    test al, 0xfd
a_1295d5:
    sete r13b
a_1295d9:
    add r13, r15
a_1295dc:
    movsx edi, byte ptr [r13 + 1]
a_1295e1:
    inc r13
a_1295e4:
    call qword ptr [rip + d_18a4e8]
a_1295ea:
    test eax, eax
a_1295ec:
    .byte 0x0f, 0x84
    .long a_129350 - . - 4
a_1295f2:
    lea rdi, [r13 + 1]
a_1295f6:
    call a_1291e4
a_1295fb:
    test rax, rax
a_1295fe:
    mov r15, rax
a_129601:
    .byte 0x0f, 0x84
    .long a_129350 - . - 4
a_129607:
    mov dword ptr [r14 + 0x20], 5
a_12960f:
    movsx eax, byte ptr [r15]
a_129613:
    cmp al, 0x2c
a_129615:
    mov dword ptr [rsp + 0xc], eax
a_129619:
    mov r13d, eax
a_12961c:
    .byte 0x74
    .byte (a_12962d - . - 1) & 0xff
a_12961e:
    mov edi, eax
a_129620:
    call a_12920b
a_129625:
    test al, al
a_129627:
    .byte 0x0f, 0x84
    .long a_129350 - . - 4
a_12962d:
    cmp dword ptr [r14 + 0x20], 4
a_129632:
    .byte 0x75
    .byte (a_12967f - . - 1) & 0xff
a_129634:
    mov rsi, qword ptr [r14 + 0x10]
a_129638:
    xor eax, eax
a_12963a:
    mov rcx, r15
a_12963d:
    mov dl, byte ptr [rsi]
a_12963f:
    cmp dl, 0x2d
a_129642:
    sete al
a_129645:
    sub rcx, rsi
a_129648:
    add eax, 0x13
a_12964b:
    cmp ecx, eax
a_12964d:
    .byte 0x0f, 0x87
    .long a_129350 - . - 4
a_129653:
    .byte 0x75
    .byte (a_12967f - . - 1) & 0xff
a_129655:
    cmp dl, 0x2d
a_129658:
    lea rax, [rip + d_183a68]
a_12965f:
    mov byte ptr [r15], 0
a_129663:
    lea rdi, [rip + d_183a88]
a_12966a:
    cmovne rdi, rax
a_12966e:
    call qword ptr [rip + d_18a638]
a_129674:
    test eax, eax
a_129676:
    .byte 0x0f, 0x88
    .long a_129350 - . - 4
a_12967c:
    mov byte ptr [r15], r13b
a_12967f:
    mov edi, dword ptr [rsp + 0xc]
a_129683:
    lea rsi, [rip + d_188e5b]
a_12968a:
    call a_1291d2
a_12968f:
    test al, al
a_129691:
    .byte 0x0f, 0x85
    .long a_129398 - . - 4
a_129697:
    mov byte ptr [r15], 0
a_12969b:
    inc r15
a_12969e:
    .byte 0xe9
    .long a_129398 - . - 4
a_1296a3:
    add rsp, 0x18
a_1296a7:
    mov rax, r12
a_1296aa:
    pop rbx
a_1296ab:
    pop rbp
a_1296ac:
    pop r12
a_1296ae:
    pop r13
a_1296b0:
    pop r14
a_1296b2:
    pop r15
a_1296b4:
    ret
