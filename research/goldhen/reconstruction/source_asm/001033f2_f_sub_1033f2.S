/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1033f2, "ax"
    .globl f_sub_1033f2
f_sub_1033f2:
    .globl a_1033f2
a_1033f2:
    endbr64
a_1033f6:
    test rdx, rdx
a_1033f9:
    .byte 0x74
    .byte (a_10345c - . - 1) & 0xff
a_1033fb:
    push r15
a_1033fd:
    push r14
a_1033ff:
    mov r14, rdi
a_103402:
    push r13
a_103404:
    mov edi, r8d
a_103407:
    push r12
a_103409:
    push rbp
a_10340a:
    push rbx
a_10340b:
    push r9
a_10340d:
    mov r13d, esi
a_103410:
    mov rbp, rdx
a_103413:
    mov r15, rcx
a_103416:
    mov r12, r8
a_103419:
    call a_113e99
a_10341e:
    mov rbx, rax
a_103421:
    or eax, 0xffffffff
a_103424:
    test rbx, rbx
a_103427:
    .byte 0x74
    .byte (a_103450 - . - 1) & 0xff
a_103429:
    mov rcx, r14
a_10342c:
    xor edx, edx
a_10342e:
    mov rsi, r15
a_103431:
    mov edi, r13d
a_103434:
    call a_105c09
a_103439:
    mov rcx, r14
a_10343c:
    mov edx, r12d
a_10343f:
    mov rsi, rbx
a_103442:
    mov edi, r13d
a_103445:
    call a_10586a
a_10344a:
    mov qword ptr [rbp], rbx
a_10344e:
    xor eax, eax
a_103450:
    pop rdx
a_103451:
    pop rbx
a_103452:
    pop rbp
a_103453:
    pop r12
a_103455:
    pop r13
a_103457:
    pop r14
a_103459:
    pop r15
a_10345b:
    ret
a_10345c:
    or eax, 0xffffffff
a_10345f:
    ret
