/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_133159, "ax"
    .globl f_sub_133159
f_sub_133159:
a_133159:
    endbr64
a_13315d:
    push r15
a_13315f:
    push r14
a_133161:
    push r13
a_133163:
    push r12
a_133165:
    push rbp
a_133166:
    push rbx
a_133167:
    sub rsp, 0x578
a_13316e:
    test rdi, rdi
a_133171:
    .byte 0x0f, 0x84
    .long a_133c17 - . - 4
a_133177:
    mov rbx, qword ptr [rdi + 0x68]
a_13317b:
    mov r15, rdi
a_13317e:
    test rbx, rbx
a_133181:
    .byte 0x74
    .byte (a_133193 - . - 1) & 0xff
a_133183:
    cmp dword ptr [rdi + 0x14], 2
a_133187:
    .byte 0x75
    .byte (a_133193 - . - 1) & 0xff
a_133189:
    cmp qword ptr [rsi + 0x48], 0
a_13318e:
    mov r12, rsi
a_133191:
    .byte 0x75
    .byte (a_1331a0 - . - 1) & 0xff
a_133193:
    mov dword ptr [r15 + 0x1c], 0x18
a_13319b:
    .byte 0xe9
    .long a_133c17 - . - 4
a_1331a0:
    mov rax, qword ptr [r12 + 0x68]
a_1331a5:
    mov esi, edx
a_1331a7:
    cmp dword ptr [rax + 0x64], 0
a_1331ab:
    .byte 0x74
    .byte (a_1331b3 - . - 1) & 0xff
a_1331ad:
    cmp dword ptr [rbx + 0x64], 0
a_1331b1:
    .byte 0x74
    .byte (a_133193 - . - 1) & 0xff
a_1331b3:
    cmp esi, dword ptr [r12 + 0x10]
a_1331b8:
    .byte 0x73
    .byte (a_133193 - . - 1) & 0xff
a_1331ba:
    mov rcx, qword ptr [rax + 0x20]
a_1331be:
    mov edx, esi
a_1331c0:
    mov edx, dword ptr [rcx + rdx*4]
a_1331c3:
    add rdx, qword ptr [rax]
a_1331c6:
    mov qword ptr [rsp], rdx
a_1331ca:
    .byte 0x74
    .byte (a_133193 - . - 1) & 0xff
a_1331cc:
    cmp dword ptr [rdx], 0x2014b50
a_1331d2:
    .byte 0x74
    .byte (a_1331e1 - . - 1) & 0xff
a_1331d4:
    mov dword ptr [r15 + 0x1c], 9
a_1331dc:
    .byte 0xe9
    .long a_133c17 - . - 4
a_1331e1:
    mov rax, qword ptr [rsp]
a_1331e5:
    movzx eax, word ptr [rax + 0x1c]
a_1331e9:
    mov dword ptr [rsp + 0x3c], eax
a_1331ed:
    mov word ptr [rsp + 0x30], ax
a_1331f2:
    mov rax, qword ptr [rsp]
a_1331f6:
    movzx eax, word ptr [rax + 0x20]
a_1331fa:
    mov dword ptr [rsp + 0x40], eax
a_1331fe:
    mov word ptr [rsp + 0x3a], ax
a_133203:
    mov rax, qword ptr [rsp]
a_133207:
    movzx eax, word ptr [rax + 0x1e]
a_13320b:
    mov dword ptr [rsp + 0x18], eax
a_13320f:
    mov word ptr [rsp + 0x5a], ax
a_133214:
    mov eax, dword ptr [rsp + 0x3c]
a_133218:
    add eax, dword ptr [rsp + 0x40]
a_13321c:
    add eax, dword ptr [rsp + 0x18]
a_133220:
    mov qword ptr [rsp + 0x20], rax
a_133225:
    mov dword ptr [rsp + 0x44], eax
a_133229:
    mov rcx, qword ptr [rsp + 0x20]
a_13322e:
    mov rax, qword ptr [rbx + 8]
a_133232:
    lea rdx, [rcx + rax + 0x4e]
a_133237:
    mov eax, 0xfffffffe
a_13323c:
    cmp rdx, rax
a_13323f:
    .byte 0x0f, 0x87
    .long a_133c0f - . - 4
a_133245:
    mov rdi, r15
a_133248:
    call a_12be06
a_13324d:
    cmp dword ptr [rbx + 0x64], 0
a_133251:
    mov dword ptr [rsp + 0x10], eax
a_133255:
    .byte 0x75
    .byte (a_13326e - . - 1) & 0xff
a_133257:
    cmp dword ptr [r15 + 0x10], 0xffff
a_13325f:
    .byte 0x75
    .byte (a_133275 - . - 1) & 0xff
a_133261:
    mov dword ptr [r15 + 0x1c], 2
a_133269:
    .byte 0xe9
    .long a_133c17 - . - 4
a_13326e:
    cmp dword ptr [r15 + 0x10], -1
a_133273:
    .byte 0xeb
    .byte (a_13325f - . - 1) & 0xff
a_133275:
    mov rdx, qword ptr [rsp]
a_133279:
    xor r8d, r8d
a_13327c:
    lea rcx, [rsp + 0x118]
a_133284:
    mov rdi, r12
a_133287:
    call a_130f78
a_13328c:
    test eax, eax
a_13328e:
    .byte 0x0f, 0x84
    .long a_133c17 - . - 4
a_133294:
    mov rax, qword ptr [rsp + 0x150]
a_13329c:
    lea rdx, [rsp + 0x88]
a_1332a4:
    mov rdi, qword ptr [r12 + 0x60]
a_1332a9:
    mov ecx, 0x1e
a_1332ae:
    mov qword ptr [rsp + 0x48], rax
a_1332b3:
    mov rax, qword ptr [r15]
a_1332b6:
    mov rsi, qword ptr [rsp + 0x48]
a_1332bb:
    mov qword ptr [rsp + 0x28], rax
a_1332c0:
    call qword ptr [r12 + 0x48]
a_1332c5:
    cmp rax, 0x1e
a_1332c9:
    .byte 0x0f, 0x85
    .long a_1335ed - . - 4
a_1332cf:
    cmp dword ptr [rsp + 0x88], 0x4034b50
a_1332da:
    .byte 0x0f, 0x85
    .long a_1331d4 - . - 4
a_1332e0:
    movzx r13d, word ptr [rsp + 0xa4]
a_1332e9:
    movzx eax, word ptr [rsp + 0xa2]
a_1332f1:
    mov esi, dword ptr [rsp + 0x9a]
a_1332f8:
    mov edx, dword ptr [rsp + 0x9e]
a_1332ff:
    mov ecx, r13d
a_133302:
    mov r14, rax
a_133305:
    add eax, r13d
a_133308:
    add rax, qword ptr [rsp + 0x138]
a_133310:
    test r13d, r13d
a_133313:
    mov qword ptr [rsp + 8], rax
a_133318:
    .byte 0x0f, 0x84
    .long a_133468 - . - 4
a_13331e:
    inc esi
a_133320:
    .byte 0x74
    .byte (a_13332c - . - 1) & 0xff
a_133322:
    xor ebp, ebp
a_133324:
    inc edx
a_133326:
    .byte 0x0f, 0x85
    .long a_13346a - . - 4
a_13332c:
    lea r8, [rsp + 0xd8]
a_133334:
    mov dword ptr [rsp + 0x5c], ecx
a_133338:
    mov qword ptr [rsp + 0x50], r8
a_13333d:
    xor esi, esi
a_13333f:
    mov rdi, r8
a_133342:
    mov edx, 0x20
a_133347:
    call qword ptr [rip + d_18a650]
a_13334d:
    mov ecx, dword ptr [rsp + 0x5c]
a_133351:
    mov dword ptr [rsp + 0xf0], 1
a_13335c:
    mov r8, qword ptr [rsp + 0x50]
a_133361:
    movzx ebp, cx
a_133364:
    cmp rbp, qword ptr [rsp + 0xe8]
a_13336c:
    .byte 0x77
    .byte (a_1333cc - . - 1) & 0xff
a_13336e:
    mov rax, qword ptr [rsp + 0x150]
a_133376:
    mov qword ptr [rsp + 0xe0], rbp
a_13337e:
    mov rdi, qword ptr [r12 + 0x60]
a_133383:
    mov rcx, rbp
a_133386:
    mov rdx, qword ptr [rsp + 0xd8]
a_13338e:
    lea rsi, [rax + r14 + 0x1e]
a_133393:
    call qword ptr [r12 + 0x48]
a_133398:
    mov rsi, qword ptr [rsp + 0xd8]
a_1333a0:
    cmp rbp, rax
a_1333a3:
    .byte 0x74
    .byte (a_1333e7 - . - 1) & 0xff
a_1333a5:
    mov rdi, qword ptr [r15 + 0x40]
a_1333a9:
    call qword ptr [r15 + 0x30]
a_1333ad:
    lea rdi, [rsp + 0xd8]
a_1333b5:
    mov edx, 0x20
a_1333ba:
    xor esi, esi
a_1333bc:
    call qword ptr [rip + d_18a650]
a_1333c2:
    mov eax, 0x14
a_1333c7:
    .byte 0xe9
    .long a_13345f - . - 4
a_1333cc:
    xor ecx, ecx
a_1333ce:
    mov rdx, rbp
a_1333d1:
    mov rsi, r8
a_1333d4:
    mov rdi, r15
a_1333d7:
    call a_12b8c7
a_1333dc:
    test eax, eax
a_1333de:
    .byte 0x75
    .byte (a_13336e - . - 1) & 0xff
a_1333e0:
    mov eax, 0x10
a_1333e5:
    .byte 0xeb
    .byte (a_13345f - . - 1) & 0xff
a_1333e7:
    mov rdx, rsi
a_1333ea:
    cmp r13d, 3
a_1333ee:
    .byte 0x76
    .byte (a_133409 - . - 1) & 0xff
a_1333f0:
    movzx ecx, word ptr [rdx + 2]
a_1333f4:
    mov di, word ptr [rdx]
a_1333f7:
    lea eax, [rcx + 4]
a_1333fa:
    cmp r13d, eax
a_1333fd:
    .byte 0x72
    .byte (a_133409 - . - 1) & 0xff
a_1333ff:
    dec di
a_133402:
    .byte 0x75
    .byte (a_13342d - . - 1) & 0xff
a_133404:
    cmp ecx, 0xf
a_133407:
    .byte 0x77
    .byte (a_13343b - . - 1) & 0xff
a_133409:
    mov rdi, qword ptr [r15 + 0x40]
a_13340d:
    call qword ptr [r15 + 0x30]
a_133411:
    lea rdi, [rsp + 0xd8]
a_133419:
    mov edx, 0x20
a_13341e:
    xor esi, esi
a_133420:
    call qword ptr [rip + d_18a650]
a_133426:
    mov eax, 9
a_13342b:
    .byte 0xeb
    .byte (a_13345f - . - 1) & 0xff
a_13342d:
    mov ecx, eax
a_13342f:
    add rdx, rcx
a_133432:
    sub r13d, eax
a_133435:
    .byte 0x75
    .byte (a_1333ea - . - 1) & 0xff
a_133437:
    xor ebp, ebp
a_133439:
    .byte 0xeb
    .byte (a_133440 - . - 1) & 0xff
a_13343b:
    mov ebp, 1
a_133440:
    mov rdi, qword ptr [r15 + 0x40]
a_133444:
    call qword ptr [r15 + 0x30]
a_133448:
    lea rdi, [rsp + 0xd8]
a_133450:
    mov edx, 0x20
a_133455:
    xor esi, esi
a_133457:
    call qword ptr [rip + d_18a650]
a_13345d:
    .byte 0xeb
    .byte (a_13346a - . - 1) & 0xff
a_13345f:
    mov dword ptr [r15 + 0x1c], eax
a_133463:
    .byte 0xe9
    .long a_133c17 - . - 4
a_133468:
    xor ebp, ebp
a_13346a:
    cmp dword ptr [rbx + 0x64], 0
a_13346e:
    .byte 0x75
    .byte (a_1334a9 - . - 1) & 0xff
a_133470:
    mov rax, qword ptr [rsp + 8]
a_133475:
    mov rcx, qword ptr [rsp + 0x28]
a_13347a:
    mov edx, dword ptr [rsp + 0x10]
a_13347e:
    lea rax, [rax + rcx + 0xb2]
a_133486:
    add rax, qword ptr [rbx + 8]
a_13348a:
    add rax, qword ptr [rsp + 0x20]
a_13348f:
    add rax, rdx
a_133492:
    mov edx, 0xfffffffe
a_133497:
    cmp rax, rdx
a_13349a:
    .byte 0x76
    .byte (a_1334a9 - . - 1) & 0xff
a_13349c:
    mov dword ptr [r15 + 0x1c], 0x1d
a_1334a4:
    .byte 0xe9
    .long a_133c17 - . - 4
a_1334a9:
    mov edx, dword ptr [rsp + 0x10]
a_1334ad:
    mov rdi, r15
a_1334b0:
    mov rsi, qword ptr [rsp + 0x28]
a_1334b5:
    call a_12be1d
a_1334ba:
    test eax, eax
a_1334bc:
    .byte 0x0f, 0x84
    .long a_133c17 - . - 4
a_1334c2:
    mov r13d, dword ptr [rsp + 0x10]
a_1334c7:
    lea rdx, [rsp + 0x88]
a_1334cf:
    add r13, qword ptr [rsp + 0x28]
a_1334d4:
    mov ecx, 0x1e
a_1334d9:
    mov rdi, qword ptr [r15 + 0x60]
a_1334dd:
    mov rsi, r13
a_1334e0:
    call qword ptr [r15 + 0x50]
a_1334e4:
    cmp rax, 0x1e
a_1334e8:
    .byte 0x0f, 0x85
    .long a_1336be - . - 4
a_1334ee:
    mov edx, 0x10000
a_1334f3:
    cmp qword ptr [rsp + 8], rdx
a_1334f8:
    cmovbe rdx, qword ptr [rsp + 8]
a_1334fe:
    mov eax, 0x20
a_133503:
    mov rdi, qword ptr [r15 + 0x40]
a_133507:
    mov esi, 1
a_13350c:
    cmp rdx, rax
a_13350f:
    cmovb rdx, rax
a_133513:
    call qword ptr [r15 + 0x28]
a_133517:
    test rax, rax
a_13351a:
    mov r14, rax
a_13351d:
    .byte 0x0f, 0x84
    .long a_133a51 - . - 4
a_133523:
    mov r8, qword ptr [rsp + 0x48]
a_133528:
    lea rax, [r13 + 0x1e]
a_13352c:
    mov qword ptr [rsp + 0x10], rax
a_133531:
    add r8, 0x1e
a_133535:
    cmp qword ptr [rsp + 8], 0
a_13353b:
    .byte 0x74
    .byte (a_1335ad - . - 1) & 0xff
a_13353d:
    mov ecx, 0x10000
a_133542:
    cmp qword ptr [rsp + 8], rcx
a_133547:
    cmovbe rcx, qword ptr [rsp + 8]
a_13354d:
    mov qword ptr [rsp + 0x28], r8
a_133552:
    mov rdi, qword ptr [r12 + 0x60]
a_133557:
    mov rsi, r8
a_13355a:
    mov rdx, r14
a_13355d:
    mov dword ptr [rsp + 0x64], ecx
a_133561:
    call qword ptr [r12 + 0x48]
a_133566:
    mov r8, qword ptr [rsp + 0x28]
a_13356b:
    mov rcx, rax
a_13356e:
    mov eax, dword ptr [rsp + 0x64]
a_133572:
    cmp rcx, rax
a_133575:
    .byte 0x75
    .byte (a_1335e2 - . - 1) & 0xff
a_133577:
    add r8, rcx
a_13357a:
    mov rdi, qword ptr [r15 + 0x60]
a_13357e:
    mov rsi, qword ptr [rsp + 0x10]
a_133583:
    mov qword ptr [rsp + 0x28], r8
a_133588:
    mov rdx, r14
a_13358b:
    call qword ptr [r15 + 0x50]
a_13358f:
    mov edx, dword ptr [rsp + 0x64]
a_133593:
    mov r8, qword ptr [rsp + 0x28]
a_133598:
    cmp rax, rdx
a_13359b:
    .byte 0x0f, 0x85
    .long a_1336b3 - . - 4
a_1335a1:
    add qword ptr [rsp + 0x10], rax
a_1335a6:
    sub qword ptr [rsp + 8], rax
a_1335ab:
    .byte 0xeb
    .byte (a_133535 - . - 1) & 0xff
a_1335ad:
    test byte ptr [rsp + 0x8e], 8
a_1335b5:
    .byte 0x0f, 0x84
    .long a_1336d0 - . - 4
a_1335bb:
    mov rdx, qword ptr [r12 + 0x68]
a_1335c0:
    mov rax, qword ptr [r12 + 0x48]
a_1335c5:
    mov rdi, qword ptr [r12 + 0x60]
a_1335ca:
    or ebp, dword ptr [rdx + 0x64]
a_1335cd:
    .byte 0x74
    .byte (a_133612 - . - 1) & 0xff
a_1335cf:
    mov ecx, 0x18
a_1335d4:
    mov rdx, r14
a_1335d7:
    mov rsi, r8
a_1335da:
    call rax
a_1335dc:
    cmp rax, 0x18
a_1335e0:
    .byte 0x74
    .byte (a_1335fa - . - 1) & 0xff
a_1335e2:
    mov rdi, qword ptr [r15 + 0x40]
a_1335e6:
    mov rsi, r14
a_1335e9:
    call qword ptr [r15 + 0x30]
a_1335ed:
    mov dword ptr [r15 + 0x1c], 0x14
a_1335f5:
    .byte 0xe9
    .long a_133c17 - . - 4
a_1335fa:
    xor ecx, ecx
a_1335fc:
    cmp dword ptr [r14], 0x8074b50
a_133603:
    sete cl
a_133606:
    lea ecx, [rcx*4 + 0x14]
a_13360d:
    .byte 0xe9
    .long a_133696 - . - 4
a_133612:
    mov ecx, 0x10
a_133617:
    mov rdx, r14
a_13361a:
    mov rsi, r8
a_13361d:
    call rax
a_13361f:
    cmp rax, 0x10
a_133623:
    .byte 0x74
    .byte (a_13363d - . - 1) & 0xff
a_133625:
    mov rdi, qword ptr [r15 + 0x40]
a_133629:
    mov rsi, r14
a_13362c:
    call qword ptr [r15 + 0x30]
a_133630:
    mov dword ptr [r15 + 0x1c], 0x14
a_133638:
    .byte 0xe9
    .long a_133c84 - . - 4
a_13363d:
    mov rdx, qword ptr [r15 + 0x68]
a_133641:
    mov eax, dword ptr [r14]
a_133644:
    cmp dword ptr [rdx + 0x64], 0
a_133648:
    .byte 0x74
    .byte (a_133685 - . - 1) & 0xff
a_13364a:
    cmp eax, 0x8074b50
a_13364f:
    mov ecx, 0x18
a_133654:
    sete al
a_133657:
    movzx eax, al
a_13365a:
    lea rax, [r14 + rax*4]
a_13365e:
    mov rdx, qword ptr [rax]
a_133661:
    mov eax, dword ptr [rax + 8]
a_133664:
    mov dword ptr [r14], 0x8074b50
a_13366b:
    mov dword ptr [r14 + 0xc], 0
a_133673:
    mov dword ptr [r14 + 0x14], 0
a_13367b:
    mov qword ptr [r14 + 4], rdx
a_13367f:
    mov dword ptr [r14 + 0x10], eax
a_133683:
    .byte 0xeb
    .byte (a_133696 - . - 1) & 0xff
a_133685:
    xor ecx, ecx
a_133687:
    cmp eax, 0x8074b50
a_13368c:
    sete cl
a_13368f:
    lea ecx, [rcx*4 + 0xc]
a_133696:
    mov dword ptr [rsp + 0x64], ecx
a_13369a:
    mov rdi, qword ptr [r15 + 0x60]
a_13369e:
    mov rsi, qword ptr [rsp + 0x10]
a_1336a3:
    mov rdx, r14
a_1336a6:
    call qword ptr [r15 + 0x50]
a_1336aa:
    mov edx, dword ptr [rsp + 0x64]
a_1336ae:
    cmp rax, rdx
a_1336b1:
    .byte 0x74
    .byte (a_1336cb - . - 1) & 0xff
a_1336b3:
    mov rdi, qword ptr [r15 + 0x40]
a_1336b7:
    mov rsi, r14
a_1336ba:
    call qword ptr [r15 + 0x30]
a_1336be:
    mov dword ptr [r15 + 0x1c], 0x13
a_1336c6:
    .byte 0xe9
    .long a_133c17 - . - 4
a_1336cb:
    add qword ptr [rsp + 0x10], rax
a_1336d0:
    mov rdi, qword ptr [r15 + 0x40]
a_1336d4:
    mov rsi, r14
a_1336d7:
    lea r12, [rsp + 0xaa]
a_1336df:
    call qword ptr [r15 + 0x30]
a_1336e3:
    mov rsi, qword ptr [rsp]
a_1336e7:
    mov edx, 0x2e
a_1336ec:
    mov rbp, qword ptr [rbx + 8]
a_1336f0:
    mov rdi, r12
a_1336f3:
    call qword ptr [rip + d_18a658]
a_1336f9:
    cmp dword ptr [rbx + 0x64], 0
a_1336fd:
    .byte 0x0f, 0x84
    .long a_133b1c - . - 4
a_133703:
    lea r14, [rsp + 0x68]
a_133708:
    mov edx, 0x20
a_13370d:
    xor esi, esi
a_13370f:
    movzx r12d, word ptr [rsp + 0x30]
a_133715:
    mov rdi, r14
a_133718:
    call qword ptr [rip + d_18a650]
a_13371e:
    mov eax, dword ptr [rsp + 0x18]
a_133722:
    mov dword ptr [rsp + 0x80], 1
a_13372d:
    mov qword ptr [rsp + 0xbe], 0xffffffffffffffff
a_133739:
    mov dword ptr [rsp + 0xd4], 0xffffffff
a_133744:
    lea edx, [rax + 0x40]
a_133747:
    cmp rdx, qword ptr [rsp + 0x78]
a_13374c:
    .byte 0x76
    .byte (a_133763 - . - 1) & 0xff
a_13374e:
    xor ecx, ecx
a_133750:
    mov rsi, r14
a_133753:
    mov rdi, r15
a_133756:
    call a_12b8c7
a_13375b:
    test eax, eax
a_13375d:
    .byte 0x0f, 0x84
    .long a_133809 - . - 4
a_133763:
    mov rax, qword ptr [rsp + 0x140]
a_13376b:
    mov qword ptr [rsp + 0x70], 0
a_133774:
    cmp qword ptr [rsp + 0x78], 0x1b
a_13377a:
    mov qword ptr [rsp + 0xec], r13
a_133782:
    mov dword ptr [rsp + 0xd8], 0x180001
a_13378d:
    mov qword ptr [rsp + 0xdc], rax
a_133795:
    mov rax, qword ptr [rsp + 0x138]
a_13379d:
    mov qword ptr [rsp + 0xe4], rax
a_1337a5:
    .byte 0x76
    .byte (a_1337ee - . - 1) & 0xff
a_1337a7:
    mov edx, dword ptr [rsp + 0x80]
a_1337ae:
    mov qword ptr [rsp + 0x70], 0x1c
a_1337b7:
    mov rdi, qword ptr [rsp + 0x68]
a_1337bc:
    lea rsi, [rsp + 0xd8]
a_1337c4:
    imul rdx, rdx, 0x1c
a_1337c8:
    call qword ptr [rip + d_18a658]
a_1337ce:
    cmp dword ptr [rsp + 0x18], 0
a_1337d3:
    .byte 0x0f, 0x84
    .long a_1338e2 - . - 4
a_1337d9:
    mov rax, qword ptr [rsp]
a_1337dd:
    lea r14, [rax + r12 + 0x2e]
a_1337e2:
    lea rax, [rsp + 0x68]
a_1337e7:
    mov qword ptr [rsp + 0x20], rax
a_1337ec:
    .byte 0xeb
    .byte (a_133846 - . - 1) & 0xff
a_1337ee:
    lea rsi, [rsp + 0x68]
a_1337f3:
    mov ecx, 1
a_1337f8:
    mov edx, 0x1c
a_1337fd:
    mov rdi, r15
a_133800:
    call a_12b8c7
a_133805:
    test eax, eax
a_133807:
    .byte 0x75
    .byte (a_1337a7 - . - 1) & 0xff
a_133809:
    mov dword ptr [r15 + 0x1c], 0x10
a_133811:
    .byte 0xe9
    .long a_1338be - . - 4
a_133816:
    movzx r13d, word ptr [r14 + 2]
a_13381b:
    mov ax, word ptr [r14]
a_13381f:
    lea ecx, [r13 + 4]
a_133823:
    cmp dword ptr [rsp + 0x18], ecx
a_133827:
    mov dword ptr [rsp + 8], ecx
a_13382b:
    .byte 0x72
    .byte (a_13384d - . - 1) & 0xff
a_13382d:
    dec ax
a_133830:
    mov r13d, ecx
a_133833:
    .byte 0x75
    .byte (a_133857 - . - 1) & 0xff
a_133835:
    mov ecx, dword ptr [rsp + 8]
a_133839:
    add r14, r13
a_13383c:
    sub dword ptr [rsp + 0x18], ecx
a_133840:
    .byte 0x0f, 0x84
    .long a_1338e2 - . - 4
a_133846:
    cmp dword ptr [rsp + 0x18], 3
a_13384b:
    .byte 0x77
    .byte (a_133816 - . - 1) & 0xff
a_13384d:
    mov dword ptr [r15 + 0x1c], 9
a_133855:
    .byte 0xeb
    .byte (a_1338be - . - 1) & 0xff
a_133857:
    mov r10, qword ptr [rsp + 0x70]
a_13385c:
    lea rdx, [r13 + r10]
a_133861:
    cmp rdx, qword ptr [rsp + 0x78]
a_133866:
    .byte 0x77
    .byte (a_13388f - . - 1) & 0xff
a_133868:
    mov edi, dword ptr [rsp + 0x80]
a_13386f:
    mov qword ptr [rsp + 0x70], rdx
a_133874:
    mov rdx, r13
a_133877:
    mov rsi, r14
a_13387a:
    imul rdx, rdi
a_13387e:
    imul rdi, r10
a_133882:
    add rdi, qword ptr [rsp + 0x68]
a_133887:
    call qword ptr [rip + d_18a658]
a_13388d:
    .byte 0xeb
    .byte (a_133835 - . - 1) & 0xff
a_13388f:
    mov rsi, qword ptr [rsp + 0x20]
a_133894:
    mov ecx, 1
a_133899:
    mov rdi, r15
a_13389c:
    mov qword ptr [rsp + 0x30], r10
a_1338a1:
    mov qword ptr [rsp + 0x28], rdx
a_1338a6:
    call a_12b8c7
a_1338ab:
    mov rdx, qword ptr [rsp + 0x28]
a_1338b0:
    test eax, eax
a_1338b2:
    mov r10, qword ptr [rsp + 0x30]
a_1338b7:
    .byte 0x75
    .byte (a_133868 - . - 1) & 0xff
a_1338b9:
    .byte 0xe9
    .long a_133809 - . - 4
a_1338be:
    mov rdi, qword ptr [r15 + 0x40]
a_1338c2:
    mov rsi, qword ptr [rsp + 0x68]
a_1338c7:
    call qword ptr [r15 + 0x30]
a_1338cb:
    lea rdi, [rsp + 0x68]
a_1338d0:
    mov edx, 0x20
a_1338d5:
    xor esi, esi
a_1338d7:
    call qword ptr [rip + d_18a650]
a_1338dd:
    .byte 0xe9
    .long a_133c17 - . - 4
a_1338e2:
    mov eax, dword ptr [rsp + 0x70]
a_1338e6:
    lea r13, [rsp + 0x68]
a_1338eb:
    mov word ptr [rsp + 0xc8], ax
a_1338f3:
    mov r8, qword ptr [rbx + 8]
a_1338f7:
    lea r14, [r8 + 0x2e]
a_1338fb:
    cmp r14, qword ptr [rbx + 0x10]
a_1338ff:
    .byte 0x77
    .byte (a_133931 - . - 1) & 0xff
a_133901:
    mov edi, dword ptr [rbx + 0x18]
a_133904:
    mov qword ptr [rbx + 8], r14
a_133908:
    lea rsi, [rsp + 0xaa]
a_133910:
    imul rdx, rdi, 0x2e
a_133914:
    imul rdi, r8
a_133918:
    add rdi, qword ptr [rbx]
a_13391b:
    call qword ptr [rip + d_18a658]
a_133921:
    mov r8, qword ptr [rbx + 8]
a_133925:
    lea r14, [r12 + r8]
a_133929:
    cmp r14, qword ptr [rbx + 0x10]
a_13392d:
    .byte 0x76
    .byte (a_133995 - . - 1) & 0xff
a_13392f:
    .byte 0xeb
    .byte (a_133974 - . - 1) & 0xff
a_133931:
    mov ecx, 1
a_133936:
    mov rdx, r14
a_133939:
    mov rsi, rbx
a_13393c:
    mov rdi, r15
a_13393f:
    mov qword ptr [rsp + 8], r8
a_133944:
    call a_12b8c7
a_133949:
    mov r8, qword ptr [rsp + 8]
a_13394e:
    test eax, eax
a_133950:
    .byte 0x75
    .byte (a_133901 - . - 1) & 0xff
a_133952:
    mov rdi, qword ptr [r15 + 0x40]
a_133956:
    mov rsi, qword ptr [rsp + 0x68]
a_13395b:
    call qword ptr [r15 + 0x30]
a_13395f:
    mov edx, 0x20
a_133964:
    xor esi, esi
a_133966:
    mov rdi, r13
a_133969:
    call qword ptr [rip + d_18a650]
a_13396f:
    .byte 0xe9
    .long a_133a51 - . - 4
a_133974:
    mov ecx, 1
a_133979:
    mov rdx, r14
a_13397c:
    mov rsi, rbx
a_13397f:
    mov rdi, r15
a_133982:
    mov qword ptr [rsp + 8], r8
a_133987:
    call a_12b8c7
a_13398c:
    mov r8, qword ptr [rsp + 8]
a_133991:
    test eax, eax
a_133993:
    .byte 0x74
    .byte (a_133a10 - . - 1) & 0xff
a_133995:
    cmp dword ptr [rsp + 0x3c], 0
a_13399a:
    mov qword ptr [rbx + 8], r14
a_13399e:
    .byte 0x74
    .byte (a_1339c2 - . - 1) & 0xff
a_1339a0:
    mov eax, dword ptr [rbx + 0x18]
a_1339a3:
    mov rdi, r8
a_1339a6:
    mov rcx, qword ptr [rsp]
a_1339aa:
    mov rdx, r12
a_1339ad:
    imul rdi, rax
a_1339b1:
    lea rsi, [rcx + 0x2e]
a_1339b5:
    add rdi, qword ptr [rbx]
a_1339b8:
    imul rdx, rax
a_1339bc:
    call qword ptr [rip + d_18a658]
a_1339c2:
    mov r8, qword ptr [rsp + 0x70]
a_1339c7:
    mov r14, qword ptr [rbx + 8]
a_1339cb:
    mov r9, qword ptr [rsp + 0x68]
a_1339d0:
    lea rdx, [r8 + r14]
a_1339d4:
    cmp rdx, qword ptr [rbx + 0x10]
a_1339d8:
    .byte 0x0f, 0x86
    .long a_133a5e - . - 4
a_1339de:
    mov ecx, 1
a_1339e3:
    mov rsi, rbx
a_1339e6:
    mov rdi, r15
a_1339e9:
    mov qword ptr [rsp + 0x20], r9
a_1339ee:
    mov qword ptr [rsp + 0x18], r8
a_1339f3:
    mov qword ptr [rsp + 8], rdx
a_1339f8:
    call a_12b8c7
a_1339fd:
    mov rdx, qword ptr [rsp + 8]
a_133a02:
    test eax, eax
a_133a04:
    mov r8, qword ptr [rsp + 0x18]
a_133a09:
    mov r9, qword ptr [rsp + 0x20]
a_133a0e:
    .byte 0x75
    .byte (a_133a5e - . - 1) & 0xff
a_133a10:
    mov rdi, qword ptr [r15 + 0x40]
a_133a14:
    mov rsi, qword ptr [rsp + 0x68]
a_133a19:
    call qword ptr [r15 + 0x30]
a_133a1d:
    lea rdi, [rsp + 0x68]
a_133a22:
    mov edx, 0x20
a_133a27:
    xor esi, esi
a_133a29:
    call qword ptr [rip + d_18a650]
a_133a2f:
    cmp rbp, qword ptr [rbx + 0x10]
a_133a33:
    .byte 0x0f, 0x86
    .long a_133c7b - . - 4
a_133a39:
    xor ecx, ecx
a_133a3b:
    mov rdx, rbp
a_133a3e:
    mov rsi, rbx
a_133a41:
    mov rdi, r15
a_133a44:
    call a_12b8c7
a_133a49:
    test eax, eax
a_133a4b:
    .byte 0x0f, 0x85
    .long a_133c7b - . - 4
a_133a51:
    mov dword ptr [r15 + 0x1c], 0x10
a_133a59:
    .byte 0xe9
    .long a_133c17 - . - 4
a_133a5e:
    test r8, r8
a_133a61:
    mov qword ptr [rbx + 8], rdx
a_133a65:
    .byte 0x74
    .byte (a_133a84 - . - 1) & 0xff
a_133a67:
    mov eax, dword ptr [rbx + 0x18]
a_133a6a:
    mov rdi, r14
a_133a6d:
    mov rdx, r8
a_133a70:
    mov rsi, r9
a_133a73:
    imul rdi, rax
a_133a77:
    add rdi, qword ptr [rbx]
a_133a7a:
    imul rdx, rax
a_133a7e:
    call qword ptr [rip + d_18a658]
a_133a84:
    movzx r8d, word ptr [rsp + 0x3a]
a_133a8a:
    mov r14, qword ptr [rbx + 8]
a_133a8e:
    lea rdx, [r8 + r14]
a_133a92:
    cmp rdx, qword ptr [rbx + 0x10]
a_133a96:
    .byte 0x77
    .byte (a_133acd - . - 1) & 0xff
a_133a98:
    cmp dword ptr [rsp + 0x40], 0
a_133a9d:
    mov qword ptr [rbx + 8], rdx
a_133aa1:
    .byte 0x74
    .byte (a_133afa - . - 1) & 0xff
a_133aa3:
    mov ecx, dword ptr [rbx + 0x18]
a_133aa6:
    mov rdi, r14
a_133aa9:
    movzx eax, word ptr [rsp + 0x5a]
a_133aae:
    mov rdx, r8
a_133ab1:
    imul rdi, rcx
a_133ab5:
    lea rsi, [r12 + rax + 0x2e]
a_133aba:
    add rsi, qword ptr [rsp]
a_133abe:
    add rdi, qword ptr [rbx]
a_133ac1:
    imul rdx, rcx
a_133ac5:
    call qword ptr [rip + d_18a658]
a_133acb:
    .byte 0xeb
    .byte (a_133afa - . - 1) & 0xff
a_133acd:
    mov ecx, 1
a_133ad2:
    mov rsi, rbx
a_133ad5:
    mov rdi, r15
a_133ad8:
    mov qword ptr [rsp + 0x18], r8
a_133add:
    mov qword ptr [rsp + 8], rdx
a_133ae2:
    call a_12b8c7
a_133ae7:
    mov rdx, qword ptr [rsp + 8]
a_133aec:
    test eax, eax
a_133aee:
    mov r8, qword ptr [rsp + 0x18]
a_133af3:
    .byte 0x75
    .byte (a_133a98 - . - 1) & 0xff
a_133af5:
    .byte 0xe9
    .long a_133a10 - . - 4
a_133afa:
    mov rdi, qword ptr [r15 + 0x40]
a_133afe:
    mov rsi, qword ptr [rsp + 0x68]
a_133b03:
    call qword ptr [r15 + 0x30]
a_133b07:
    mov edx, 0x20
a_133b0c:
    xor esi, esi
a_133b0e:
    mov rdi, r13
a_133b11:
    call qword ptr [rip + d_18a650]
a_133b17:
    .byte 0xe9
    .long a_133be4 - . - 4
a_133b1c:
    mov eax, 0xffffffff
a_133b21:
    cmp qword ptr [rsp + 0x10], rax
a_133b26:
    .byte 0x0f, 0x87
    .long a_13349c - . - 4
a_133b2c:
    dec rax
a_133b2f:
    cmp r13, rax
a_133b32:
    .byte 0x0f, 0x87
    .long a_13349c - . - 4
a_133b38:
    mov dword ptr [rsp + 0xd4], r13d
a_133b40:
    mov r14, qword ptr [rbx + 8]
a_133b44:
    lea r13, [r14 + 0x2e]
a_133b48:
    cmp r13, qword ptr [rbx + 0x10]
a_133b4c:
    .byte 0x77
    .byte (a_133b7e - . - 1) & 0xff
a_133b4e:
    mov edi, dword ptr [rbx + 0x18]
a_133b51:
    mov qword ptr [rbx + 8], r13
a_133b55:
    mov rsi, r12
a_133b58:
    imul rdx, rdi, 0x2e
a_133b5c:
    imul rdi, r14
a_133b60:
    add rdi, qword ptr [rbx]
a_133b63:
    call qword ptr [rip + d_18a658]
a_133b69:
    mov r12, qword ptr [rbx + 8]
a_133b6d:
    mov rax, qword ptr [rsp + 0x20]
a_133b72:
    lea r13, [rax + r12]
a_133b76:
    cmp r13, qword ptr [rbx + 0x10]
a_133b7a:
    .byte 0x76
    .byte (a_133bb5 - . - 1) & 0xff
a_133b7c:
    .byte 0xeb
    .byte (a_133b9a - . - 1) & 0xff
a_133b7e:
    mov ecx, 1
a_133b83:
    mov rdx, r13
a_133b86:
    mov rsi, rbx
a_133b89:
    mov rdi, r15
a_133b8c:
    call a_12b8c7
a_133b91:
    test eax, eax
a_133b93:
    .byte 0x75
    .byte (a_133b4e - . - 1) & 0xff
a_133b95:
    .byte 0xe9
    .long a_133a51 - . - 4
a_133b9a:
    mov ecx, 1
a_133b9f:
    mov rdx, r13
a_133ba2:
    mov rsi, rbx
a_133ba5:
    mov rdi, r15
a_133ba8:
    call a_12b8c7
a_133bad:
    test eax, eax
a_133baf:
    .byte 0x0f, 0x84
    .long a_133a2f - . - 4
a_133bb5:
    cmp dword ptr [rsp + 0x44], 0
a_133bba:
    mov qword ptr [rbx + 8], r13
a_133bbe:
    .byte 0x74
    .byte (a_133be4 - . - 1) & 0xff
a_133bc0:
    mov eax, dword ptr [rbx + 0x18]
a_133bc3:
    mov rdi, r12
a_133bc6:
    mov rdx, qword ptr [rsp + 0x20]
a_133bcb:
    mov rsi, qword ptr [rsp]
a_133bcf:
    imul rdi, rax
a_133bd3:
    add rsi, 0x2e
a_133bd7:
    add rdi, qword ptr [rbx]
a_133bda:
    imul rdx, rax
a_133bde:
    call qword ptr [rip + d_18a658]
a_133be4:
    mov eax, 0xfffffffe
a_133be9:
    cmp qword ptr [rbx + 8], rax
a_133bed:
    .byte 0x76
    .byte (a_133c1b - . - 1) & 0xff
a_133bef:
    cmp rbp, qword ptr [rbx + 0x10]
a_133bf3:
    .byte 0x77
    .byte (a_133bfb - . - 1) & 0xff
a_133bf5:
    mov qword ptr [rbx + 8], rbp
a_133bf9:
    .byte 0xeb
    .byte (a_133c0f - . - 1) & 0xff
a_133bfb:
    xor ecx, ecx
a_133bfd:
    mov rdx, rbp
a_133c00:
    mov rsi, rbx
a_133c03:
    mov rdi, r15
a_133c06:
    call a_12b8c7
a_133c0b:
    test eax, eax
a_133c0d:
    .byte 0x75
    .byte (a_133bf5 - . - 1) & 0xff
a_133c0f:
    mov dword ptr [r15 + 0x1c], 0xf
a_133c17:
    xor ebp, ebp
a_133c19:
    .byte 0xeb
    .byte (a_133c84 - . - 1) & 0xff
a_133c1b:
    mov r12, qword ptr [rbx + 0x28]
a_133c1f:
    mov dword ptr [rsp + 0x64], ebp
a_133c23:
    lea r13, [r12 + 1]
a_133c28:
    cmp r13, qword ptr [rbx + 0x30]
a_133c2c:
    .byte 0x77
    .byte (a_133c5e - . - 1) & 0xff
a_133c2e:
    mov edx, dword ptr [rbx + 0x38]
a_133c31:
    mov rdi, r12
a_133c34:
    mov qword ptr [rbx + 0x28], r13
a_133c38:
    lea rsi, [rsp + 0x64]
a_133c3d:
    mov ebp, 1
a_133c42:
    imul rdi, rdx
a_133c46:
    add rdi, qword ptr [rbx + 0x20]
a_133c4a:
    call qword ptr [rip + d_18a658]
a_133c50:
    mov rax, qword ptr [rsp + 0x10]
a_133c55:
    inc dword ptr [r15 + 0x10]
a_133c59:
    mov qword ptr [r15], rax
a_133c5c:
    .byte 0xeb
    .byte (a_133c84 - . - 1) & 0xff
a_133c5e:
    lea rsi, [rbx + 0x20]
a_133c62:
    mov ecx, 1
a_133c67:
    mov rdx, r13
a_133c6a:
    mov rdi, r15
a_133c6d:
    call a_12b8c7
a_133c72:
    test eax, eax
a_133c74:
    .byte 0x75
    .byte (a_133c2e - . - 1) & 0xff
a_133c76:
    .byte 0xe9
    .long a_133a2f - . - 4
a_133c7b:
    mov qword ptr [rbx + 8], rbp
a_133c7f:
    .byte 0xe9
    .long a_133a51 - . - 4
a_133c84:
    add rsp, 0x578
a_133c8b:
    mov eax, ebp
a_133c8d:
    pop rbx
a_133c8e:
    pop rbp
a_133c8f:
    pop r12
a_133c91:
    pop r13
a_133c93:
    pop r14
a_133c95:
    pop r15
a_133c97:
    ret
