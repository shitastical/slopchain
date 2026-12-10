/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1263da, "ax"
    .globl f_uifont_ctor
f_uifont_ctor:
    .globl a_1263da
a_1263da:
    endbr64
a_1263de:
    push r15
a_1263e0:
    push r14
a_1263e2:
    push r13
a_1263e4:
    push r12
a_1263e6:
    push rbp
a_1263e7:
    push rbx
a_1263e8:
    push r8
a_1263ea:
    cmp dword ptr [rip + d_18a968], 0x672
a_1263f4:
    mov r13d, esi
a_1263f7:
    mov rsi, qword ptr [rip + d_18a958]
a_1263fe:
    mov r12d, edi
a_126401:
    mov r14d, edx
a_126404:
    .byte 0x7f
    .byte (a_12640d - . - 1) & 0xff
a_126406:
    mov rsi, qword ptr [rip + d_18a960]
a_12640d:
    mov rdi, qword ptr [rip + d_18a9b0]
a_126414:
    lea rdx, [rip + d_188a1b]
a_12641b:
    call a_11e562
a_126420:
    test rax, rax
a_126423:
    mov r15, rax
a_126426:
    .byte 0x74
    .byte (a_126493 - . - 1) & 0xff
a_126428:
    mov rdi, rax
a_12642b:
    call a_11e56c
a_126430:
    mov rdi, rax
a_126433:
    mov rbp, rax
a_126436:
    call qword ptr [rip + d_18a478]
a_12643c:
    mov rdi, qword ptr [rip + d_18a9c0]
a_126443:
    mov ecx, 3
a_126448:
    lea rdx, [rip + d_1853f1]
a_12644f:
    mov rsi, r15
a_126452:
    mov rbx, rax
a_126455:
    call a_11e7be
a_12645a:
    test rax, rax
a_12645d:
    .byte 0x74
    .byte (a_12647f - . - 1) & 0xff
a_12645f:
    test rbx, rbx
a_126462:
    .byte 0x74
    .byte (a_126474 - . - 1) & 0xff
a_126464:
    mov ecx, r14d
a_126467:
    mov edx, r13d
a_12646a:
    mov esi, r12d
a_12646d:
    mov rdi, rbx
a_126470:
    call rax
a_126472:
    .byte 0xeb
    .byte (a_12647f - . - 1) & 0xff
a_126474:
    mov edx, r14d
a_126477:
    mov esi, r13d
a_12647a:
    mov edi, r12d
a_12647d:
    call rax
a_12647f:
    pop rcx
a_126480:
    mov rdi, rbp
a_126483:
    pop rbx
a_126484:
    pop rbp
a_126485:
    pop r12
a_126487:
    pop r13
a_126489:
    pop r14
a_12648b:
    pop r15
a_12648d:
    jmp qword ptr [rip + d_18a478]
a_126493:
    pop rdx
a_126494:
    xor eax, eax
a_126496:
    pop rbx
a_126497:
    pop rbp
a_126498:
    pop r12
a_12649a:
    pop r13
a_12649c:
    pop r14
a_12649e:
    pop r15
a_1264a0:
    ret
