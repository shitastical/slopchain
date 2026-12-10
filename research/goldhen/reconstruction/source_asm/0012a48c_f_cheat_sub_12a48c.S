/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_12a48c, "ax"
    .globl f_cheat_sub_12a48c
f_cheat_sub_12a48c:
    .globl a_12a48c
a_12a48c:
    endbr64
a_12a490:
    xor edx, edx
a_12a492:
    xor eax, eax
a_12a494:
    push r8
a_12a496:
    call a_129aea
a_12a49b:
    test rax, rax
a_12a49e:
    .byte 0x74
    .byte (a_12a4aa - . - 1) & 0xff
a_12a4a0:
    mov rdi, qword ptr [rax + 8]
a_12a4a4:
    pop rcx
a_12a4a5:
    jmp a_12a2e6
a_12a4aa:
    xor eax, eax
a_12a4ac:
    pop rdx
a_12a4ad:
    ret
