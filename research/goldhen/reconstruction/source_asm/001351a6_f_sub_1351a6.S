/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1351a6, "ax"
    .globl f_sub_1351a6
f_sub_1351a6:
    .globl a_1351a6
a_1351a6:
    endbr64
a_1351aa:
    push r15
a_1351ac:
    push r14
a_1351ae:
    push r13
a_1351b0:
    push r12
a_1351b2:
    push rbp
a_1351b3:
    push rbx
a_1351b4:
    sub rsp, 0x508
a_1351bb:
    mov rbp, rdi
a_1351be:
    mov dword ptr [rsp + 0x44], 0
a_1351c6:
    lea rdi, [rsp + 0x48]
a_1351cb:
    mov dword ptr [rsp + 0x18], esi
a_1351cf:
    xor esi, esi
a_1351d1:
    mov dword ptr [rsp + 0x34], edx
a_1351d5:
    mov edx, 0x20
a_1351da:
    mov dword ptr [rsp + 0x40], 0
a_1351e2:
    call qword ptr [rip + d_18a650]
a_1351e8:
    test rbp, rbp
a_1351eb:
    mov dword ptr [rsp + 0x60], 1
a_1351f3:
    .byte 0x74
    .byte (a_13521a - . - 1) & 0xff
a_1351f5:
    mov r14, qword ptr [rbp + 0x68]
a_1351f9:
    test r14, r14
a_1351fc:
    .byte 0x74
    .byte (a_135213 - . - 1) & 0xff
a_1351fe:
    cmp qword ptr [rbp + 0x28], 0
a_135203:
    .byte 0x74
    .byte (a_135213 - . - 1) & 0xff
a_135205:
    cmp qword ptr [rbp + 0x30], 0
a_13520a:
    .byte 0x74
    .byte (a_135213 - . - 1) & 0xff
a_13520c:
    cmp qword ptr [rbp + 0x48], 0
a_135211:
    .byte 0x75
    .byte (a_135222 - . - 1) & 0xff
a_135213:
    mov dword ptr [rbp + 0x1c], 0x18
a_13521a:
    xor r13d, r13d
a_13521d:
    .byte 0xe9
    .long a_135661 - . - 4
a_135222:
    mov eax, dword ptr [rsp + 0x18]
a_135226:
    cmp dword ptr [rbp + 0x10], eax
a_135229:
    .byte 0x72
    .byte (a_135213 - . - 1) & 0xff
a_13522b:
    mov edx, 0
a_135230:
    .byte 0x74
    .byte (a_13523c - . - 1) & 0xff
a_135232:
    mov rdx, qword ptr [r14 + 0x20]
a_135236:
    mov edx, dword ptr [rdx + rax*4]
a_135239:
    add rdx, qword ptr [r14]
a_13523c:
    mov esi, dword ptr [rsp + 0x18]
a_135240:
    lea rcx, [rsp + 0xa8]
a_135248:
    lea r8, [rsp + 0x40]
a_13524d:
    mov rdi, rbp
a_135250:
    call a_130f78
a_135255:
    test eax, eax
a_135257:
    .byte 0x74
    .byte (a_13521a - . - 1) & 0xff
a_135259:
    cmp dword ptr [rsp + 0xec], 0
a_135261:
    .byte 0x74
    .byte (a_13526e - . - 1) & 0xff
a_135263:
    mov r13d, 1
a_135269:
    .byte 0xe9
    .long a_135661 - . - 4
a_13526e:
    cmp qword ptr [rsp + 0xd0], 0
a_135277:
    .byte 0x74
    .byte (a_135263 - . - 1) & 0xff
a_135279:
    mov r13d, dword ptr [rsp + 0xf0]
a_135281:
    test r13d, r13d
a_135284:
    .byte 0x74
    .byte (a_13528f - . - 1) & 0xff
a_135286:
    mov dword ptr [rbp + 0x1c], 5
a_13528d:
    .byte 0xeb
    .byte (a_13521a - . - 1) & 0xff
a_13528f:
    test word ptr [rsp + 0xbe], 0xfff7
a_135299:
    .byte 0x74
    .byte (a_1352a7 - . - 1) & 0xff
a_13529b:
    mov dword ptr [rbp + 0x1c], 4
a_1352a2:
    .byte 0xe9
    .long a_135661 - . - 4
a_1352a7:
    cmp dword ptr [rsp + 0xf4], 0
a_1352af:
    .byte 0x75
    .byte (a_1352bd - . - 1) & 0xff
a_1352b1:
    mov dword ptr [rbp + 0x1c], 6
a_1352b8:
    .byte 0xe9
    .long a_135661 - . - 4
a_1352bd:
    mov r15, qword ptr [rsp + 0xe0]
a_1352c5:
    lea rdx, [rsp + 0x68]
a_1352ca:
    mov rdi, qword ptr [rbp + 0x60]
a_1352ce:
    mov ecx, 0x1e
a_1352d3:
    mov rsi, r15
a_1352d6:
    call qword ptr [rbp + 0x48]
a_1352d9:
    cmp rax, 0x1e
a_1352dd:
    .byte 0x74
    .byte (a_1352eb - . - 1) & 0xff
a_1352df:
    mov dword ptr [rbp + 0x1c], 0x14
a_1352e6:
    .byte 0xe9
    .long a_135661 - . - 4
a_1352eb:
    cmp dword ptr [rsp + 0x68], 0x4034b50
a_1352f3:
    .byte 0x74
    .byte (a_135301 - . - 1) & 0xff
a_1352f5:
    mov dword ptr [rbp + 0x1c], 9
a_1352fc:
    .byte 0xe9
    .long a_135661 - . - 4
a_135301:
    movzx eax, word ptr [rsp + 0x82]
a_135309:
    lea rdi, [rsp + 0xf8]
a_135311:
    mov edx, dword ptr [rsp + 0x84]
a_135318:
    mov dword ptr [rsp + 8], eax
a_13531c:
    mov r12, rax
a_13531f:
    mov eax, dword ptr [rsp + 0x7a]
a_135323:
    mov dword ptr [rsp], edx
a_135326:
    mov dword ptr [rsp + 0x20], eax
a_13532a:
    mov eax, dword ptr [rsp + 0x7e]
a_13532e:
    mov dword ptr [rsp + 0x24], eax
a_135332:
    mov eax, dword ptr [rsp + 0x76]
a_135336:
    mov dword ptr [rsp + 0x1c], eax
a_13533a:
    mov ax, word ptr [rsp + 0x6e]
a_13533f:
    mov word ptr [rsp + 0x32], ax
a_135344:
    call qword ptr [rip + d_18a628]
a_13534a:
    mov edx, dword ptr [rsp]
a_13534d:
    cmp r12, rax
a_135350:
    .byte 0x75
    .byte (a_1352f5 - . - 1) & 0xff
a_135352:
    lea rax, [r12 + r15]
a_135356:
    movzx ebx, dx
a_135359:
    mov qword ptr [rsp + 0x28], rax
a_13535e:
    movzx eax, dx
a_135361:
    mov qword ptr [rsp], rax
a_135365:
    lea rax, [r12 + r15]
a_135369:
    add rax, qword ptr [rsp]
a_13536d:
    mov qword ptr [rsp + 0x10], rax
a_135372:
    mov rax, qword ptr [rsp + 0xc8]
a_13537a:
    mov rcx, qword ptr [rsp + 0x10]
a_13537f:
    lea rax, [rcx + rax + 0x1e]
a_135384:
    cmp rax, qword ptr [rbp]
a_135388:
    .byte 0x0f, 0x87
    .long a_1352f5 - . - 4
a_13538e:
    cmp dword ptr [rsp + 8], ebx
a_135392:
    mov edx, dword ptr [rsp + 8]
a_135396:
    cmovb rdx, rbx
a_13539a:
    cmp rdx, qword ptr [rsp + 0x58]
a_13539f:
    .byte 0x76
    .byte (a_1353ca - . - 1) & 0xff
a_1353a1:
    xor ecx, ecx
a_1353a3:
    lea rsi, [rsp + 0x48]
a_1353a8:
    mov rdi, rbp
a_1353ab:
    mov qword ptr [rsp + 0x38], rdx
a_1353b0:
    call a_12b8c7
a_1353b5:
    mov rdx, qword ptr [rsp + 0x38]
a_1353ba:
    test eax, eax
a_1353bc:
    .byte 0x75
    .byte (a_1353ca - . - 1) & 0xff
a_1353be:
    mov dword ptr [rbp + 0x1c], 0x10
a_1353c5:
    .byte 0xe9
    .long a_135643 - . - 4
a_1353ca:
    cmp dword ptr [rsp + 8], 0
a_1353cf:
    mov qword ptr [rsp + 0x50], rdx
a_1353d4:
    .byte 0x74
    .byte (a_135420 - . - 1) & 0xff
a_1353d6:
    mov rdi, qword ptr [rbp + 0x60]
a_1353da:
    lea rsi, [r15 + 0x1e]
a_1353de:
    mov rdx, qword ptr [rsp + 0x48]
a_1353e3:
    mov rcx, r12
a_1353e6:
    call qword ptr [rbp + 0x48]
a_1353e9:
    cmp r12, rax
a_1353ec:
    .byte 0x74
    .byte (a_1353fa - . - 1) & 0xff
a_1353ee:
    mov dword ptr [rbp + 0x1c], 0x14
a_1353f5:
    .byte 0xe9
    .long a_135643 - . - 4
a_1353fa:
    mov rsi, qword ptr [rsp + 0x48]
a_1353ff:
    lea rdi, [rsp + 0xf8]
a_135407:
    mov rdx, r12
a_13540a:
    call qword ptr [rip + d_18a5b0]
a_135410:
    test eax, eax
a_135412:
    .byte 0x74
    .byte (a_135420 - . - 1) & 0xff
a_135414:
    mov dword ptr [rbp + 0x1c], 0x1e
a_13541b:
    .byte 0xe9
    .long a_135643 - . - 4
a_135420:
    test ebx, ebx
a_135422:
    mov r15d, dword ptr [rsp + 0x20]
a_135427:
    mov r8d, dword ptr [rsp + 0x24]
a_13542c:
    .byte 0x0f, 0x84
    .long a_1354bc - . - 4
a_135432:
    mov eax, 0xffffffff
a_135437:
    cmp r15, rax
a_13543a:
    .byte 0x74
    .byte (a_135444 - . - 1) & 0xff
a_13543c:
    xor r12d, r12d
a_13543f:
    cmp r8, rax
a_135442:
    .byte 0x75
    .byte (a_1354bf - . - 1) & 0xff
a_135444:
    mov r12, qword ptr [rsp + 0x48]
a_135449:
    mov qword ptr [rsp + 8], r8
a_13544e:
    mov rsi, qword ptr [rsp + 0x28]
a_135453:
    mov rdi, qword ptr [rbp + 0x60]
a_135457:
    mov rcx, qword ptr [rsp]
a_13545b:
    mov rdx, r12
a_13545e:
    add rsi, 0x1e
a_135462:
    call qword ptr [rbp + 0x48]
a_135465:
    cmp qword ptr [rsp], rax
a_135469:
    mov r8, qword ptr [rsp + 8]
a_13546e:
    .byte 0x0f, 0x85
    .long a_1353ee - . - 4
a_135474:
    cmp ebx, 3
a_135477:
    .byte 0x77
    .byte (a_135485 - . - 1) & 0xff
a_135479:
    mov dword ptr [rbp + 0x1c], 9
a_135480:
    .byte 0xe9
    .long a_135643 - . - 4
a_135485:
    movzx edx, word ptr [r12 + 2]
a_13548b:
    mov cx, word ptr [r12]
a_135490:
    lea eax, [rdx + 4]
a_135493:
    cmp ebx, eax
a_135495:
    .byte 0x72
    .byte (a_135479 - . - 1) & 0xff
a_135497:
    dec cx
a_13549a:
    .byte 0x75
    .byte (a_1354b3 - . - 1) & 0xff
a_13549c:
    cmp edx, 0xf
a_13549f:
    .byte 0x76
    .byte (a_135479 - . - 1) & 0xff
a_1354a1:
    mov r8, qword ptr [r12 + 4]
a_1354a6:
    mov r15, qword ptr [r12 + 0xc]
a_1354ab:
    mov r12d, 1
a_1354b1:
    .byte 0xeb
    .byte (a_1354bf - . - 1) & 0xff
a_1354b3:
    mov edx, eax
a_1354b5:
    add r12, rdx
a_1354b8:
    sub ebx, eax
a_1354ba:
    .byte 0x75
    .byte (a_135474 - . - 1) & 0xff
a_1354bc:
    xor r12d, r12d
a_1354bf:
    mov ax, word ptr [rsp + 0x32]
a_1354c4:
    shr ax, 3
a_1354c8:
    cmp dword ptr [rsp + 0x1c], 0
a_1354cd:
    sete dl
a_1354d0:
    test dl, al
a_1354d2:
    .byte 0x0f, 0x84
    .long a_1355af - . - 4
a_1354d8:
    test r15, r15
a_1354db:
    .byte 0x0f, 0x85
    .long a_1355af - . - 4
a_1354e1:
    mov eax, dword ptr [r14 + 0x64]
a_1354e5:
    lea r15, [rsp + 0x88]
a_1354ed:
    mov rcx, qword ptr [rsp + 0x10]
a_1354f2:
    mov rdx, r15
a_1354f5:
    mov rdi, qword ptr [rbp + 0x60]
a_1354f9:
    or eax, r12d
a_1354fc:
    cmp eax, 1
a_1354ff:
    sbb eax, eax
a_135501:
    and eax, 0xfffffffe
a_135504:
    lea ebx, [rax + 6]
a_135507:
    mov rax, qword ptr [rsp + 0xc8]
a_13550f:
    shl rbx, 2
a_135513:
    lea rsi, [rcx + rax + 0x1e]
a_135518:
    mov rcx, rbx
a_13551b:
    call qword ptr [rbp + 0x48]
a_13551e:
    cmp rbx, rax
a_135521:
    .byte 0x75
    .byte (a_13559b - . - 1) & 0xff
a_135523:
    cmp dword ptr [rsp + 0x88], 0x8074b50
a_13552e:
    mov rax, r15
a_135531:
    movzx ecx, byte ptr [rsp + 0x88]
a_135539:
    mov dl, byte ptr [rsp + 0x8c]
a_135540:
    .byte 0x75
    .byte (a_13554d - . - 1) & 0xff
a_135542:
    movzx ecx, dl
a_135545:
    lea rax, [rsp + 0x8c]
a_13554d:
    movzx edx, byte ptr [rax + 1]
a_135551:
    movzx esi, byte ptr [rax + 2]
a_135555:
    shl edx, 8
a_135558:
    shl esi, 0x10
a_13555b:
    or edx, esi
a_13555d:
    mov esi, dword ptr [rax + 8]
a_135560:
    or edx, ecx
a_135562:
    movzx ecx, byte ptr [rax + 3]
a_135566:
    shl ecx, 0x18
a_135569:
    or edx, ecx
a_13556b:
    or r12d, dword ptr [r14 + 0x64]
a_13556f:
    mov ecx, dword ptr [rax + 4]
a_135572:
    .byte 0x74
    .byte (a_13557c - . - 1) & 0xff
a_135574:
    mov rcx, qword ptr [rax + 4]
a_135578:
    mov rsi, qword ptr [rax + 0xc]
a_13557c:
    cmp dword ptr [rsp + 0xc0], edx
a_135583:
    .byte 0x75
    .byte (a_1355a2 - . - 1) & 0xff
a_135585:
    cmp qword ptr [rsp + 0xc8], rcx
a_13558d:
    .byte 0x75
    .byte (a_1355a2 - . - 1) & 0xff
a_13558f:
    cmp qword ptr [rsp + 0xd0], rsi
a_135597:
    .byte 0x75
    .byte (a_1355a2 - . - 1) & 0xff
a_135599:
    .byte 0xeb
    .byte (a_1355dc - . - 1) & 0xff
a_13559b:
    mov eax, 0x14
a_1355a0:
    .byte 0xeb
    .byte (a_1355a7 - . - 1) & 0xff
a_1355a2:
    mov eax, 0x1e
a_1355a7:
    mov dword ptr [rbp + 0x1c], eax
a_1355aa:
    .byte 0xe9
    .long a_135643 - . - 4
a_1355af:
    mov eax, dword ptr [rsp + 0x1c]
a_1355b3:
    cmp dword ptr [rsp + 0xc0], eax
a_1355ba:
    .byte 0x0f, 0x85
    .long a_135414 - . - 4
a_1355c0:
    cmp qword ptr [rsp + 0xc8], r15
a_1355c8:
    .byte 0x0f, 0x85
    .long a_135414 - . - 4
a_1355ce:
    cmp qword ptr [rsp + 0xd0], r8
a_1355d6:
    .byte 0x0f, 0x85
    .long a_135414 - . - 4
a_1355dc:
    mov rdi, qword ptr [rbp + 0x40]
a_1355e0:
    mov rsi, qword ptr [rsp + 0x48]
a_1355e5:
    call qword ptr [rbp + 0x30]
a_1355e8:
    xor esi, esi
a_1355ea:
    lea rdi, [rsp + 0x48]
a_1355ef:
    mov edx, 0x20
a_1355f4:
    call qword ptr [rip + d_18a650]
a_1355fa:
    bt dword ptr [rsp + 0x34], 0xd
a_135600:
    .byte 0x0f, 0x82
    .long a_135263 - . - 4
a_135606:
    mov esi, dword ptr [rsp + 0x18]
a_13560a:
    xor r8d, r8d
a_13560d:
    lea rcx, [rsp + 0x44]
a_135612:
    lea rdx, [rip + d_12d70c]
a_135619:
    mov rdi, rbp
a_13561c:
    call a_135123
a_135621:
    test eax, eax
a_135623:
    .byte 0x0f, 0x84
    .long a_13521a - . - 4
a_135629:
    mov eax, dword ptr [rsp + 0x44]
a_13562d:
    cmp dword ptr [rsp + 0xc0], eax
a_135634:
    .byte 0x0f, 0x84
    .long a_135263 - . - 4
a_13563a:
    mov dword ptr [rbp + 0x1c], 0x1e
a_135641:
    .byte 0xeb
    .byte (a_135661 - . - 1) & 0xff
a_135643:
    mov rdi, qword ptr [rbp + 0x40]
a_135647:
    mov rsi, qword ptr [rsp + 0x48]
a_13564c:
    call qword ptr [rbp + 0x30]
a_13564f:
    lea rdi, [rsp + 0x48]
a_135654:
    mov edx, 0x20
a_135659:
    xor esi, esi
a_13565b:
    call qword ptr [rip + d_18a650]
a_135661:
    add rsp, 0x508
a_135668:
    mov eax, r13d
a_13566b:
    pop rbx
a_13566c:
    pop rbp
a_13566d:
    pop r12
a_13566f:
    pop r13
a_135671:
    pop r14
a_135673:
    pop r15
a_135675:
    ret
