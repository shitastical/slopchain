/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_10114b, "ax"
    .globl f_ods_dwc_dfnk
f_ods_dwc_dfnk:
    .globl a_10114b
a_10114b:
    endbr64
a_10114f:
    push r15
a_101151:
    push r14
a_101153:
    push r13
a_101155:
    push r12
a_101157:
    push rbp
a_101158:
    mov rbp, rdi
a_10115b:
    push rbx
a_10115c:
    mov rbx, rsi
a_10115f:
    mov rdi, rbx
a_101162:
    xor esi, esi
a_101164:
    sub rsp, 0x18
a_101168:
    mov edx, 0x25
a_10116d:
    call qword ptr [rip + 0x9b7f5]
a_101173:
    lea r8, [rbp + 0x10]
a_101177:
    mov rdi, rbp
a_10117a:
    xor esi, esi
a_10117c:
    mov r9d, 1
a_101182:
    movabs r10, 0xc0000000010101
a_10118c:
    mov rax, rdi
a_10118f:
    mov dl, byte ptr [rdi]
a_101191:
    inc rdi
a_101194:
    cmp dl, 0xf0
a_101197:
    .byte 0x74
    .byte (a_1011e2 - . - 1) & 0xff
a_101199:
    .byte 0x77
    .byte (a_1011c6 - . - 1) & 0xff
a_10119b:
    cmp dl, 0x26
a_10119e:
    .byte 0x74
    .byte (a_1011eb - . - 1) & 0xff
a_1011a0:
    lea ecx, [rdx - 0x2e]
a_1011a3:
    cmp cl, 0x39
a_1011a6:
    .byte 0x77
    .byte (a_1011ff - . - 1) & 0xff
a_1011a8:
    mov r11, r9
a_1011ab:
    shl r11, cl
a_1011ae:
    test r11, r10
a_1011b1:
    .byte 0x75
    .byte (a_1011eb - . - 1) & 0xff
a_1011b3:
    cmp cl, 0x39
a_1011b6:
    .byte 0x74
    .byte (a_1011f3 - . - 1) & 0xff
a_1011b8:
    cmp cl, 0x38
a_1011bb:
    .byte 0x75
    .byte (a_1011ff - . - 1) & 0xff
a_1011bd:
    mov byte ptr [rbx + 4], 0x66
a_1011c1:
    or esi, 8
a_1011c4:
    .byte 0xeb
    .byte (a_1011fa - . - 1) & 0xff
a_1011c6:
    cmp dl, 0xf2
a_1011c9:
    .byte 0x74
    .byte (a_1011d9 - . - 1) & 0xff
a_1011cb:
    cmp dl, 0xf3
a_1011ce:
    .byte 0x75
    .byte (a_1011ff - . - 1) & 0xff
a_1011d0:
    mov byte ptr [rbx + 1], 0xf3
a_1011d4:
    or esi, 4
a_1011d7:
    .byte 0xeb
    .byte (a_1011fa - . - 1) & 0xff
a_1011d9:
    mov byte ptr [rbx + 1], 0xf2
a_1011dd:
    or esi, 2
a_1011e0:
    .byte 0xeb
    .byte (a_1011fa - . - 1) & 0xff
a_1011e2:
    mov byte ptr [rbx + 2], 0xf0
a_1011e6:
    or esi, 0x20
a_1011e9:
    .byte 0xeb
    .byte (a_1011fa - . - 1) & 0xff
a_1011eb:
    mov byte ptr [rbx + 3], dl
a_1011ee:
    or esi, 0x40
a_1011f1:
    .byte 0xeb
    .byte (a_1011fa - . - 1) & 0xff
a_1011f3:
    mov byte ptr [rbx + 5], 0x67
a_1011f7:
    or esi, 0x10
a_1011fa:
    cmp rdi, r8
a_1011fd:
    .byte 0x75
    .byte (a_10118c - . - 1) & 0xff
a_1011ff:
    movzx r8d, sil
a_101203:
    mov cl, 1
a_101205:
    shl r8d, 0x17
a_101209:
    test sil, sil
a_10120c:
    cmove esi, ecx
a_10120f:
    mov ecx, edx
a_101211:
    and ecx, 0xfffffff0
a_101214:
    cmp cl, 0x40
a_101217:
    .byte 0x74
    .byte (a_101225 - . - 1) & 0xff
a_101219:
    mov dword ptr [rbx + 0x21], r8d
a_10121d:
    mov rax, rdi
a_101220:
    xor r10d, r10d
a_101223:
    .byte 0xeb
    .byte (a_101283 - . - 1) & 0xff
a_101225:
    movzx ecx, dl
a_101228:
    or r8d, 0x40000000
a_10122f:
    mov r10d, ecx
a_101232:
    mov dword ptr [rbx + 0x21], r8d
a_101236:
    sar r10d, 3
a_10123a:
    and r10d, 1
a_10123e:
    test r10b, r10b
a_101241:
    mov byte ptr [rbx + 7], r10b
a_101245:
    .byte 0x74
    .byte (a_101256 - . - 1) & 0xff
a_101247:
    mov r8b, byte ptr [rdi]
a_10124a:
    and r8d, 0xfffffff8
a_10124e:
    cmp r8b, 0xb8
a_101252:
    sete r10b
a_101256:
    mov r8d, ecx
a_101259:
    sar ecx, 1
a_10125b:
    sar r8d, 2
a_10125f:
    and ecx, 1
a_101262:
    and edx, 1
a_101265:
    and r8d, 1
a_101269:
    mov byte ptr [rbx + 9], cl
a_10126c:
    add rax, 2
a_101270:
    mov byte ptr [rbx + 8], r8b
a_101274:
    mov byte ptr [rbx + 0xa], dl
a_101277:
    mov dl, byte ptr [rdi]
a_101279:
    mov ecx, edx
a_10127b:
    and ecx, 0xfffffff0
a_10127e:
    cmp cl, 0x40
a_101281:
    .byte 0x74
    .byte (a_1012dd - . - 1) & 0xff
a_101283:
    cmp dl, 0xf
a_101286:
    mov byte ptr [rbx + 0xb], dl
a_101289:
    .byte 0x75
    .byte (a_10129c - . - 1) & 0xff
a_10128b:
    mov dl, byte ptr [rax]
a_10128d:
    lea r8, [rip + d_19c36a]
a_101294:
    inc rax
a_101297:
    mov byte ptr [rbx + 0xc], dl
a_10129a:
    .byte 0xeb
    .byte (a_1012bc - . - 1) & 0xff
a_10129c:
    lea ecx, [rdx + 0x60]
a_10129f:
    lea r8, [rip + d_19c320]
a_1012a6:
    cmp cl, 3
a_1012a9:
    .byte 0x77
    .byte (a_1012bc - . - 1) & 0xff
a_1012ab:
    inc r10d
a_1012ae:
    test sil, 0x10
a_1012b2:
    .byte 0x74
    .byte (a_1012b9 - . - 1) & 0xff
a_1012b4:
    or esi, 8
a_1012b7:
    .byte 0xeb
    .byte (a_1012bc - . - 1) & 0xff
a_1012b9:
    and esi, 0xfffffff7
a_1012bc:
    mov ecx, edx
a_1012be:
    mov edi, edx
a_1012c0:
    shr cl, 2
a_1012c3:
    and edi, 3
a_1012c6:
    movzx ecx, cl
a_1012c9:
    movzx ecx, byte ptr [r8 + rcx]
a_1012ce:
    add ecx, edi
a_1012d0:
    movsxd rcx, ecx
a_1012d3:
    mov dil, byte ptr [r8 + rcx]
a_1012d7:
    cmp dil, 0xff
a_1012db:
    .byte 0x75
    .byte (a_1012f8 - . - 1) & 0xff
a_1012dd:
    mov ecx, edx
a_1012df:
    or dword ptr [rbx + 0x21], 0x3000
a_1012e6:
    and ecx, 0xfd
a_1012ec:
    cmp ecx, 0x24
a_1012ef:
    sete dil
a_1012f3:
    xor r11d, r11d
a_1012f6:
    .byte 0xeb
    .byte (a_101310 - . - 1) & 0xff
a_1012f8:
    xor r11d, r11d
a_1012fb:
    test dil, dil
a_1012fe:
    .byte 0x79
    .byte (a_101310 - . - 1) & 0xff
a_101300:
    and edi, 0x7f
a_101303:
    mov cx, word ptr [r8 + rdi]
a_101308:
    mov edi, ecx
a_10130a:
    movzx ecx, ch
a_10130d:
    mov r11d, ecx
a_101310:
    mov r12b, byte ptr [rbx + 0xc]
a_101314:
    test r12b, r12b
a_101317:
    .byte 0x74
    .byte (a_10134a - . - 1) & 0xff
a_101319:
    mov ecx, edx
a_10131b:
    lea r8, [rip + d_19c45c]
a_101322:
    shr cl, 2
a_101325:
    mov r9d, edx
a_101328:
    movzx ecx, cl
a_10132b:
    and r9d, 3
a_10132f:
    movzx ecx, byte ptr [r8 + rcx]
a_101334:
    mov r15d, esi
a_101337:
    add ecx, r9d
a_10133a:
    movsxd rcx, ecx
a_10133d:
    and r15b, byte ptr [r8 + rcx]
a_101341:
    .byte 0x74
    .byte (a_10134a - . - 1) & 0xff
a_101343:
    or dword ptr [rbx + 0x21], 0x3000
a_10134a:
    mov r14d, esi
a_10134d:
    and r14d, 0x20
a_101351:
    test dil, 1
a_101355:
    .byte 0x0f, 0x84
    .long a_10141c - . - 4
a_10135b:
    mov r15d, dword ptr [rbx + 0x21]
a_10135f:
    mov ecx, r15d
a_101362:
    or ecx, 1
a_101365:
    mov dword ptr [rbx + 0x21], ecx
a_101368:
    movzx ecx, byte ptr [rax]
a_10136b:
    mov r8d, ecx
a_10136e:
    mov r13d, ecx
a_101371:
    mov byte ptr [rbx + 0xd], cl
a_101374:
    sar ecx, 3
a_101377:
    mov dword ptr [rsp + 0xc], ecx
a_10137b:
    shr r8b, 6
a_10137f:
    mov r9b, byte ptr [rsp + 0xc]
a_101384:
    and r13d, 7
a_101388:
    mov byte ptr [rbx + 0xe], r8b
a_10138c:
    mov byte ptr [rbx + 0x10], r13b
a_101390:
    and r9d, 7
a_101394:
    test r11b, r11b
a_101397:
    mov byte ptr [rbx + 0xf], r9b
a_10139b:
    .byte 0x74
    .byte (a_1013b4 - . - 1) & 0xff
a_10139d:
    mov ecx, r9d
a_1013a0:
    shl r11d, cl
a_1013a3:
    and r11b, 0x80
a_1013a7:
    .byte 0x74
    .byte (a_1013b4 - . - 1) & 0xff
a_1013a9:
    or r15d, 0x3001
a_1013b0:
    mov dword ptr [rbx + 0x21], r15d
a_1013b4:
    test r12b, r12b
a_1013b7:
    .byte 0x0f, 0x85
    .long a_1014fa - . - 4
a_1013bd:
    lea ecx, [rdx + 0x27]
a_1013c0:
    cmp cl, 6
a_1013c3:
    .byte 0x0f, 0x87
    .long a_101549 - . - 4
a_1013c9:
    cmp r8b, 3
a_1013cd:
    movzx ecx, cl
a_1013d0:
    .byte 0x75
    .byte (a_1013f2 - . - 1) & 0xff
a_1013d2:
    lea r15, [rip + d_19c320]
a_1013d9:
    movzx r11d, r9b
a_1013dd:
    lea rcx, [r15 + rcx*8 + 0x104]
a_1013e5:
    movzx r11d, byte ptr [rcx + r11]
a_1013ea:
    mov ecx, r13d
a_1013ed:
    mov r15d, r11d
a_1013f0:
    .byte 0xeb
    .byte (a_101404 - . - 1) & 0xff
a_1013f2:
    lea r11, [rip + d_19c41d]
a_1013f9:
    movzx r11d, byte ptr [rcx + r11]
a_1013fe:
    mov ecx, r9d
a_101401:
    mov r15d, r11d
a_101404:
    shl r15d, cl
a_101407:
    test r15b, r15b
a_10140a:
    .byte 0x0f, 0x89
    .long a_101549 - . - 4
a_101410:
    or dword ptr [rbx + 0x21], 0x3000
a_101417:
    .byte 0xe9
    .long a_101549 - . - 4
a_10141c:
    test r14b, r14b
a_10141f:
    .byte 0x74
    .byte (a_101428 - . - 1) & 0xff
a_101421:
    or dword ptr [rbx + 0x21], 0x9000
a_101428:
    mov ecx, edi
a_10142a:
    and ecx, 0x40
a_10142d:
    test dil, 0x10
a_101431:
    .byte 0x74
    .byte (a_101489 - . - 1) & 0xff
a_101433:
    test cl, cl
a_101435:
    mov edx, dword ptr [rbx + 0x21]
a_101438:
    .byte 0x74
    .byte (a_10145a - . - 1) & 0xff
a_10143a:
    and sil, 8
a_10143e:
    .byte 0x74
    .byte (a_1014b5 - . - 1) & 0xff
a_101440:
    or edx, 0x208
a_101446:
    add rax, 2
a_10144a:
    mov dword ptr [rbx + 0x21], edx
a_10144d:
    mov dx, word ptr [rax - 2]
a_101451:
    mov word ptr [rbx + 0x15], dx
a_101455:
    .byte 0xe9
    .long a_1014de - . - 4
a_10145a:
    test r10b, r10b
a_10145d:
    .byte 0x74
    .byte (a_101473 - . - 1) & 0xff
a_10145f:
    or edx, 0x20
a_101462:
    add rax, 8
a_101466:
    mov dword ptr [rbx + 0x21], edx
a_101469:
    mov rdx, qword ptr [rax - 8]
a_10146d:
    mov qword ptr [rbx + 0x15], rdx
a_101471:
    .byte 0xeb
    .byte (a_101489 - . - 1) & 0xff
a_101473:
    and sil, 8
a_101477:
    .byte 0x75
    .byte (a_10148f - . - 1) & 0xff
a_101479:
    or edx, 0x10
a_10147c:
    add rax, 4
a_101480:
    mov dword ptr [rbx + 0x21], edx
a_101483:
    mov edx, dword ptr [rax - 4]
a_101486:
    mov dword ptr [rbx + 0x15], edx
a_101489:
    test dil, 4
a_10148d:
    .byte 0x74
    .byte (a_10149e - . - 1) & 0xff
a_10148f:
    mov dx, word ptr [rax]
a_101492:
    add rax, 2
a_101496:
    or dword ptr [rbx + 0x21], 8
a_10149a:
    mov word ptr [rbx + 0x15], dx
a_10149e:
    test dil, 2
a_1014a2:
    .byte 0x74
    .byte (a_1014b1 - . - 1) & 0xff
a_1014a4:
    or dword ptr [rbx + 0x21], 4
a_1014a8:
    inc rax
a_1014ab:
    mov dl, byte ptr [rax - 1]
a_1014ae:
    mov byte ptr [rbx + 0x15], dl
a_1014b1:
    test cl, cl
a_1014b3:
    .byte 0x74
    .byte (a_1014c8 - . - 1) & 0xff
a_1014b5:
    or dword ptr [rbx + 0x21], 0x210
a_1014bc:
    add rax, 4
a_1014c0:
    mov edx, dword ptr [rax - 4]
a_1014c3:
    mov dword ptr [rbx + 0x15], edx
a_1014c6:
    .byte 0xeb
    .byte (a_1014de - . - 1) & 0xff
a_1014c8:
    and dil, 0x20
a_1014cc:
    .byte 0x74
    .byte (a_1014de - . - 1) & 0xff
a_1014ce:
    or dword ptr [rbx + 0x21], 0x204
a_1014d5:
    inc rax
a_1014d8:
    mov dl, byte ptr [rax - 1]
a_1014db:
    mov byte ptr [rbx + 0x15], dl
a_1014de:
    sub rax, rbp
a_1014e1:
    cmp al, 0xf
a_1014e3:
    mov byte ptr [rbx], al
a_1014e5:
    .byte 0x0f, 0x86
    .long a_101753 - . - 4
a_1014eb:
    or dword ptr [rbx + 0x21], 0x5000
a_1014f2:
    mov byte ptr [rbx], 0xf
a_1014f5:
    .byte 0xe9
    .long a_101753 - . - 4
a_1014fa:
    test r14b, r14b
a_1014fd:
    .byte 0x0f, 0x85
    .long a_101736 - . - 4
a_101503:
    cmp dl, 0x22
a_101506:
    .byte 0x74
    .byte (a_10151e - . - 1) & 0xff
a_101508:
    .byte 0x77
    .byte (a_101514 - . - 1) & 0xff
a_10150a:
    cmp dl, 0x20
a_10150d:
    .byte 0x74
    .byte (a_10151e - . - 1) & 0xff
a_10150f:
    cmp dl, 0x21
a_101512:
    .byte 0xeb
    .byte (a_101517 - . - 1) & 0xff
a_101514:
    cmp dl, 0x23
a_101517:
    .byte 0x74
    .byte (a_101533 - . - 1) & 0xff
a_101519:
    .byte 0xe9
    .long a_1015a7 - . - 4
a_10151e:
    cmp r9b, 4
a_101522:
    mov r8b, 3
a_101525:
    .byte 0x0f, 0x87
    .long a_10161e - . - 4
a_10152b:
    dec r9b
a_10152e:
    .byte 0xe9
    .long a_101604 - . - 4
a_101533:
    sub r9d, 4
a_101537:
    mov r8b, 3
a_10153a:
    cmp r9b, 1
a_10153e:
    .byte 0x0f, 0x87
    .long a_101625 - . - 4
a_101544:
    .byte 0xe9
    .long a_10161e - . - 4
a_101549:
    test r14b, r14b
a_10154c:
    .byte 0x74
    .byte (a_101595 - . - 1) & 0xff
a_10154e:
    cmp r8b, 3
a_101552:
    .byte 0x74
    .byte (a_101585 - . - 1) & 0xff
a_101554:
    mov r14d, edx
a_101557:
    lea r11, [rip + d_19c4e6]
a_10155e:
    and r14d, 0xfffffffe
a_101562:
    lea rcx, [r11 - 0x18]
a_101566:
    cmp rcx, r11
a_101569:
    .byte 0x74
    .byte (a_101585 - . - 1) & 0xff
a_10156b:
    cmp byte ptr [rcx], r14b
a_10156e:
    .byte 0x0f, 0x85
    .long a_10172d - . - 4
a_101574:
    movzx r11d, byte ptr [rcx + 1]
a_101579:
    mov ecx, r9d
a_10157c:
    shl r11d, cl
a_10157f:
    and r11b, 0x80
a_101583:
    .byte 0x74
    .byte (a_10158c - . - 1) & 0xff
a_101585:
    or dword ptr [rbx + 0x21], 0x9000
a_10158c:
    test r12b, r12b
a_10158f:
    .byte 0x0f, 0x85
    .long a_101503 - . - 4
a_101595:
    cmp dl, 0x8c
a_101598:
    .byte 0x0f, 0x84
    .long a_10171e - . - 4
a_10159e:
    cmp dl, 0x8e
a_1015a1:
    .byte 0x0f, 0x84
    .long a_101714 - . - 4
a_1015a7:
    cmp r8b, 3
a_1015ab:
    .byte 0x75
    .byte (a_1015f0 - . - 1) & 0xff
a_1015ad:
    lea rcx, [rip + d_19c507]
a_1015b4:
    test r12b, r12b
a_1015b7:
    lea r11, [rcx + 0x2a]
a_1015bb:
    lea r12, [rcx - 0xf]
a_1015bf:
    cmove r11, rcx
a_1015c3:
    cmove rcx, r12
a_1015c7:
    cmp rcx, r11
a_1015ca:
    .byte 0x74
    .byte (a_101625 - . - 1) & 0xff
a_1015cc:
    cmp byte ptr [rcx], dl
a_1015ce:
    .byte 0x75
    .byte (a_1015ea - . - 1) & 0xff
a_1015d0:
    mov r11d, esi
a_1015d3:
    and r11b, byte ptr [rcx + 1]
a_1015d7:
    .byte 0x74
    .byte (a_101625 - . - 1) & 0xff
a_1015d9:
    movzx r11d, byte ptr [rcx + 2]
a_1015de:
    mov ecx, r9d
a_1015e1:
    shl r11d, cl
a_1015e4:
    and r11b, 0x80
a_1015e8:
    .byte 0xeb
    .byte (a_101604 - . - 1) & 0xff
a_1015ea:
    add rcx, 3
a_1015ee:
    .byte 0xeb
    .byte (a_1015c7 - . - 1) & 0xff
a_1015f0:
    test r12b, r12b
a_1015f3:
    .byte 0x74
    .byte (a_101625 - . - 1) & 0xff
a_1015f5:
    cmp dl, 0xd6
a_1015f8:
    .byte 0x74
    .byte (a_101618 - . - 1) & 0xff
a_1015fa:
    .byte 0x77
    .byte (a_101608 - . - 1) & 0xff
a_1015fc:
    cmp dl, 0x50
a_1015ff:
    .byte 0x74
    .byte (a_101612 - . - 1) & 0xff
a_101601:
    cmp dl, 0xc5
a_101604:
    .byte 0x74
    .byte (a_10161e - . - 1) & 0xff
a_101606:
    .byte 0xeb
    .byte (a_101625 - . - 1) & 0xff
a_101608:
    mov ecx, edx
a_10160a:
    and ecx, 0xffffffdf
a_10160d:
    cmp cl, 0xd7
a_101610:
    .byte 0x75
    .byte (a_101625 - . - 1) & 0xff
a_101612:
    test sil, 9
a_101616:
    .byte 0xeb
    .byte (a_10161c - . - 1) & 0xff
a_101618:
    test sil, 6
a_10161c:
    .byte 0x74
    .byte (a_101625 - . - 1) & 0xff
a_10161e:
    or dword ptr [rbx + 0x21], 0x11000
a_101625:
    test byte ptr [rsp + 0xc], 6
a_10162a:
    mov cl, byte ptr [rax + 1]
a_10162d:
    .byte 0x75
    .byte (a_101641 - . - 1) & 0xff
a_10162f:
    cmp dl, 0xf6
a_101632:
    .byte 0x75
    .byte (a_101639 - . - 1) & 0xff
a_101634:
    or edi, 2
a_101637:
    .byte 0xeb
    .byte (a_101641 - . - 1) & 0xff
a_101639:
    cmp dl, 0xf7
a_10163c:
    .byte 0x75
    .byte (a_101641 - . - 1) & 0xff
a_10163e:
    or edi, 0x10
a_101641:
    cmp r8b, 1
a_101645:
    mov dl, 1
a_101647:
    .byte 0x74
    .byte (a_101683 - . - 1) & 0xff
a_101649:
    cmp r8b, 2
a_10164d:
    .byte 0x74
    .byte (a_101673 - . - 1) & 0xff
a_10164f:
    xor edx, edx
a_101651:
    test r8b, r8b
a_101654:
    .byte 0x75
    .byte (a_101683 - . - 1) & 0xff
a_101656:
    test sil, 0x10
a_10165a:
    .byte 0x74
    .byte (a_101667 - . - 1) & 0xff
a_10165c:
    cmp r13b, 6
a_101660:
    sete dl
a_101663:
    add edx, edx
a_101665:
    .byte 0xeb
    .byte (a_101683 - . - 1) & 0xff
a_101667:
    cmp r13b, 5
a_10166b:
    sete dl
a_10166e:
    shl edx, 2
a_101671:
    .byte 0xeb
    .byte (a_101683 - . - 1) & 0xff
a_101673:
    mov edx, esi
a_101675:
    and edx, 0x10
a_101678:
    cmp dl, 1
a_10167b:
    sbb edx, edx
a_10167d:
    and edx, 2
a_101680:
    add edx, 2
a_101683:
    cmp r8b, 3
a_101687:
    .byte 0x74
    .byte (a_10168f - . - 1) & 0xff
a_101689:
    cmp r13b, 4
a_10168d:
    .byte 0x74
    .byte (a_101695 - . - 1) & 0xff
a_10168f:
    add rax, 2
a_101693:
    .byte 0xeb
    .byte (a_1016cc - . - 1) & 0xff
a_101695:
    mov r9d, ecx
a_101698:
    mov byte ptr [rbx + 0x11], cl
a_10169b:
    shr r9b, 6
a_10169f:
    or dword ptr [rbx + 0x21], 2
a_1016a3:
    add rax, 3
a_1016a7:
    mov byte ptr [rbx + 0x12], r9b
a_1016ab:
    mov r9d, ecx
a_1016ae:
    shr r9w, 3
a_1016b3:
    and ecx, 7
a_1016b6:
    and r9d, 7
a_1016ba:
    cmp cl, 5
a_1016bd:
    mov byte ptr [rbx + 0x13], r9b
a_1016c1:
    mov byte ptr [rbx + 0x14], cl
a_1016c4:
    .byte 0x75
    .byte (a_1016cc - . - 1) & 0xff
a_1016c6:
    and r8b, 1
a_1016ca:
    .byte 0x74
    .byte (a_1016f8 - . - 1) & 0xff
a_1016cc:
    cmp dl, 2
a_1016cf:
    .byte 0x74
    .byte (a_1016e7 - . - 1) & 0xff
a_1016d1:
    cmp dl, 4
a_1016d4:
    .byte 0x74
    .byte (a_1016f8 - . - 1) & 0xff
a_1016d6:
    cmp dl, 1
a_1016d9:
    .byte 0x75
    .byte (a_101707 - . - 1) & 0xff
a_1016db:
    or dword ptr [rbx + 0x21], 0x40
a_1016df:
    mov cl, byte ptr [rax - 1]
a_1016e2:
    mov byte ptr [rbx + 0x1d], cl
a_1016e5:
    .byte 0xeb
    .byte (a_101707 - . - 1) & 0xff
a_1016e7:
    mov cx, word ptr [rax - 1]
a_1016eb:
    or dword ptr [rbx + 0x21], 0x80
a_1016f2:
    mov word ptr [rbx + 0x1d], cx
a_1016f6:
    .byte 0xeb
    .byte (a_101707 - . - 1) & 0xff
a_1016f8:
    or dword ptr [rbx + 0x21], 0x100
a_1016ff:
    mov edx, dword ptr [rax - 1]
a_101702:
    mov dword ptr [rbx + 0x1d], edx
a_101705:
    mov dl, 4
a_101707:
    movzx edx, dl
a_10170a:
    lea rax, [rax + rdx - 1]
a_10170f:
    .byte 0xe9
    .long a_101428 - . - 4
a_101714:
    cmp r9b, 1
a_101718:
    .byte 0x0f, 0x84
    .long a_10161e - . - 4
a_10171e:
    cmp r9b, 5
a_101722:
    .byte 0x0f, 0x86
    .long a_101625 - . - 4
a_101728:
    .byte 0xe9
    .long a_10161e - . - 4
a_10172d:
    add rcx, 2
a_101731:
    .byte 0xe9
    .long a_101566 - . - 4
a_101736:
    cmp r8b, 3
a_10173a:
    .byte 0x0f, 0x84
    .long a_101585 - . - 4
a_101740:
    lea r11, [rip + d_19c4f8]
a_101747:
    mov r14d, edx
a_10174a:
    lea rcx, [r11 - 0x12]
a_10174e:
    .byte 0xe9
    .long a_101566 - . - 4
a_101753:
    movzx eax, byte ptr [rbx]
a_101756:
    add rsp, 0x18
a_10175a:
    pop rbx
a_10175b:
    pop rbp
a_10175c:
    pop r12
a_10175e:
    pop r13
a_101760:
    pop r14
a_101762:
    pop r15
a_101764:
    ret
