/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1297d5, "ax"
    .globl f_sub_1297d5
f_sub_1297d5:
    .globl a_1297d5
a_1297d5:
    add rsi, qword ptr [rdi + 8]
a_1297d9:
    mov rax, qword ptr [rdi + 0x10]
a_1297dd:
    mov qword ptr [rdi + 8], rsi
a_1297e1:
    cmp rsi, rax
a_1297e4:
    .byte 0x72
    .byte (a_1297ed - . - 1) & 0xff
a_1297e6:
    dec rax
a_1297e9:
    mov qword ptr [rdi + 8], rax
a_1297ed:
    ret
