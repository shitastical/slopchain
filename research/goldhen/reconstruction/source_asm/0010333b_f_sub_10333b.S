/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_10333b, "ax"
    .globl f_sub_10333b
f_sub_10333b:
    .globl a_10333b
a_10333b:
    endbr64
a_10333f:
    push r15
a_103341:
    push r14
a_103343:
    push r13
a_103345:
    push r12
a_103347:
    push rbp
a_103348:
    push rbx
a_103349:
    sub rsp, 0x18
a_10334d:
    mov rbp, rdi
a_103350:
    mov qword ptr [rsp + 8], rcx
a_103355:
    mov rdi, rdx
a_103358:
    mov r15d, esi
a_10335b:
    mov rcx, rbp
a_10335e:
    mov edx, 0x180
a_103363:
    mov esi, 0x601
a_103368:
    mov r13, r8
a_10336b:
    call a_105922
a_103370:
    mov r14d, eax
a_103373:
    inc eax
a_103375:
    .byte 0x74
    .byte (a_1033c2 - . - 1) & 0xff
a_103377:
    mov edi, r13d
a_10337a:
    or ebx, 0xffffffff
a_10337d:
    call a_113e99
a_103382:
    test rax, rax
a_103385:
    mov r12, rax
a_103388:
    .byte 0x74
    .byte (a_1033c8 - . - 1) & 0xff
a_10338a:
    mov rsi, qword ptr [rsp + 8]
a_10338f:
    mov rcx, rbp
a_103392:
    xor edx, edx
a_103394:
    mov edi, r15d
a_103397:
    xor ebx, ebx
a_103399:
    call a_105c09
a_10339e:
    mov rcx, rbp
a_1033a1:
    mov edx, r13d
a_1033a4:
    mov rsi, r12
a_1033a7:
    mov edi, r15d
a_1033aa:
    call a_10586a
a_1033af:
    mov rcx, rbp
a_1033b2:
    mov edx, r13d
a_1033b5:
    mov rsi, r12
a_1033b8:
    mov edi, r14d
a_1033bb:
    call a_1058c6
a_1033c0:
    .byte 0xeb
    .byte (a_1033c8 - . - 1) & 0xff
a_1033c2:
    or ebx, 0xffffffff
a_1033c5:
    xor r12d, r12d
a_1033c8:
    mov rdi, r12
a_1033cb:
    call a_113eb1
a_1033d0:
    cmp r14d, -1
a_1033d4:
    .byte 0x74
    .byte (a_1033e1 - . - 1) & 0xff
a_1033d6:
    mov rsi, rbp
a_1033d9:
    mov edi, r14d
a_1033dc:
    call a_10597e
a_1033e1:
    add rsp, 0x18
a_1033e5:
    mov eax, ebx
a_1033e7:
    pop rbx
a_1033e8:
    pop rbp
a_1033e9:
    pop r12
a_1033eb:
    pop r13
a_1033ed:
    pop r14
a_1033ef:
    pop r15
a_1033f1:
    ret
