/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_13850a, "ax"
    .globl f_overlay_sub_13850a
f_overlay_sub_13850a:
    .globl a_13850a
a_13850a:
    endbr64
a_13850e:
    test rdi, rdi
a_138511:
    mov r8, rdi
a_138514:
    mov rdx, rsi
a_138517:
    .byte 0x74
    .byte (a_138531 - . - 1) & 0xff
a_138519:
    mov rdi, qword ptr [rdi]
a_13851c:
    test rdi, rdi
a_13851f:
    .byte 0x74
    .byte (a_138531 - . - 1) & 0xff
a_138521:
    mov rdi, qword ptr [rdi]
a_138524:
    test rdi, rdi
a_138527:
    .byte 0x74
    .byte (a_138531 - . - 1) & 0xff
a_138529:
    mov rsi, r8
a_13852c:
    jmp a_1384c3
a_138531:
    xor eax, eax
a_138533:
    ret
