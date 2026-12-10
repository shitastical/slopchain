/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_12b21c, "ax"
    .globl f_sub_12b21c
f_sub_12b21c:
    .globl a_12b21c
a_12b21c:
    push r15
a_12b21e:
    push r14
a_12b220:
    push r13
a_12b222:
    push r12
a_12b224:
    push rbp
a_12b225:
    mov ebp, esi
a_12b227:
    push rbx
a_12b228:
    xor esi, esi
a_12b22a:
    push rcx
a_12b22b:
    test byte ptr [rdi + 0x12], 8
a_12b22f:
    mov rbx, rdi
a_12b232:
    .byte 0x74
    .byte (a_12b241 - . - 1) & 0xff
a_12b234:
    mov eax, dword ptr [rdi + 0x24]
a_12b237:
    sub eax, dword ptr [rdi + 0x58]
a_12b23a:
    cmp eax, dword ptr [rdi + 0x2c]
a_12b23d:
    setbe sil
a_12b241:
    cmp qword ptr [rbx], 0
a_12b245:
    .byte 0x75
    .byte (a_12b26c - . - 1) & 0xff
a_12b247:
    mov rax, qword ptr [rbx + 0xa0]
a_12b24e:
    mov r12, qword ptr [rbx + 0xc0]
a_12b255:
    mov rax, qword ptr [rax]
a_12b258:
    sub rax, r12
a_12b25b:
    cmp rax, 0x14ccb
a_12b261:
    .byte 0x76
    .byte (a_12b26c - . - 1) & 0xff
a_12b263:
    add r12, qword ptr [rbx + 0x90]
a_12b26a:
    .byte 0xeb
    .byte (a_12b273 - . - 1) & 0xff
a_12b26c:
    lea r12, [rbx + 0x392aa]
a_12b273:
    mov rdx, qword ptr [rbx + 0x38]
a_12b277:
    lea rax, [r12 + 0x14cbc]
a_12b27f:
    mov qword ptr [rbx + 0x40], r12
a_12b283:
    mov ecx, dword ptr [rbx + 0x50]
a_12b286:
    mov qword ptr [rbx + 0x48], rax
a_12b28a:
    mov qword ptr [rbx + 0x70], 0
a_12b292:
    movzx eax, byte ptr [rdx]
a_12b295:
    sar eax, cl
a_12b297:
    mov byte ptr [rdx], al
a_12b299:
    xor eax, eax
a_12b29b:
    mov edx, dword ptr [rbx + 0x10]
a_12b29e:
    cmp dword ptr [rbx + 0x50], 8
a_12b2a2:
    sete al
a_12b2a5:
    sub qword ptr [rbx + 0x30], rax
a_12b2a9:
    bt edx, 0xc
a_12b2ad:
    .byte 0x72
    .byte (a_12b2c8 - . - 1) & 0xff
a_12b2af:
    mov ecx, dword ptr [rbx + 0x5c]
a_12b2b2:
    xor eax, eax
a_12b2b4:
    cmp ebp, 4
a_12b2b7:
    sete al
a_12b2ba:
    shl eax, cl
a_12b2bc:
    lea r13d, [rcx + 1]
a_12b2c0:
    or dword ptr [rbx + 0x60], eax
a_12b2c3:
    .byte 0xe9
    .long a_12b3ba - . - 4
a_12b2c8:
    cmp dword ptr [rbx + 0x7c], 0
a_12b2cc:
    .byte 0x75
    .byte (a_12b2af - . - 1) & 0xff
a_12b2ce:
    xor eax, eax
a_12b2d0:
    lea rdi, [rip + d_184008]
a_12b2d7:
    and edx, 0xfff
a_12b2dd:
    cmp dword ptr [rdi + rax*4], edx
a_12b2e0:
    mov ecx, eax
a_12b2e2:
    .byte 0x74
    .byte (a_12b2f1 - . - 1) & 0xff
a_12b2e4:
    inc rax
a_12b2e7:
    cmp rax, 0xb
a_12b2eb:
    .byte 0x75
    .byte (a_12b2dd - . - 1) & 0xff
a_12b2ed:
    mov al, 3
a_12b2ef:
    .byte 0xeb
    .byte (a_12b308 - . - 1) & 0xff
a_12b2f1:
    xor eax, eax
a_12b2f3:
    cmp ecx, 1
a_12b2f6:
    .byte 0x76
    .byte (a_12b308 - . - 1) & 0xff
a_12b2f8:
    cmp ecx, 5
a_12b2fb:
    mov al, 1
a_12b2fd:
    .byte 0x76
    .byte (a_12b308 - . - 1) & 0xff
a_12b2ff:
    cmp ecx, 6
a_12b302:
    setne al
a_12b305:
    add eax, 2
a_12b308:
    movzx ecx, al
a_12b30b:
    mov edi, 0x1f
a_12b310:
    shl ecx, 6
a_12b313:
    xor edx, edx
a_12b315:
    or ch, 0x78
a_12b318:
    mov eax, ecx
a_12b31a:
    div edi
a_12b31c:
    lea eax, [rcx + 0x1f]
a_12b31f:
    mov ecx, dword ptr [rbx + 0x5c]
a_12b322:
    sub eax, edx
a_12b324:
    mov edx, 0x78
a_12b329:
    shl edx, cl
a_12b32b:
    or dword ptr [rbx + 0x60], edx
a_12b32e:
    add ecx, 8
a_12b331:
    cmp ecx, 7
a_12b334:
    mov dword ptr [rbx + 0x5c], ecx
a_12b337:
    mov rdx, qword ptr [rbx + 0x40]
a_12b33b:
    mov r8, qword ptr [rbx + 0x48]
a_12b33f:
    mov edi, dword ptr [rbx + 0x60]
a_12b342:
    .byte 0x76
    .byte (a_12b360 - . - 1) & 0xff
a_12b344:
    cmp rdx, r8
a_12b347:
    .byte 0x73
    .byte (a_12b354 - . - 1) & 0xff
a_12b349:
    lea rcx, [rdx + 1]
a_12b34d:
    mov qword ptr [rbx + 0x40], rcx
a_12b351:
    mov byte ptr [rdx], dil
a_12b354:
    mov edi, dword ptr [rbx + 0x5c]
a_12b357:
    shr dword ptr [rbx + 0x60], 8
a_12b35b:
    lea ecx, [rdi - 8]
a_12b35e:
    .byte 0xeb
    .byte (a_12b331 - . - 1) & 0xff
a_12b360:
    movzx eax, al
a_12b363:
    shl eax, cl
a_12b365:
    add ecx, 8
a_12b368:
    or eax, edi
a_12b36a:
    mov dword ptr [rbx + 0x5c], ecx
a_12b36d:
    mov dword ptr [rbx + 0x60], eax
a_12b370:
    mov rax, qword ptr [rbx + 0x40]
a_12b374:
    cmp rax, qword ptr [rbx + 0x48]
a_12b378:
    .byte 0x73
    .byte (a_12b387 - . - 1) & 0xff
a_12b37a:
    mov edx, dword ptr [rbx + 0x60]
a_12b37d:
    lea rcx, [rax + 1]
a_12b381:
    mov qword ptr [rbx + 0x40], rcx
a_12b385:
    mov byte ptr [rax], dl
a_12b387:
    mov eax, dword ptr [rbx + 0x5c]
a_12b38a:
    shr dword ptr [rbx + 0x60], 8
a_12b38e:
    sub eax, 8
a_12b391:
    cmp eax, 7
a_12b394:
    mov dword ptr [rbx + 0x5c], eax
a_12b397:
    .byte 0x77
    .byte (a_12b370 - . - 1) & 0xff
a_12b399:
    .byte 0xe9
    .long a_12b2af - . - 4
a_12b39e:
    cmp qword ptr [rbx + 0x48], r14
a_12b3a2:
    .byte 0x76
    .byte (a_12b3af - . - 1) & 0xff
a_12b3a4:
    lea rax, [r14 + 1]
a_12b3a8:
    mov qword ptr [rbx + 0x40], rax
a_12b3ac:
    mov byte ptr [r14], r15b
a_12b3af:
    mov eax, dword ptr [rbx + 0x5c]
a_12b3b2:
    shr dword ptr [rbx + 0x60], 8
a_12b3b6:
    lea r13d, [rax - 8]
a_12b3ba:
    cmp r13d, 7
a_12b3be:
    mov dword ptr [rbx + 0x5c], r13d
a_12b3c2:
    mov r14, qword ptr [rbx + 0x40]
a_12b3c6:
    mov r15d, dword ptr [rbx + 0x60]
a_12b3ca:
    .byte 0x77
    .byte (a_12b39e - . - 1) & 0xff
a_12b3cc:
    test sil, sil
a_12b3cf:
    .byte 0x75
    .byte (a_12b40e - . - 1) & 0xff
a_12b3d1:
    test byte ptr [rbx + 0x12], 4
a_12b3d5:
    mov sil, 1
a_12b3d8:
    .byte 0x75
    .byte (a_12b3e2 - . - 1) & 0xff
a_12b3da:
    cmp dword ptr [rbx + 0x54], 0x2f
a_12b3de:
    setbe sil
a_12b3e2:
    movzx esi, sil
a_12b3e6:
    mov rdi, rbx
a_12b3e9:
    call a_12aec7
a_12b3ee:
    mov ecx, dword ptr [rbx + 0x54]
a_12b3f1:
    test ecx, ecx
a_12b3f3:
    .byte 0x0f, 0x84
    .long a_12b535 - . - 4
a_12b3f9:
    mov rdx, qword ptr [rbx + 0x40]
a_12b3fd:
    sub rdx, r14
a_12b400:
    inc rdx
a_12b403:
    cmp rdx, rcx
a_12b406:
    .byte 0x0f, 0x8c
    .long a_12b535 - . - 4
a_12b40c:
    .byte 0xeb
    .byte (a_12b410 - . - 1) & 0xff
a_12b40e:
    xor eax, eax
a_12b410:
    mov edx, dword ptr [rbx + 0x24]
a_12b413:
    sub edx, dword ptr [rbx + 0x58]
a_12b416:
    cmp edx, dword ptr [rbx + 0x2c]
a_12b419:
    .byte 0x0f, 0x87
    .long a_12b535 - . - 4
a_12b41f:
    mov qword ptr [rbx + 0x40], r14
a_12b423:
    add r13d, 2
a_12b427:
    mov dword ptr [rbx + 0x60], r15d
a_12b42b:
    cmp r13d, 7
a_12b42f:
    mov dword ptr [rbx + 0x5c], r13d
a_12b433:
    mov edx, dword ptr [rbx + 0x60]
a_12b436:
    .byte 0x76
    .byte (a_12b459 - . - 1) & 0xff
a_12b438:
    mov rax, qword ptr [rbx + 0x40]
a_12b43c:
    cmp rax, qword ptr [rbx + 0x48]
a_12b440:
    .byte 0x73
    .byte (a_12b44c - . - 1) & 0xff
a_12b442:
    lea rcx, [rax + 1]
a_12b446:
    mov qword ptr [rbx + 0x40], rcx
a_12b44a:
    mov byte ptr [rax], dl
a_12b44c:
    mov eax, dword ptr [rbx + 0x5c]
a_12b44f:
    shr dword ptr [rbx + 0x60], 8
a_12b453:
    lea r13d, [rax - 8]
a_12b457:
    .byte 0xeb
    .byte (a_12b42b - . - 1) & 0xff
a_12b459:
    test r13d, r13d
a_12b45c:
    .byte 0x75
    .byte (a_12b465 - . - 1) & 0xff
a_12b45e:
    mov edx, 2
a_12b463:
    .byte 0xeb
    .byte (a_12b4d0 - . - 1) & 0xff
a_12b465:
    mov dword ptr [rbx + 0x5c], 8
a_12b46c:
    mov rax, qword ptr [rbx + 0x40]
a_12b470:
    cmp rax, qword ptr [rbx + 0x48]
a_12b474:
    .byte 0x73
    .byte (a_12b483 - . - 1) & 0xff
a_12b476:
    mov edx, dword ptr [rbx + 0x60]
a_12b479:
    lea rcx, [rax + 1]
a_12b47d:
    mov qword ptr [rbx + 0x40], rcx
a_12b481:
    mov byte ptr [rax], dl
a_12b483:
    mov eax, dword ptr [rbx + 0x5c]
a_12b486:
    shr dword ptr [rbx + 0x60], 8
a_12b48a:
    sub eax, 8
a_12b48d:
    cmp eax, 7
a_12b490:
    mov dword ptr [rbx + 0x5c], eax
a_12b493:
    .byte 0x77
    .byte (a_12b46c - . - 1) & 0xff
a_12b495:
    .byte 0xeb
    .byte (a_12b45e - . - 1) & 0xff
a_12b497:
    mov rax, qword ptr [rbx + 0x40]
a_12b49b:
    cmp rax, qword ptr [rbx + 0x48]
a_12b49f:
    .byte 0x73
    .byte (a_12b4ae - . - 1) & 0xff
a_12b4a1:
    mov ecx, dword ptr [rbx + 0x60]
a_12b4a4:
    lea rsi, [rax + 1]
a_12b4a8:
    mov qword ptr [rbx + 0x40], rsi
a_12b4ac:
    mov byte ptr [rax], cl
a_12b4ae:
    mov eax, dword ptr [rbx + 0x5c]
a_12b4b1:
    shr dword ptr [rbx + 0x60], 8
a_12b4b5:
    lea ecx, [rax - 8]
a_12b4b8:
    cmp ecx, 7
a_12b4bb:
    mov dword ptr [rbx + 0x5c], ecx
a_12b4be:
    .byte 0x77
    .byte (a_12b497 - . - 1) & 0xff
a_12b4c0:
    xor dword ptr [rbx + 0x54], 0xffff
a_12b4c7:
    dec edx
a_12b4c9:
    .byte 0x74
    .byte (a_12b4e1 - . - 1) & 0xff
a_12b4cb:
    mov edx, 1
a_12b4d0:
    mov ecx, dword ptr [rbx + 0x5c]
a_12b4d3:
    movzx eax, word ptr [rbx + 0x54]
a_12b4d7:
    shl eax, cl
a_12b4d9:
    add ecx, 0x10
a_12b4dc:
    or dword ptr [rbx + 0x60], eax
a_12b4df:
    .byte 0xeb
    .byte (a_12b4b8 - . - 1) & 0xff
a_12b4e1:
    xor eax, eax
a_12b4e3:
    cmp dword ptr [rbx + 0x54], eax
a_12b4e6:
    .byte 0x76
    .byte (a_12b552 - . - 1) & 0xff
a_12b4e8:
    mov edx, dword ptr [rbx + 0x58]
a_12b4eb:
    mov ecx, dword ptr [rbx + 0x5c]
a_12b4ee:
    add edx, eax
a_12b4f0:
    and edx, 0x7fff
a_12b4f6:
    movzx edx, byte ptr [rbx + rdx + 0xc8]
a_12b4fe:
    shl edx, cl
a_12b500:
    or dword ptr [rbx + 0x60], edx
a_12b503:
    add ecx, 8
a_12b506:
    cmp ecx, 7
a_12b509:
    mov dword ptr [rbx + 0x5c], ecx
a_12b50c:
    .byte 0x76
    .byte (a_12b531 - . - 1) & 0xff
a_12b50e:
    mov rdx, qword ptr [rbx + 0x40]
a_12b512:
    cmp rdx, qword ptr [rbx + 0x48]
a_12b516:
    .byte 0x73
    .byte (a_12b525 - . - 1) & 0xff
a_12b518:
    mov ecx, dword ptr [rbx + 0x60]
a_12b51b:
    lea rsi, [rdx + 1]
a_12b51f:
    mov qword ptr [rbx + 0x40], rsi
a_12b523:
    mov byte ptr [rdx], cl
a_12b525:
    mov edi, dword ptr [rbx + 0x5c]
a_12b528:
    shr dword ptr [rbx + 0x60], 8
a_12b52c:
    lea ecx, [rdi - 8]
a_12b52f:
    .byte 0xeb
    .byte (a_12b506 - . - 1) & 0xff
a_12b531:
    inc eax
a_12b533:
    .byte 0xeb
    .byte (a_12b4e3 - . - 1) & 0xff
a_12b535:
    test eax, eax
a_12b537:
    .byte 0x75
    .byte (a_12b552 - . - 1) & 0xff
a_12b539:
    mov qword ptr [rbx + 0x40], r14
a_12b53d:
    mov esi, 1
a_12b542:
    mov dword ptr [rbx + 0x60], r15d
a_12b546:
    mov rdi, rbx
a_12b549:
    mov dword ptr [rbx + 0x5c], r13d
a_12b54d:
    call a_12aec7
a_12b552:
    test ebp, ebp
a_12b554:
    .byte 0x75
    .byte (a_12b5bb - . - 1) & 0xff
a_12b556:
    xor esi, esi
a_12b558:
    lea rdi, [rbx + 0x81ca]
a_12b55f:
    mov edx, 0x240
a_12b564:
    call qword ptr [rip + d_18a650]
a_12b56a:
    xor esi, esi
a_12b56c:
    lea rdi, [rbx + 0x840a]
a_12b573:
    mov edx, 0x40
a_12b578:
    call qword ptr [rip + d_18a650]
a_12b57e:
    mov rbp, qword ptr [rbx + 0x40]
a_12b582:
    lea rax, [rbx + 0x92ab]
a_12b589:
    mov qword ptr [rbx + 0x30], rax
a_12b58d:
    inc dword ptr [rbx + 0x7c]
a_12b590:
    lea rax, [rbx + 0x92aa]
a_12b597:
    mov qword ptr [rbx + 0x38], rax
a_12b59b:
    mov eax, dword ptr [rbx + 0x54]
a_12b59e:
    sub rbp, r12
a_12b5a1:
    add dword ptr [rbx + 0x58], eax
a_12b5a4:
    test ebp, ebp
a_12b5a6:
    mov qword ptr [rbx + 0x50], 8
a_12b5ae:
    mov esi, ebp
a_12b5b0:
    .byte 0x0f, 0x85
    .long a_12b709 - . - 4
a_12b5b6:
    .byte 0xe9
    .long a_12b7a4 - . - 4
a_12b5bb:
    mov edx, dword ptr [rbx + 0x5c]
a_12b5be:
    cmp ebp, 4
a_12b5c1:
    lea eax, [rdx + 3]
a_12b5c4:
    .byte 0x0f, 0x85
    .long a_12b675 - . - 4
a_12b5ca:
    test edx, edx
a_12b5cc:
    .byte 0x75
    .byte (a_12b5de - . - 1) & 0xff
a_12b5ce:
    test byte ptr [rbx + 0x11], 0x10
a_12b5d2:
    .byte 0x74
    .byte (a_12b556 - . - 1) & 0xff
a_12b5d4:
    mov edx, dword ptr [rbx + 0x20]
a_12b5d7:
    mov eax, 4
a_12b5dc:
    .byte 0xeb
    .byte (a_12b645 - . - 1) & 0xff
a_12b5de:
    mov dword ptr [rbx + 0x5c], 8
a_12b5e5:
    mov rax, qword ptr [rbx + 0x40]
a_12b5e9:
    cmp rax, qword ptr [rbx + 0x48]
a_12b5ed:
    .byte 0x73
    .byte (a_12b5fc - . - 1) & 0xff
a_12b5ef:
    mov edx, dword ptr [rbx + 0x60]
a_12b5f2:
    lea rcx, [rax + 1]
a_12b5f6:
    mov qword ptr [rbx + 0x40], rcx
a_12b5fa:
    mov byte ptr [rax], dl
a_12b5fc:
    mov eax, dword ptr [rbx + 0x5c]
a_12b5ff:
    shr dword ptr [rbx + 0x60], 8
a_12b603:
    sub eax, 8
a_12b606:
    cmp eax, 7
a_12b609:
    mov dword ptr [rbx + 0x5c], eax
a_12b60c:
    .byte 0x77
    .byte (a_12b5e5 - . - 1) & 0xff
a_12b60e:
    .byte 0xeb
    .byte (a_12b5ce - . - 1) & 0xff
a_12b610:
    mov rcx, qword ptr [rbx + 0x40]
a_12b614:
    cmp rcx, qword ptr [rbx + 0x48]
a_12b618:
    .byte 0x73
    .byte (a_12b628 - . - 1) & 0xff
a_12b61a:
    mov esi, dword ptr [rbx + 0x60]
a_12b61d:
    lea rdi, [rcx + 1]
a_12b621:
    mov qword ptr [rbx + 0x40], rdi
a_12b625:
    mov byte ptr [rcx], sil
a_12b628:
    mov esi, dword ptr [rbx + 0x5c]
a_12b62b:
    shr dword ptr [rbx + 0x60], 8
a_12b62f:
    lea ecx, [rsi - 8]
a_12b632:
    cmp ecx, 7
a_12b635:
    mov dword ptr [rbx + 0x5c], ecx
a_12b638:
    .byte 0x77
    .byte (a_12b610 - . - 1) & 0xff
a_12b63a:
    shl edx, 8
a_12b63d:
    dec eax
a_12b63f:
    .byte 0x0f, 0x84
    .long a_12b556 - . - 4
a_12b645:
    mov ecx, dword ptr [rbx + 0x5c]
a_12b648:
    mov esi, edx
a_12b64a:
    shr esi, 0x18
a_12b64d:
    shl esi, cl
a_12b64f:
    add ecx, 8
a_12b652:
    or dword ptr [rbx + 0x60], esi
a_12b655:
    .byte 0xeb
    .byte (a_12b632 - . - 1) & 0xff
a_12b657:
    mov rax, qword ptr [rbx + 0x40]
a_12b65b:
    cmp rax, qword ptr [rbx + 0x48]
a_12b65f:
    .byte 0x73
    .byte (a_12b66b - . - 1) & 0xff
a_12b661:
    lea rcx, [rax + 1]
a_12b665:
    mov qword ptr [rbx + 0x40], rcx
a_12b669:
    mov byte ptr [rax], dl
a_12b66b:
    mov eax, dword ptr [rbx + 0x5c]
a_12b66e:
    shr dword ptr [rbx + 0x60], 8
a_12b672:
    sub eax, 8
a_12b675:
    cmp eax, 7
a_12b678:
    mov dword ptr [rbx + 0x5c], eax
a_12b67b:
    mov edx, dword ptr [rbx + 0x60]
a_12b67e:
    .byte 0x77
    .byte (a_12b657 - . - 1) & 0xff
a_12b680:
    test eax, eax
a_12b682:
    .byte 0x75
    .byte (a_12b68d - . - 1) & 0xff
a_12b684:
    mov esi, 2
a_12b689:
    xor eax, eax
a_12b68b:
    .byte 0xeb
    .byte (a_12b6fa - . - 1) & 0xff
a_12b68d:
    mov dword ptr [rbx + 0x5c], 8
a_12b694:
    mov rax, qword ptr [rbx + 0x40]
a_12b698:
    cmp rax, qword ptr [rbx + 0x48]
a_12b69c:
    .byte 0x73
    .byte (a_12b6ab - . - 1) & 0xff
a_12b69e:
    mov edx, dword ptr [rbx + 0x60]
a_12b6a1:
    lea rcx, [rax + 1]
a_12b6a5:
    mov qword ptr [rbx + 0x40], rcx
a_12b6a9:
    mov byte ptr [rax], dl
a_12b6ab:
    mov eax, dword ptr [rbx + 0x5c]
a_12b6ae:
    shr dword ptr [rbx + 0x60], 8
a_12b6b2:
    sub eax, 8
a_12b6b5:
    cmp eax, 7
a_12b6b8:
    mov dword ptr [rbx + 0x5c], eax
a_12b6bb:
    .byte 0x77
    .byte (a_12b694 - . - 1) & 0xff
a_12b6bd:
    .byte 0xeb
    .byte (a_12b684 - . - 1) & 0xff
a_12b6bf:
    mov rdx, qword ptr [rbx + 0x40]
a_12b6c3:
    cmp rdx, qword ptr [rbx + 0x48]
a_12b6c7:
    .byte 0x73
    .byte (a_12b6d6 - . - 1) & 0xff
a_12b6c9:
    mov ecx, dword ptr [rbx + 0x60]
a_12b6cc:
    lea rdi, [rdx + 1]
a_12b6d0:
    mov qword ptr [rbx + 0x40], rdi
a_12b6d4:
    mov byte ptr [rdx], cl
a_12b6d6:
    mov edi, dword ptr [rbx + 0x5c]
a_12b6d9:
    shr dword ptr [rbx + 0x60], 8
a_12b6dd:
    lea ecx, [rdi - 8]
a_12b6e0:
    cmp ecx, 7
a_12b6e3:
    mov dword ptr [rbx + 0x5c], ecx
a_12b6e6:
    .byte 0x77
    .byte (a_12b6bf - . - 1) & 0xff
a_12b6e8:
    xor eax, 0xffff
a_12b6ed:
    dec esi
a_12b6ef:
    .byte 0x0f, 0x84
    .long a_12b556 - . - 4
a_12b6f5:
    mov esi, 1
a_12b6fa:
    mov ecx, dword ptr [rbx + 0x5c]
a_12b6fd:
    mov edx, eax
a_12b6ff:
    shl edx, cl
a_12b701:
    add ecx, 0x10
a_12b704:
    or dword ptr [rbx + 0x60], edx
a_12b707:
    .byte 0xeb
    .byte (a_12b6e0 - . - 1) & 0xff
a_12b709:
    mov rcx, qword ptr [rbx]
a_12b70c:
    lea r8, [rbx + 0x392aa]
a_12b713:
    test rcx, rcx
a_12b716:
    .byte 0x74
    .byte (a_12b74c - . - 1) & 0xff
a_12b718:
    mov rax, qword ptr [rbx + 0xb0]
a_12b71f:
    mov rdi, r8
a_12b722:
    mov rdx, qword ptr [rbx + 0x98]
a_12b729:
    sub rax, qword ptr [rbx + 0x88]
a_12b730:
    mov qword ptr [rdx], rax
a_12b733:
    mov rdx, qword ptr [rbx + 8]
a_12b737:
    call rcx
a_12b739:
    test eax, eax
a_12b73b:
    .byte 0x75
    .byte (a_12b7a4 - . - 1) & 0xff
a_12b73d:
    mov dword ptr [rbx + 0x84], 0xffffffff
a_12b747:
    or eax, 0xffffffff
a_12b74a:
    .byte 0xeb
    .byte (a_12b7a7 - . - 1) & 0xff
a_12b74c:
    cmp r12, r8
a_12b74f:
    mov rdi, qword ptr [rbx + 0xc0]
a_12b756:
    movsxd rax, ebp
a_12b759:
    .byte 0x75
    .byte (a_12b79a - . - 1) & 0xff
a_12b75b:
    mov rdx, qword ptr [rbx + 0xa0]
a_12b762:
    mov rsi, r12
a_12b765:
    mov r13, qword ptr [rdx]
a_12b768:
    sub r13, rdi
a_12b76b:
    cmp r13, rax
a_12b76e:
    cmova r13, rax
a_12b772:
    add rdi, qword ptr [rbx + 0x90]
a_12b779:
    movsxd r14, r13d
a_12b77c:
    mov rdx, r14
a_12b77f:
    call qword ptr [rip + d_18a658]
a_12b785:
    add qword ptr [rbx + 0xc0], r14
a_12b78c:
    sub ebp, r13d
a_12b78f:
    .byte 0x74
    .byte (a_12b7a4 - . - 1) & 0xff
a_12b791:
    mov dword ptr [rbx + 0x70], r13d
a_12b795:
    mov dword ptr [rbx + 0x74], ebp
a_12b798:
    .byte 0xeb
    .byte (a_12b7a4 - . - 1) & 0xff
a_12b79a:
    add rdi, rax
a_12b79d:
    mov qword ptr [rbx + 0xc0], rdi
a_12b7a4:
    mov eax, dword ptr [rbx + 0x74]
a_12b7a7:
    pop rdx
a_12b7a8:
    pop rbx
a_12b7a9:
    pop rbp
a_12b7aa:
    pop r12
a_12b7ac:
    pop r13
a_12b7ae:
    pop r14
a_12b7b0:
    pop r15
a_12b7b2:
    ret
