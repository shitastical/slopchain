/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_105363, "ax"
    .globl f_param_sfo_ver
f_param_sfo_ver:
    .globl a_105363
a_105363:
    endbr64
a_105367:
    push r15
a_105369:
    push r14
a_10536b:
    push r13
a_10536d:
    push r12
a_10536f:
    push rbp
a_105370:
    push rbx
a_105371:
    sub rsp, 0x58
a_105375:
    test rdx, rdx
a_105378:
    .byte 0x75
    .byte (a_105382 - . - 1) & 0xff
a_10537a:
    xor r13d, r13d
a_10537d:
    .byte 0xe9
    .long a_105500 - . - 4
a_105382:
    mov r13, rdi
a_105385:
    mov r12, rsi
a_105388:
    mov rbx, rdx
a_10538b:
    mov rdi, rsi
a_10538e:
    call qword ptr [rip + 0x975bc]
a_105394:
    cmp rax, 9
a_105398:
    .byte 0x75
    .byte (a_10537a - . - 1) & 0xff
a_10539a:
    lea rbp, [rsp + 0x1e]
a_10539f:
    xor eax, eax
a_1053a1:
    mov rcx, r12
a_1053a4:
    mov rdx, r13
a_1053a7:
    lea rsi, [rip + d_19af6e]
a_1053ae:
    mov rdi, rbp
a_1053b1:
    call qword ptr [rip + 0x974c9]
a_1053b7:
    test eax, eax
a_1053b9:
    .byte 0x74
    .byte (a_10537a - . - 1) & 0xff
a_1053bb:
    mov r12, qword ptr [rbx + 0x10]
a_1053bf:
    xor esi, esi
a_1053c1:
    mov rdi, r12
a_1053c4:
    call a_113dbd
a_1053c9:
    xor edx, edx
a_1053cb:
    xor esi, esi
a_1053cd:
    mov rdi, rbp
a_1053d0:
    mov rcx, r12
a_1053d3:
    call a_105922
a_1053d8:
    test eax, eax
a_1053da:
    mov ebp, eax
a_1053dc:
    .byte 0x78
    .byte (a_10537a - . - 1) & 0xff
a_1053de:
    xor esi, esi
a_1053e0:
    mov rcx, r12
a_1053e3:
    mov edx, 2
a_1053e8:
    mov edi, eax
a_1053ea:
    call a_105c09
a_1053ef:
    cmp rax, 7
a_1053f3:
    mov r13, rax
a_1053f6:
    .byte 0x0f, 0x86
    .long a_1054f1 - . - 4
a_1053fc:
    xor edx, edx
a_1053fe:
    xor esi, esi
a_105400:
    mov rcx, r12
a_105403:
    mov edi, ebp
a_105405:
    call a_105c09
a_10540a:
    mov edi, r13d
a_10540d:
    call a_113e99
a_105412:
    mov edx, r13d
a_105415:
    mov rcx, r12
a_105418:
    mov rsi, rax
a_10541b:
    mov edi, ebp
a_10541d:
    mov r15, rax
a_105420:
    xor r13d, r13d
a_105423:
    call a_10586a
a_105428:
    test eax, eax
a_10542a:
    .byte 0x0f, 0x88
    .long a_1054ce - . - 4
a_105430:
    cmp dword ptr [r15], 0x46535000
a_105437:
    .byte 0x0f, 0x85
    .long a_1054eb - . - 4
a_10543d:
    mov qword ptr [rsp], 0
a_105445:
    lea rbx, [r15 + 0x20]
a_105449:
    xor r14d, r14d
a_10544c:
    mov eax, dword ptr [r15 + 0x10]
a_105450:
    cmp rax, qword ptr [rsp]
a_105454:
    .byte 0x76
    .byte (a_1054be - . - 1) & 0xff
a_105456:
    mov edi, dword ptr [r15 + 8]
a_10545a:
    mov edx, 7
a_10545f:
    movzx eax, word ptr [rbx - 0xc]
a_105463:
    lea rsi, [rip + d_19ae92]
a_10546a:
    add rdi, rax
a_10546d:
    add rdi, r15
a_105470:
    mov qword ptr [rsp + 8], rdi
a_105475:
    call qword ptr [rip + 0x974e5]
a_10547b:
    mov rdi, qword ptr [rsp + 8]
a_105480:
    test eax, eax
a_105482:
    .byte 0x75
    .byte (a_105492 - . - 1) & 0xff
a_105484:
    mov r13d, dword ptr [r15 + 0xc]
a_105488:
    mov eax, dword ptr [rbx]
a_10548a:
    add r13, rax
a_10548d:
    add r13, r15
a_105490:
    .byte 0xeb
    .byte (a_1054b4 - . - 1) & 0xff
a_105492:
    mov edx, 7
a_105497:
    lea rsi, [rip + d_19ae9a]
a_10549e:
    call qword ptr [rip + 0x974bc]
a_1054a4:
    test eax, eax
a_1054a6:
    .byte 0x75
    .byte (a_1054b4 - . - 1) & 0xff
a_1054a8:
    mov r14d, dword ptr [r15 + 0xc]
a_1054ac:
    mov eax, dword ptr [rbx]
a_1054ae:
    add r14, rax
a_1054b1:
    add r14, r15
a_1054b4:
    inc qword ptr [rsp]
a_1054b8:
    add rbx, 0x10
a_1054bc:
    .byte 0xeb
    .byte (a_10544c - . - 1) & 0xff
a_1054be:
    mov rdi, r13
a_1054c1:
    mov rsi, r14
a_1054c4:
    call a_1052dc
a_1054c9:
    mov r13, rax
a_1054cc:
    .byte 0xeb
    .byte (a_1054eb - . - 1) & 0xff
a_1054ce:
    test ebp, ebp
a_1054d0:
    .byte 0x74
    .byte (a_1054dc - . - 1) & 0xff
a_1054d2:
    mov rsi, r12
a_1054d5:
    mov edi, ebp
a_1054d7:
    call a_10597e
a_1054dc:
    test r15, r15
a_1054df:
    .byte 0x74
    .byte (a_105500 - . - 1) & 0xff
a_1054e1:
    mov rdi, r15
a_1054e4:
    call a_113eb1
a_1054e9:
    .byte 0xeb
    .byte (a_105500 - . - 1) & 0xff
a_1054eb:
    test ebp, ebp
a_1054ed:
    .byte 0x75
    .byte (a_1054d2 - . - 1) & 0xff
a_1054ef:
    .byte 0xeb
    .byte (a_1054e1 - . - 1) & 0xff
a_1054f1:
    xor r13d, r13d
a_1054f4:
    xor r15d, r15d
a_1054f7:
    test ebp, ebp
a_1054f9:
    .byte 0x75
    .byte (a_1054d2 - . - 1) & 0xff
a_1054fb:
    .byte 0xe9
    .long a_10537a - . - 4
a_105500:
    add rsp, 0x58
a_105504:
    mov rax, r13
a_105507:
    pop rbx
a_105508:
    pop rbp
a_105509:
    pop r12
a_10550b:
    pop r13
a_10550d:
    pop r14
a_10550f:
    pop r15
a_105511:
    ret
