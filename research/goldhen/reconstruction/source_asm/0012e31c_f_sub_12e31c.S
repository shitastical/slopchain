/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_12e31c, "ax"
    .globl f_sub_12e31c
f_sub_12e31c:
    .globl a_12e31c
a_12e31c:
    endbr64
a_12e320:
    test rdi, rdi
a_12e323:
    .byte 0x0f, 0x84
    .long a_12e44e - . - 4
a_12e329:
    push r14
a_12e32b:
    push r13
a_12e32d:
    push r12
a_12e32f:
    push rbp
a_12e330:
    push rbx
a_12e331:
    mov rbx, rdi
a_12e334:
    sub rsp, 0x10
a_12e338:
    mov rax, qword ptr [rdi + 0x38]
a_12e33c:
    test rax, rax
a_12e33f:
    .byte 0x75
    .byte (a_12e34b - . - 1) & 0xff
a_12e341:
    mov eax, 0xfffffffe
a_12e346:
    .byte 0xe9
    .long a_12e441 - . - 4
a_12e34b:
    cmp esi, 4
a_12e34e:
    mov ebp, esi
a_12e350:
    .byte 0x77
    .byte (a_12e341 - . - 1) & 0xff
a_12e352:
    cmp qword ptr [rdi + 0x18], 0
a_12e357:
    .byte 0x74
    .byte (a_12e341 - . - 1) & 0xff
a_12e359:
    cmp dword ptr [rdi + 0x20], 0
a_12e35d:
    .byte 0x0f, 0x84
    .long a_12e438 - . - 4
a_12e363:
    cmp esi, 1
a_12e366:
    .byte 0x75
    .byte (a_12e36d - . - 1) & 0xff
a_12e368:
    mov ebp, 2
a_12e36d:
    cmp dword ptr [rax + 0x84], 1
a_12e374:
    .byte 0x75
    .byte (a_12e389 - . - 1) & 0xff
a_12e376:
    cmp ebp, 4
a_12e379:
    .byte 0x0f, 0x85
    .long a_12e438 - . - 4
a_12e37f:
    mov eax, 1
a_12e384:
    .byte 0xe9
    .long a_12e441 - . - 4
a_12e389:
    mov r12, qword ptr [rbx + 0x10]
a_12e38d:
    lea r14, [rsp + 8]
a_12e392:
    mov r13, qword ptr [rbx + 0x28]
a_12e396:
    mov eax, dword ptr [rbx + 8]
a_12e399:
    mov rdx, rsp
a_12e39c:
    mov rcx, qword ptr [rbx + 0x18]
a_12e3a0:
    mov r8, r14
a_12e3a3:
    mov rdi, qword ptr [rbx + 0x38]
a_12e3a7:
    mov r9d, ebp
a_12e3aa:
    mov rsi, qword ptr [rbx]
a_12e3ad:
    mov qword ptr [rsp], rax
a_12e3b1:
    mov eax, dword ptr [rbx + 0x20]
a_12e3b4:
    mov qword ptr [rsp + 8], rax
a_12e3b9:
    call a_12d93f
a_12e3be:
    mov rcx, qword ptr [rsp]
a_12e3c2:
    mov esi, dword ptr [rbx + 8]
a_12e3c5:
    mov r8, qword ptr [rsp + 8]
a_12e3ca:
    mov edx, ecx
a_12e3cc:
    add qword ptr [rbx], rdx
a_12e3cf:
    sub esi, ecx
a_12e3d1:
    mov rcx, qword ptr [rbx + 0x38]
a_12e3d5:
    mov dword ptr [rbx + 8], esi
a_12e3d8:
    add rdx, qword ptr [rbx + 0x10]
a_12e3dc:
    mov edi, dword ptr [rcx + 0x20]
a_12e3df:
    mov ecx, r8d
a_12e3e2:
    add qword ptr [rbx + 0x18], rcx
a_12e3e6:
    mov qword ptr [rbx + 0x10], rdx
a_12e3ea:
    add rcx, qword ptr [rbx + 0x28]
a_12e3ee:
    mov qword ptr [rbx + 0x60], rdi
a_12e3f2:
    mov edi, dword ptr [rbx + 0x20]
a_12e3f5:
    mov qword ptr [rbx + 0x28], rcx
a_12e3f9:
    sub edi, r8d
a_12e3fc:
    test eax, eax
a_12e3fe:
    mov dword ptr [rbx + 0x20], edi
a_12e401:
    .byte 0x0f, 0x88
    .long a_12e341 - . - 4
a_12e407:
    dec eax
a_12e409:
    .byte 0x0f, 0x84
    .long a_12e37f - . - 4
a_12e40f:
    test edi, edi
a_12e411:
    .byte 0x74
    .byte (a_12e43f - . - 1) & 0xff
a_12e413:
    cmp ebp, 4
a_12e416:
    .byte 0x0f, 0x84
    .long a_12e396 - . - 4
a_12e41c:
    test esi, esi
a_12e41e:
    .byte 0x0f, 0x85
    .long a_12e396 - . - 4
a_12e424:
    cmp rcx, r13
a_12e427:
    setne al
a_12e42a:
    cmp rdx, r12
a_12e42d:
    setne dl
a_12e430:
    or al, dl
a_12e432:
    .byte 0x75
    .byte (a_12e43f - . - 1) & 0xff
a_12e434:
    test ebp, ebp
a_12e436:
    .byte 0x75
    .byte (a_12e43f - . - 1) & 0xff
a_12e438:
    mov eax, 0xfffffffb
a_12e43d:
    .byte 0xeb
    .byte (a_12e441 - . - 1) & 0xff
a_12e43f:
    xor eax, eax
a_12e441:
    add rsp, 0x10
a_12e445:
    pop rbx
a_12e446:
    pop rbp
a_12e447:
    pop r12
a_12e449:
    pop r13
a_12e44b:
    pop r14
a_12e44d:
    ret
a_12e44e:
    mov eax, 0xfffffffe
a_12e453:
    ret
