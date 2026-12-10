/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_131239, "ax"
    .globl f_sub_131239
f_sub_131239:
    .globl a_131239
a_131239:
    endbr64
a_13123d:
    push r15
a_13123f:
    push r14
a_131241:
    push r13
a_131243:
    push r12
a_131245:
    push rbp
a_131246:
    push rbx
a_131247:
    sub rsp, 0x38
a_13124b:
    test r8, r8
a_13124e:
    mov dword ptr [rsp + 0x18], ecx
a_131252:
    mov rbx, rdi
a_131255:
    mov r14, rsi
a_131258:
    mov r13, rdx
a_13125b:
    mov rbp, r8
a_13125e:
    .byte 0x74
    .byte (a_131267 - . - 1) & 0xff
a_131260:
    mov dword ptr [r8], 0
a_131267:
    xor eax, eax
a_131269:
    test rbx, rbx
a_13126c:
    .byte 0x0f, 0x84
    .long a_1315ba - . - 4
a_131272:
    test r14, r14
a_131275:
    mov rdx, qword ptr [rbx + 0x68]
a_131279:
    .byte 0x74
    .byte (a_131280 - . - 1) & 0xff
a_13127b:
    test rdx, rdx
a_13127e:
    .byte 0x75
    .byte (a_13128c - . - 1) & 0xff
a_131280:
    mov dword ptr [rbx + 0x1c], 0x18
a_131287:
    .byte 0xe9
    .long a_1313c6 - . - 4
a_13128c:
    test byte ptr [rdx + 0x61], 8
a_131290:
    mov rax, qword ptr [rip + d_18a628]
a_131297:
    .byte 0x0f, 0x85
    .long a_1313cd - . - 4
a_13129d:
    cmp dword ptr [rbx + 0x14], 1
a_1312a1:
    .byte 0x0f, 0x85
    .long a_1313cd - . - 4
a_1312a7:
    test dword ptr [rsp + 0x18], 0x300
a_1312af:
    .byte 0x0f, 0x85
    .long a_1313cd - . - 4
a_1312b5:
    test r13, r13
a_1312b8:
    .byte 0x0f, 0x85
    .long a_1313cd - . - 4
a_1312be:
    cmp qword ptr [rdx + 0x48], 0
a_1312c3:
    .byte 0x0f, 0x84
    .long a_1313cd - . - 4
a_1312c9:
    mov r15, qword ptr [rdx + 0x40]
a_1312cd:
    mov qword ptr [rsp + 8], rdx
a_1312d2:
    mov r12d, dword ptr [rbx + 0x10]
a_1312d6:
    mov rdi, r14
a_1312d9:
    call rax
a_1312db:
    test rbp, rbp
a_1312de:
    mov rdx, qword ptr [rsp + 8]
a_1312e3:
    .byte 0x74
    .byte (a_1312ec - . - 1) & 0xff
a_1312e5:
    mov dword ptr [rbp], 0
a_1312ec:
    test r12d, r12d
a_1312ef:
    .byte 0x0f, 0x84
    .long a_1313bf - . - 4
a_1312f5:
    mov rdi, qword ptr [rdx]
a_1312f8:
    dec r12
a_1312fb:
    xor r9d, r9d
a_1312fe:
    mov qword ptr [rsp + 8], rdi
a_131303:
    mov rdi, qword ptr [rdx + 0x20]
a_131307:
    mov qword ptr [rsp + 0x10], rdi
a_13130c:
    mov rdi, r12
a_13130f:
    mov rcx, qword ptr [rsp + 0x10]
a_131314:
    sub rdi, r9
a_131317:
    sar rdi, 1
a_13131a:
    mov r10, r14
a_13131d:
    add rdi, r9
a_131320:
    mov edx, edi
a_131322:
    mov edx, dword ptr [r15 + rdx*4]
a_131326:
    mov r11, rdx
a_131329:
    mov edx, dword ptr [rcx + rdx*4]
a_13132c:
    add rdx, qword ptr [rsp + 8]
a_131331:
    movzx ecx, word ptr [rdx + 0x1c]
a_131335:
    add rdx, 0x2e
a_131339:
    mov esi, ecx
a_13133b:
    cmp eax, ecx
a_13133d:
    cmovbe esi, eax
a_131340:
    xor r8d, r8d
a_131343:
    mov esi, esi
a_131345:
    add rsi, rdx
a_131348:
    mov qword ptr [rsp + 0x18], rsi
a_13134d:
    xor esi, esi
a_13134f:
    cmp qword ptr [rsp + 0x18], rdx
a_131354:
    .byte 0x76
    .byte (a_131384 - . - 1) & 0xff
a_131356:
    mov r8b, byte ptr [rdx]
a_131359:
    lea esi, [r8 - 0x41]
a_13135d:
    cmp sil, 0x19
a_131361:
    .byte 0x77
    .byte (a_131367 - . - 1) & 0xff
a_131363:
    add r8d, 0x20
a_131367:
    mov sil, byte ptr [r10]
a_13136a:
    lea r13d, [rsi - 0x41]
a_13136e:
    cmp r13b, 0x19
a_131372:
    .byte 0x77
    .byte (a_131377 - . - 1) & 0xff
a_131374:
    add esi, 0x20
a_131377:
    cmp r8b, sil
a_13137a:
    .byte 0x75
    .byte (a_13138a - . - 1) & 0xff
a_13137c:
    inc rdx
a_13137f:
    inc r10
a_131382:
    .byte 0xeb
    .byte (a_13134f - . - 1) & 0xff
a_131384:
    .byte 0x75
    .byte (a_13138a - . - 1) & 0xff
a_131386:
    sub ecx, eax
a_131388:
    .byte 0xeb
    .byte (a_131394 - . - 1) & 0xff
a_13138a:
    movzx ecx, r8b
a_13138e:
    movzx esi, sil
a_131392:
    sub ecx, esi
a_131394:
    test ecx, ecx
a_131396:
    .byte 0x75
    .byte (a_1313aa - . - 1) & 0xff
a_131398:
    test rbp, rbp
a_13139b:
    .byte 0x0f, 0x84
    .long a_131494 - . - 4
a_1313a1:
    mov dword ptr [rbp], r11d
a_1313a5:
    .byte 0xe9
    .long a_131494 - . - 4
a_1313aa:
    .byte 0x79
    .byte (a_1313b2 - . - 1) & 0xff
a_1313ac:
    lea r9, [rdi + 1]
a_1313b0:
    .byte 0xeb
    .byte (a_1313b6 - . - 1) & 0xff
a_1313b2:
    lea r12, [rdi - 1]
a_1313b6:
    cmp r12, r9
a_1313b9:
    .byte 0x0f, 0x8d
    .long a_13130c - . - 4
a_1313bf:
    mov dword ptr [rbx + 0x1c], 0x1c
a_1313c6:
    xor eax, eax
a_1313c8:
    .byte 0xe9
    .long a_1315ba - . - 4
a_1313cd:
    mov rdi, r14
a_1313d0:
    call rax
a_1313d2:
    cmp rax, 0xffff
a_1313d8:
    mov qword ptr [rsp + 0x10], rax
a_1313dd:
    .byte 0x0f, 0x87
    .long a_131280 - . - 4
a_1313e3:
    test r13, r13
a_1313e6:
    .byte 0x0f, 0x84
    .long a_13149e - . - 4
a_1313ec:
    mov rdi, r13
a_1313ef:
    call qword ptr [rip + d_18a628]
a_1313f5:
    cmp rax, 0xffff
a_1313fb:
    mov r12, rax
a_1313fe:
    .byte 0x0f, 0x87
    .long a_131280 - . - 4
a_131404:
    .byte 0xe9
    .long a_1314a1 - . - 4
a_131409:
    movzx r9d, word ptr [r15 + 0x20]
a_13140e:
    movzx esi, word ptr [r15 + 0x1e]
a_131413:
    cmp r9, r12
a_131416:
    .byte 0x0f, 0x84
    .long a_1314ae - . - 4
a_13141c:
    inc dword ptr [rsp + 8]
a_131420:
    mov eax, dword ptr [rsp + 8]
a_131424:
    cmp dword ptr [rbx + 0x10], eax
a_131427:
    .byte 0x76
    .byte (a_1313bf - . - 1) & 0xff
a_131429:
    mov rdx, qword ptr [rbx + 0x68]
a_13142d:
    mov eax, dword ptr [rsp + 8]
a_131431:
    mov rcx, qword ptr [rdx + 0x20]
a_131435:
    mov r15d, dword ptr [rcx + rax*4]
a_131439:
    add r15, qword ptr [rdx]
a_13143c:
    movzx r8d, word ptr [r15 + 0x1c]
a_131441:
    cmp r8, qword ptr [rsp + 0x10]
a_131446:
    .byte 0x72
    .byte (a_13141c - . - 1) & 0xff
a_131448:
    test r12, r12
a_13144b:
    lea r10, [r15 + 0x2e]
a_13144f:
    .byte 0x75
    .byte (a_131409 - . - 1) & 0xff
a_131451:
    bt dword ptr [rsp + 0x18], 9
a_131457:
    .byte 0x0f, 0x82
    .long a_13152c - . - 4
a_13145d:
    mov eax, r8d
a_131460:
    cmp rax, qword ptr [rsp + 0x10]
a_131465:
    .byte 0x75
    .byte (a_13141c - . - 1) & 0xff
a_131467:
    bt dword ptr [rsp + 0x18], 8
a_13146d:
    .byte 0x0f, 0x83
    .long a_131577 - . - 4
a_131473:
    mov rdx, qword ptr [rsp + 0x10]
a_131478:
    mov rsi, r10
a_13147b:
    mov rdi, r14
a_13147e:
    call qword ptr [rip + d_18a5b0]
a_131484:
    test eax, eax
a_131486:
    .byte 0x75
    .byte (a_13141c - . - 1) & 0xff
a_131488:
    test rbp, rbp
a_13148b:
    .byte 0x74
    .byte (a_131494 - . - 1) & 0xff
a_13148d:
    mov eax, dword ptr [rsp + 8]
a_131491:
    mov dword ptr [rbp], eax
a_131494:
    mov eax, 1
a_131499:
    .byte 0xe9
    .long a_1315ba - . - 4
a_13149e:
    xor r12d, r12d
a_1314a1:
    mov dword ptr [rsp + 8], 0
a_1314a9:
    .byte 0xe9
    .long a_131420 - . - 4
a_1314ae:
    add rsi, r8
a_1314b1:
    add rsi, r10
a_1314b4:
    bt dword ptr [rsp + 0x18], 8
a_1314ba:
    .byte 0x73
    .byte (a_1314e9 - . - 1) & 0xff
a_1314bc:
    mov qword ptr [rsp + 0x28], r10
a_1314c1:
    mov rdx, r12
a_1314c4:
    mov dword ptr [rsp + 0x24], r8d
a_1314c9:
    mov rdi, r13
a_1314cc:
    call qword ptr [rip + d_18a5b0]
a_1314d2:
    mov r8d, dword ptr [rsp + 0x24]
a_1314d7:
    test eax, eax
a_1314d9:
    mov r10, qword ptr [rsp + 0x28]
a_1314de:
    .byte 0x0f, 0x84
    .long a_131451 - . - 4
a_1314e4:
    .byte 0xe9
    .long a_13141c - . - 4
a_1314e9:
    xor eax, eax
a_1314eb:
    cmp r9d, eax
a_1314ee:
    .byte 0x0f, 0x86
    .long a_131451 - . - 4
a_1314f4:
    movsx edi, byte ptr [r13 + rax]
a_1314fa:
    lea ecx, [rdi - 0x41]
a_1314fd:
    mov edx, edi
a_1314ff:
    cmp cl, 0x19
a_131502:
    .byte 0x77
    .byte (a_13150a - . - 1) & 0xff
a_131504:
    add edx, 0x20
a_131507:
    movsx edi, dl
a_13150a:
    movsx ecx, byte ptr [rsi + rax]
a_13150e:
    lea r11d, [rcx - 0x41]
a_131512:
    mov edx, ecx
a_131514:
    cmp r11b, 0x19
a_131518:
    .byte 0x77
    .byte (a_131520 - . - 1) & 0xff
a_13151a:
    add edx, 0x20
a_13151d:
    movsx ecx, dl
a_131520:
    inc rax
a_131523:
    cmp edi, ecx
a_131525:
    .byte 0x74
    .byte (a_1314eb - . - 1) & 0xff
a_131527:
    .byte 0xe9
    .long a_13141c - . - 4
a_13152c:
    test r8d, r8d
a_13152f:
    .byte 0x0f, 0x84
    .long a_13145d - . - 4
a_131535:
    lea eax, [r8 - 1]
a_131539:
    mov dil, byte ptr [r15 + rax + 0x2e]
a_13153e:
    mov edx, eax
a_131540:
    lea ecx, [rdi - 0x2f]
a_131543:
    cmp cl, 0x2d
a_131546:
    .byte 0x77
    .byte (a_13155d - . - 1) & 0xff
a_131548:
    movabs rdi, 0xffffdffffffff7fe
a_131552:
    sar rdi, cl
a_131555:
    mov rcx, rdi
a_131558:
    and cl, 1
a_13155b:
    .byte 0x74
    .byte (a_131567 - . - 1) & 0xff
a_13155d:
    dec rax
a_131560:
    cmp eax, -1
a_131563:
    mov edx, eax
a_131565:
    .byte 0x75
    .byte (a_131539 - . - 1) & 0xff
a_131567:
    inc edx
a_131569:
    movsxd rax, edx
a_13156c:
    sub r8d, edx
a_13156f:
    add r10, rax
a_131572:
    .byte 0xe9
    .long a_13145d - . - 4
a_131577:
    xor eax, eax
a_131579:
    cmp r8d, eax
a_13157c:
    .byte 0x0f, 0x86
    .long a_131488 - . - 4
a_131582:
    movsx ecx, byte ptr [r14 + rax]
a_131587:
    lea esi, [rcx - 0x41]
a_13158a:
    mov edx, ecx
a_13158c:
    cmp sil, 0x19
a_131590:
    .byte 0x77
    .byte (a_131598 - . - 1) & 0xff
a_131592:
    add edx, 0x20
a_131595:
    movsx ecx, dl
a_131598:
    movsx esi, byte ptr [r10 + rax]
a_13159d:
    lea edi, [rsi - 0x41]
a_1315a0:
    mov edx, esi
a_1315a2:
    cmp dil, 0x19
a_1315a6:
    .byte 0x77
    .byte (a_1315ae - . - 1) & 0xff
a_1315a8:
    add edx, 0x20
a_1315ab:
    movsx esi, dl
a_1315ae:
    inc rax
a_1315b1:
    cmp ecx, esi
a_1315b3:
    .byte 0x74
    .byte (a_131579 - . - 1) & 0xff
a_1315b5:
    .byte 0xe9
    .long a_13141c - . - 4
a_1315ba:
    add rsp, 0x38
a_1315be:
    pop rbx
a_1315bf:
    pop rbp
a_1315c0:
    pop r12
a_1315c2:
    pop r13
a_1315c4:
    pop r14
a_1315c6:
    pop r15
a_1315c8:
    ret
