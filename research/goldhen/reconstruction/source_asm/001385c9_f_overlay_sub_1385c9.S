/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1385c9, "ax"
    .globl f_overlay_sub_1385c9
f_overlay_sub_1385c9:
    .globl a_1385c9
a_1385c9:
    endbr64
a_1385cd:
    test rdi, rdi
a_1385d0:
    mov r8, rdi
a_1385d3:
    mov rdx, rsi
a_1385d6:
    .byte 0x74
    .byte (a_1385f0 - . - 1) & 0xff
a_1385d8:
    mov rax, qword ptr [rdi]
a_1385db:
    test rax, rax
a_1385de:
    .byte 0x74
    .byte (a_1385f0 - . - 1) & 0xff
a_1385e0:
    mov rdi, qword ptr [rax]
a_1385e3:
    test rdi, rdi
a_1385e6:
    .byte 0x74
    .byte (a_1385f0 - . - 1) & 0xff
a_1385e8:
    mov rsi, r8
a_1385eb:
    jmp a_13855f
a_1385f0:
    ret
