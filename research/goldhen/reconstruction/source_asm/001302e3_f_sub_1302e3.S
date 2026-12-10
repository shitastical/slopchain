/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1302e3, "ax"
    .globl f_sub_1302e3
f_sub_1302e3:
    .globl a_1302e3
a_1302e3:
    endbr64
a_1302e7:
    push r15
a_1302e9:
    push r14
a_1302eb:
    push r13
a_1302ed:
    push r12
a_1302ef:
    push rbp
a_1302f0:
    push rbx
a_1302f1:
    sub rsp, 0x28
a_1302f5:
    test rdi, rdi
a_1302f8:
    .byte 0x75
    .byte (a_130305 - . - 1) & 0xff
a_1302fa:
    mov r12d, 0xfffffffe
a_130300:
    .byte 0xe9
    .long a_1305ea - . - 4
a_130305:
    mov rbp, qword ptr [rdi + 0x38]
a_130309:
    mov rbx, rdi
a_13030c:
    test rbp, rbp
a_13030f:
    .byte 0x74
    .byte (a_1302fa - . - 1) & 0xff
a_130311:
    cmp esi, 1
a_130314:
    mov r13d, esi
a_130317:
    .byte 0x74
    .byte (a_130328 - . - 1) & 0xff
a_130319:
    test esi, 0xfffffffd
a_13031f:
    .byte 0x74
    .byte (a_13032e - . - 1) & 0xff
a_130321:
    cmp esi, 4
a_130324:
    .byte 0x74
    .byte (a_13032e - . - 1) & 0xff
a_130326:
    .byte 0xeb
    .byte (a_1302fa - . - 1) & 0xff
a_130328:
    mov r13d, 2
a_13032e:
    xor r14d, r14d
a_130331:
    cmp dword ptr [rbp + 0x20c8], 0
a_130338:
    mov r10d, dword ptr [rbx + 8]
a_13033c:
    mov esi, dword ptr [rbp + 0x20c0]
a_130342:
    mov dword ptr [rbp + 0x20c0], 0
a_13034c:
    setg r14b
a_130350:
    add r14d, 8
a_130354:
    cmp dword ptr [rbp + 0xa0cc], 0
a_13035b:
    .byte 0x79
    .byte (a_130368 - . - 1) & 0xff
a_13035d:
    mov r12d, 0xfffffffd
a_130363:
    .byte 0xe9
    .long a_1305ea - . - 4
a_130368:
    mov edx, dword ptr [rbp + 0x20c4]
a_13036e:
    test edx, edx
a_130370:
    .byte 0x74
    .byte (a_130378 - . - 1) & 0xff
a_130372:
    cmp r13d, 4
a_130376:
    .byte 0x75
    .byte (a_1302fa - . - 1) & 0xff
a_130378:
    cmp r13d, 4
a_13037c:
    sete al
a_13037f:
    sete cl
a_130382:
    movzx eax, al
a_130385:
    or eax, edx
a_130387:
    test esi, esi
a_130389:
    mov dword ptr [rbp + 0x20c4], eax
a_13038f:
    .byte 0x0f, 0x84
    .long a_130429 - . - 4
a_130395:
    test cl, cl
a_130397:
    .byte 0x0f, 0x84
    .long a_130429 - . - 4
a_13039d:
    mov eax, dword ptr [rbx + 8]
a_1303a0:
    lea rdx, [rsp + 0x10]
a_1303a5:
    mov rcx, qword ptr [rbx + 0x18]
a_1303a9:
    or r14d, 4
a_1303ad:
    mov rdi, rbp
a_1303b0:
    mov qword ptr [rsp + 0x10], rax
a_1303b5:
    mov eax, dword ptr [rbx + 0x20]
a_1303b8:
    mov qword ptr [rsp + 0x18], rax
a_1303bd:
    push r8
a_1303bf:
    mov rsi, qword ptr [rbx]
a_1303c2:
    push r14
a_1303c4:
    lea r9, [rsp + 0x28]
a_1303c9:
    mov r8, rcx
a_1303cc:
    call a_12ed1b
a_1303d1:
    mov rcx, qword ptr [rsp + 0x20]
a_1303d6:
    mov dword ptr [rbp + 0xa0cc], eax
a_1303dc:
    sub dword ptr [rbx + 8], ecx
a_1303df:
    mov edi, dword ptr [rbp + 0x1c]
a_1303e2:
    mov edx, ecx
a_1303e4:
    mov rcx, qword ptr [rsp + 0x28]
a_1303e9:
    add qword ptr [rbx], rdx
a_1303ec:
    add qword ptr [rbx + 0x10], rdx
a_1303f0:
    sub dword ptr [rbx + 0x20], ecx
a_1303f3:
    mov edx, ecx
a_1303f5:
    add qword ptr [rbx + 0x18], rdx
a_1303f9:
    add qword ptr [rbx + 0x28], rdx
a_1303fd:
    test eax, eax
a_1303ff:
    mov qword ptr [rbx + 0x60], rdi
a_130403:
    pop r9
a_130405:
    pop r10
a_130407:
    .byte 0x0f, 0x88
    .long a_13035d - . - 4
a_13040d:
    .byte 0x75
    .byte (a_13041a - . - 1) & 0xff
a_13040f:
    mov r12d, 1
a_130415:
    .byte 0xe9
    .long a_1305ea - . - 4
a_13041a:
    mov dword ptr [rbp + 0xa0cc], 0xffffffff
a_130424:
    .byte 0xe9
    .long a_1305df - . - 4
a_130429:
    cmp r13d, 4
a_13042d:
    .byte 0x74
    .byte (a_130433 - . - 1) & 0xff
a_13042f:
    or r14d, 2
a_130433:
    mov r12d, dword ptr [rbp + 0x20bc]
a_13043a:
    lea r15, [rbp + 0x20cc]
a_130441:
    mov esi, dword ptr [rbp + 0x20b8]
a_130447:
    test r12d, r12d
a_13044a:
    .byte 0x74
    .byte (a_1304b5 - . - 1) & 0xff
a_13044c:
    mov eax, dword ptr [rbx + 0x20]
a_13044f:
    mov rdi, qword ptr [rbx + 0x18]
a_130453:
    cmp r12d, eax
a_130456:
    cmova r12d, eax
a_13045a:
    add rsi, r15
a_13045d:
    mov r13d, r12d
a_130460:
    mov rdx, r13
a_130463:
    call qword ptr [rip + d_18a658]
a_130469:
    sub dword ptr [rbx + 0x20], r12d
a_13046d:
    mov eax, dword ptr [rbp + 0x20bc]
a_130473:
    add qword ptr [rbx + 0x18], r13
a_130477:
    add qword ptr [rbx + 0x28], r13
a_13047b:
    sub eax, r12d
a_13047e:
    add r12d, dword ptr [rbp + 0x20b8]
a_130485:
    mov dword ptr [rbp + 0x20bc], eax
a_13048b:
    and r12d, 0x7fff
a_130492:
    mov dword ptr [rbp + 0x20b8], r12d
a_130499:
    xor r12d, r12d
a_13049c:
    or eax, dword ptr [rbp + 0xa0cc]
a_1304a2:
    sete r12b
a_1304a6:
    .byte 0xe9
    .long a_1305ea - . - 4
a_1304ab:
    cmp dword ptr [rbx + 0x20], 0
a_1304af:
    .byte 0x0f, 0x84
    .long a_1305df - . - 4
a_1304b5:
    mov eax, dword ptr [rbx + 8]
a_1304b8:
    mov edx, 0x8000
a_1304bd:
    mov dword ptr [rsp + 0xc], r10d
a_1304c2:
    mov rdi, rbp
a_1304c5:
    mov qword ptr [rsp + 0x10], rax
a_1304ca:
    mov eax, dword ptr [rbp + 0x20b8]
a_1304d0:
    sub edx, eax
a_1304d2:
    lea r8, [r15 + rax]
a_1304d6:
    mov ecx, edx
a_1304d8:
    lea rdx, [rsp + 0x10]
a_1304dd:
    mov qword ptr [rsp + 0x18], rcx
a_1304e2:
    push rcx
a_1304e3:
    mov rsi, qword ptr [rbx]
a_1304e6:
    push r14
a_1304e8:
    lea r9, [rsp + 0x28]
a_1304ed:
    mov rcx, r15
a_1304f0:
    call a_12ed1b
a_1304f5:
    mov rdx, qword ptr [rsp + 0x20]
a_1304fa:
    mov dword ptr [rbp + 0xa0cc], eax
a_130500:
    sub dword ptr [rbx + 8], edx
a_130503:
    mov r12d, eax
a_130506:
    mov esi, dword ptr [rbp + 0x20b8]
a_13050c:
    mov rdi, qword ptr [rbx + 0x18]
a_130510:
    mov eax, edx
a_130512:
    add qword ptr [rbx], rax
a_130515:
    add qword ptr [rbx + 0x10], rax
a_130519:
    mov eax, dword ptr [rbp + 0x1c]
a_13051c:
    mov qword ptr [rbx + 0x60], rax
a_130520:
    mov rax, qword ptr [rsp + 0x28]
a_130525:
    mov dword ptr [rbp + 0x20bc], eax
a_13052b:
    mov r8d, eax
a_13052e:
    mov eax, dword ptr [rbx + 0x20]
a_130531:
    cmp r8d, eax
a_130534:
    cmova r8d, eax
a_130538:
    add rsi, r15
a_13053b:
    mov edx, r8d
a_13053e:
    mov dword ptr [rsp + 0x18], r8d
a_130543:
    mov qword ptr [rsp + 0x10], rdx
a_130548:
    call qword ptr [rip + d_18a658]
a_13054e:
    mov r8d, dword ptr [rsp + 0x18]
a_130553:
    sub dword ptr [rbx + 0x20], r8d
a_130557:
    mov eax, dword ptr [rbp + 0x20bc]
a_13055d:
    mov rdx, qword ptr [rsp + 0x10]
a_130562:
    add qword ptr [rbx + 0x18], rdx
a_130566:
    add qword ptr [rbx + 0x28], rdx
a_13056a:
    sub eax, r8d
a_13056d:
    add r8d, dword ptr [rbp + 0x20b8]
a_130574:
    mov dword ptr [rbp + 0x20bc], eax
a_13057a:
    and r8d, 0x7fff
a_130581:
    test r12d, r12d
a_130584:
    mov dword ptr [rbp + 0x20b8], r8d
a_13058b:
    pop rsi
a_13058c:
    pop rdi
a_13058d:
    .byte 0x0f, 0x88
    .long a_13035d - . - 4
a_130593:
    cmp r12d, 1
a_130597:
    mov r10d, dword ptr [rsp + 0xc]
a_13059c:
    .byte 0x75
    .byte (a_1305a3 - . - 1) & 0xff
a_13059e:
    test r10d, r10d
a_1305a1:
    .byte 0x74
    .byte (a_1305df - . - 1) & 0xff
a_1305a3:
    cmp r13d, 4
a_1305a7:
    .byte 0x75
    .byte (a_1305ba - . - 1) & 0xff
a_1305a9:
    test r12d, r12d
a_1305ac:
    .byte 0x0f, 0x85
    .long a_1304ab - . - 4
a_1305b2:
    mov r12d, 0xfffffffb
a_1305b8:
    .byte 0xeb
    .byte (a_1305d5 - . - 1) & 0xff
a_1305ba:
    test r12d, r12d
a_1305bd:
    .byte 0x74
    .byte (a_1305d5 - . - 1) & 0xff
a_1305bf:
    cmp dword ptr [rbx + 8], 0
a_1305c3:
    .byte 0x74
    .byte (a_1305e7 - . - 1) & 0xff
a_1305c5:
    cmp dword ptr [rbx + 0x20], 0
a_1305c9:
    .byte 0x74
    .byte (a_1305e7 - . - 1) & 0xff
a_1305cb:
    test eax, eax
a_1305cd:
    .byte 0x0f, 0x84
    .long a_1304b5 - . - 4
a_1305d3:
    .byte 0xeb
    .byte (a_1305e7 - . - 1) & 0xff
a_1305d5:
    test eax, eax
a_1305d7:
    .byte 0x0f, 0x84
    .long a_13040f - . - 4
a_1305dd:
    .byte 0xeb
    .byte (a_1305ea - . - 1) & 0xff
a_1305df:
    mov r12d, 0xfffffffb
a_1305e5:
    .byte 0xeb
    .byte (a_1305ea - . - 1) & 0xff
a_1305e7:
    xor r12d, r12d
a_1305ea:
    add rsp, 0x28
a_1305ee:
    mov eax, r12d
a_1305f1:
    pop rbx
a_1305f2:
    pop rbp
a_1305f3:
    pop r12
a_1305f5:
    pop r13
a_1305f7:
    pop r14
a_1305f9:
    pop r15
a_1305fb:
    ret
