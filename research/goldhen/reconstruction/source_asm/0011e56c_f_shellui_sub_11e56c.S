/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11e56c, "ax"
    .globl f_shellui_sub_11e56c
f_shellui_sub_11e56c:
    .globl a_11e56c
a_11e56c:
    endbr64
a_11e570:
    test rdi, rdi
a_11e573:
    mov rsi, rdi
a_11e576:
    .byte 0x74
    .byte (a_11e585 - . - 1) & 0xff
a_11e578:
    mov rdi, qword ptr [rip + d_18a9d0]
a_11e57f:
    jmp qword ptr [rip + d_18a450]
a_11e585:
    xor eax, eax
a_11e587:
    ret
