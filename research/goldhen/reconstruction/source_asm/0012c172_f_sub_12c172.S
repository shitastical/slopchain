/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_12c172, "ax"
    .globl f_sub_12c172
f_sub_12c172:
    .globl a_12c172
a_12c172:
    push r15
a_12c174:
    push r14
a_12c176:
    push r13
a_12c178:
    push r12
a_12c17a:
    push rbp
a_12c17b:
    push rbx
a_12c17c:
    sub rsp, 0x98
a_12c183:
    mov rbx, rdi
a_12c186:
    mov qword ptr [rsp + 0x18], rsi
a_12c18b:
    mov esi, dword ptr [rsp + 0xf8]
a_12c192:
    mov r15, qword ptr [rbx + 0x68]
a_12c196:
    mov qword ptr [rsp + 0x20], rcx
a_12c19b:
    mov qword ptr [rsp + 0x28], r9
a_12c1a0:
    mov ecx, dword ptr [rsp + 0xd0]
a_12c1a7:
    mov r10d, dword ptr [rsp + 0xf0]
a_12c1af:
    mov eax, edx
a_12c1b1:
    mov dword ptr [rsp + 0x30], esi
a_12c1b5:
    mov esi, dword ptr [rsp + 0x108]
a_12c1bc:
    cmp dword ptr [r15 + 0x64], 0
a_12c1c1:
    mov r11d, dword ptr [rsp + 0x100]
a_12c1c9:
    mov edi, dword ptr [rsp + 0x128]
a_12c1d0:
    mov dword ptr [rsp + 0x3c], esi
a_12c1d4:
    mov rsi, qword ptr [r15 + 8]
a_12c1d8:
    mov qword ptr [rsp + 8], rsi
a_12c1dd:
    mov esi, dword ptr [rsp + 8]
a_12c1e1:
    mov dword ptr [rsp + 0x5c], esi
a_12c1e5:
    .byte 0x75
    .byte (a_12c202 - . - 1) & 0xff
a_12c1e7:
    mov edx, 0xffffffff
a_12c1ec:
    cmp qword ptr [rsp + 0x110], rdx
a_12c1f4:
    .byte 0x76
    .byte (a_12c202 - . - 1) & 0xff
a_12c1f6:
    mov dword ptr [rbx + 0x1c], 3
a_12c1fd:
    .byte 0xe9
    .long a_12c576 - . - 4
a_12c202:
    mov r12d, edi
a_12c205:
    movzx ebp, cx
a_12c208:
    movzx r13d, r8w
a_12c20c:
    lea rdx, [r12 + rbp + 0x2e]
a_12c211:
    add rdx, r13
a_12c214:
    movzx r14d, ax
a_12c218:
    add rdx, r14
a_12c21b:
    add rdx, qword ptr [rsp + 8]
a_12c220:
    mov esi, 0xfffffffe
a_12c225:
    cmp rdx, rsi
a_12c228:
    .byte 0x76
    .byte (a_12c236 - . - 1) & 0xff
a_12c22a:
    mov dword ptr [rbx + 0x1c], 0xf
a_12c231:
    .byte 0xe9
    .long a_12c576 - . - 4
a_12c236:
    mov dword ptr [rsp + 0x40], eax
a_12c23a:
    lea eax, [r8 + rdi]
a_12c23e:
    mov dword ptr [rsp + 0x4c], r11d
a_12c243:
    mov edx, 0x2e
a_12c248:
    mov dword ptr [rsp + 0x48], r10d
a_12c24d:
    xor esi, esi
a_12c24f:
    mov dword ptr [rsp + 0x44], ecx
a_12c253:
    lea rdi, [rsp + 0x62]
a_12c258:
    mov word ptr [rsp + 0x10], ax
a_12c25d:
    call qword ptr [rip + d_18a650]
a_12c263:
    mov r10d, dword ptr [rsp + 0x48]
a_12c268:
    mov dword ptr [rsp + 0x62], 0x2014b50
a_12c270:
    mov r11d, dword ptr [rsp + 0x4c]
a_12c275:
    mov byte ptr [rsp + 0x69], 0
a_12c27a:
    mov ecx, dword ptr [rsp + 0x44]
a_12c27e:
    mov eax, r10d
a_12c281:
    mov word ptr [rsp + 0x6c], r10w
a_12c287:
    neg ax
a_12c28a:
    mov eax, dword ptr [rsp + 0x30]
a_12c28e:
    sbb edx, edx
a_12c290:
    and edx, 0x14
a_12c293:
    mov word ptr [rsp + 0x82], cx
a_12c29b:
    mov byte ptr [rsp + 0x68], dl
a_12c29f:
    mov edx, dword ptr [rsp + 0xe8]
a_12c2a6:
    mov word ptr [rsp + 0x6a], ax
a_12c2ab:
    mov eax, dword ptr [rsp + 0x3c]
a_12c2af:
    mov word ptr [rsp + 0x6e], r11w
a_12c2b5:
    mov dword ptr [rsp + 0x72], edx
a_12c2b9:
    mov edx, 0xffffffff
a_12c2be:
    mov word ptr [rsp + 0x70], ax
a_12c2c3:
    mov eax, dword ptr [rsp + 0x40]
a_12c2c7:
    cmp qword ptr [rsp + 0xe0], rdx
a_12c2cf:
    cmovbe rdx, qword ptr [rsp + 0xe0]
a_12c2d8:
    mov word ptr [rsp + 0x7e], ax
a_12c2dd:
    mov eax, dword ptr [rsp + 0x10]
a_12c2e1:
    mov dword ptr [rsp + 0x76], edx
a_12c2e5:
    mov edx, 0xffffffff
a_12c2ea:
    cmp qword ptr [rsp + 0xd8], rdx
a_12c2f2:
    mov word ptr [rsp + 0x80], ax
a_12c2fa:
    mov eax, dword ptr [rsp + 0x118]
a_12c301:
    cmovbe rdx, qword ptr [rsp + 0xd8]
a_12c30a:
    mov dword ptr [rsp + 0x88], eax
a_12c311:
    mov eax, 0xffffffff
a_12c316:
    cmp qword ptr [rsp + 0x110], rax
a_12c31e:
    mov dword ptr [rsp + 0x7a], edx
a_12c322:
    cmovbe rax, qword ptr [rsp + 0x110]
a_12c32b:
    mov dword ptr [rsp + 0x8c], eax
a_12c332:
    mov r8, qword ptr [r15 + 8]
a_12c336:
    lea rdx, [r8 + 0x2e]
a_12c33a:
    cmp rdx, qword ptr [r15 + 0x10]
a_12c33e:
    .byte 0x77
    .byte (a_12c36e - . - 1) & 0xff
a_12c340:
    mov edi, dword ptr [r15 + 0x18]
a_12c344:
    mov qword ptr [r15 + 8], rdx
a_12c348:
    lea rsi, [rsp + 0x62]
a_12c34d:
    imul rdx, rdi, 0x2e
a_12c351:
    imul rdi, r8
a_12c355:
    add rdi, qword ptr [r15]
a_12c358:
    call qword ptr [rip + d_18a658]
a_12c35e:
    mov r8, qword ptr [r15 + 8]
a_12c362:
    lea rdx, [r14 + r8]
a_12c366:
    cmp rdx, qword ptr [r15 + 0x10]
a_12c36a:
    .byte 0x76
    .byte (a_12c3c7 - . - 1) & 0xff
a_12c36c:
    .byte 0xeb
    .byte (a_12c39b - . - 1) & 0xff
a_12c36e:
    mov ecx, 1
a_12c373:
    mov rsi, r15
a_12c376:
    mov rdi, rbx
a_12c379:
    mov qword ptr [rsp + 0x30], r8
a_12c37e:
    mov qword ptr [rsp + 0x10], rdx
a_12c383:
    call a_12b8c7
a_12c388:
    mov rdx, qword ptr [rsp + 0x10]
a_12c38d:
    test eax, eax
a_12c38f:
    mov r8, qword ptr [rsp + 0x30]
a_12c394:
    .byte 0x75
    .byte (a_12c340 - . - 1) & 0xff
a_12c396:
    .byte 0xe9
    .long a_12c543 - . - 4
a_12c39b:
    mov ecx, 1
a_12c3a0:
    mov rsi, r15
a_12c3a3:
    mov rdi, rbx
a_12c3a6:
    mov qword ptr [rsp + 0x30], r8
a_12c3ab:
    mov qword ptr [rsp + 0x10], rdx
a_12c3b0:
    call a_12b8c7
a_12c3b5:
    mov rdx, qword ptr [rsp + 0x10]
a_12c3ba:
    test eax, eax
a_12c3bc:
    mov r8, qword ptr [rsp + 0x30]
a_12c3c1:
    .byte 0x0f, 0x84
    .long a_12c543 - . - 4
a_12c3c7:
    test r14, r14
a_12c3ca:
    mov qword ptr [r15 + 8], rdx
a_12c3ce:
    .byte 0x74
    .byte (a_12c3f0 - . - 1) & 0xff
a_12c3d0:
    mov eax, dword ptr [r15 + 0x18]
a_12c3d4:
    mov rdi, r8
a_12c3d7:
    mov rdx, r14
a_12c3da:
    mov rsi, qword ptr [rsp + 0x18]
a_12c3df:
    imul rdi, rax
a_12c3e3:
    add rdi, qword ptr [r15]
a_12c3e6:
    imul rdx, rax
a_12c3ea:
    call qword ptr [rip + d_18a658]
a_12c3f0:
    mov r14, qword ptr [r15 + 8]
a_12c3f4:
    lea rdx, [r13 + r14]
a_12c3f9:
    cmp rdx, qword ptr [r15 + 0x10]
a_12c3fd:
    .byte 0x77
    .byte (a_12c42a - . - 1) & 0xff
a_12c3ff:
    test r13, r13
a_12c402:
    mov qword ptr [r15 + 8], rdx
a_12c406:
    .byte 0x74
    .byte (a_12c44d - . - 1) & 0xff
a_12c408:
    mov eax, dword ptr [r15 + 0x18]
a_12c40c:
    mov rdi, r14
a_12c40f:
    mov rdx, r13
a_12c412:
    mov rsi, qword ptr [rsp + 0x20]
a_12c417:
    imul rdi, rax
a_12c41b:
    add rdi, qword ptr [r15]
a_12c41e:
    imul rdx, rax
a_12c422:
    call qword ptr [rip + d_18a658]
a_12c428:
    .byte 0xeb
    .byte (a_12c44d - . - 1) & 0xff
a_12c42a:
    mov ecx, 1
a_12c42f:
    mov rsi, r15
a_12c432:
    mov rdi, rbx
a_12c435:
    mov qword ptr [rsp + 0x10], rdx
a_12c43a:
    call a_12b8c7
a_12c43f:
    mov rdx, qword ptr [rsp + 0x10]
a_12c444:
    test eax, eax
a_12c446:
    .byte 0x75
    .byte (a_12c3ff - . - 1) & 0xff
a_12c448:
    .byte 0xe9
    .long a_12c543 - . - 4
a_12c44d:
    mov r13, qword ptr [r15 + 8]
a_12c451:
    lea r14, [r12 + r13]
a_12c455:
    cmp r14, qword ptr [r15 + 0x10]
a_12c459:
    .byte 0x77
    .byte (a_12c489 - . - 1) & 0xff
a_12c45b:
    test r12, r12
a_12c45e:
    mov qword ptr [r15 + 8], r14
a_12c462:
    .byte 0x74
    .byte (a_12c4a5 - . - 1) & 0xff
a_12c464:
    mov eax, dword ptr [r15 + 0x18]
a_12c468:
    mov rdi, r13
a_12c46b:
    mov rdx, r12
a_12c46e:
    mov rsi, qword ptr [rsp + 0x120]
a_12c476:
    imul rdi, rax
a_12c47a:
    add rdi, qword ptr [r15]
a_12c47d:
    imul rdx, rax
a_12c481:
    call qword ptr [rip + d_18a658]
a_12c487:
    .byte 0xeb
    .byte (a_12c4a5 - . - 1) & 0xff
a_12c489:
    mov ecx, 1
a_12c48e:
    mov rdx, r14
a_12c491:
    mov rsi, r15
a_12c494:
    mov rdi, rbx
a_12c497:
    call a_12b8c7
a_12c49c:
    test eax, eax
a_12c49e:
    .byte 0x75
    .byte (a_12c45b - . - 1) & 0xff
a_12c4a0:
    .byte 0xe9
    .long a_12c543 - . - 4
a_12c4a5:
    mov r12, qword ptr [r15 + 8]
a_12c4a9:
    lea r13, [rbp + r12]
a_12c4ae:
    cmp r13, qword ptr [r15 + 0x10]
a_12c4b2:
    .byte 0x77
    .byte (a_12c4df - . - 1) & 0xff
a_12c4b4:
    test rbp, rbp
a_12c4b7:
    mov qword ptr [r15 + 8], r13
a_12c4bb:
    .byte 0x74
    .byte (a_12c4f8 - . - 1) & 0xff
a_12c4bd:
    mov eax, dword ptr [r15 + 0x18]
a_12c4c1:
    mov rdi, r12
a_12c4c4:
    mov rdx, rbp
a_12c4c7:
    mov rsi, qword ptr [rsp + 0x28]
a_12c4cc:
    imul rdi, rax
a_12c4d0:
    add rdi, qword ptr [r15]
a_12c4d3:
    imul rdx, rax
a_12c4d7:
    call qword ptr [rip + d_18a658]
a_12c4dd:
    .byte 0xeb
    .byte (a_12c4f8 - . - 1) & 0xff
a_12c4df:
    mov ecx, 1
a_12c4e4:
    mov rdx, r13
a_12c4e7:
    mov rsi, r15
a_12c4ea:
    mov rdi, rbx
a_12c4ed:
    call a_12b8c7
a_12c4f2:
    test eax, eax
a_12c4f4:
    .byte 0x75
    .byte (a_12c4b4 - . - 1) & 0xff
a_12c4f6:
    .byte 0xeb
    .byte (a_12c543 - . - 1) & 0xff
a_12c4f8:
    mov rbp, qword ptr [r15 + 0x28]
a_12c4fc:
    lea r12, [rbp + 1]
a_12c500:
    cmp r12, qword ptr [r15 + 0x30]
a_12c504:
    .byte 0x77
    .byte (a_12c52b - . - 1) & 0xff
a_12c506:
    mov edx, dword ptr [r15 + 0x38]
a_12c50a:
    mov rdi, rbp
a_12c50d:
    mov qword ptr [r15 + 0x28], r12
a_12c511:
    lea rsi, [rsp + 0x5c]
a_12c516:
    imul rdi, rdx
a_12c51a:
    add rdi, qword ptr [r15 + 0x20]
a_12c51e:
    call qword ptr [rip + d_18a658]
a_12c524:
    mov eax, 1
a_12c529:
    .byte 0xeb
    .byte (a_12c578 - . - 1) & 0xff
a_12c52b:
    lea rsi, [r15 + 0x20]
a_12c52f:
    mov ecx, 1
a_12c534:
    mov rdx, r12
a_12c537:
    mov rdi, rbx
a_12c53a:
    call a_12b8c7
a_12c53f:
    test eax, eax
a_12c541:
    .byte 0x75
    .byte (a_12c506 - . - 1) & 0xff
a_12c543:
    mov rax, qword ptr [rsp + 8]
a_12c548:
    cmp rax, qword ptr [r15 + 0x10]
a_12c54c:
    .byte 0x77
    .byte (a_12c559 - . - 1) & 0xff
a_12c54e:
    mov rax, qword ptr [rsp + 8]
a_12c553:
    mov qword ptr [r15 + 8], rax
a_12c557:
    .byte 0xeb
    .byte (a_12c56f - . - 1) & 0xff
a_12c559:
    mov rdx, qword ptr [rsp + 8]
a_12c55e:
    xor ecx, ecx
a_12c560:
    mov rsi, r15
a_12c563:
    mov rdi, rbx
a_12c566:
    call a_12b8c7
a_12c56b:
    test eax, eax
a_12c56d:
    .byte 0x75
    .byte (a_12c54e - . - 1) & 0xff
a_12c56f:
    mov dword ptr [rbx + 0x1c], 0x10
a_12c576:
    xor eax, eax
a_12c578:
    add rsp, 0x98
a_12c57f:
    pop rbx
a_12c580:
    pop rbp
a_12c581:
    pop r12
a_12c583:
    pop r13
a_12c585:
    pop r14
a_12c587:
    pop r15
a_12c589:
    ret
