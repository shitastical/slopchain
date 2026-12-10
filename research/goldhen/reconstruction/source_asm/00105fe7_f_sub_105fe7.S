/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_105fe7, "ax"
    .globl f_sub_105fe7
f_sub_105fe7:
    .globl a_105fe7
a_105fe7:
    endbr64
a_105feb:
    xor eax, eax
a_105fed:
    cmp rax, rdx
a_105ff0:
    .byte 0x74
    .byte (a_105ffd - . - 1) & 0xff
a_105ff2:
    mov cl, byte ptr [rsi + rax]
a_105ff5:
    mov byte ptr [rdi + rax], cl
a_105ff8:
    inc rax
a_105ffb:
    .byte 0xeb
    .byte (a_105fed - . - 1) & 0xff
a_105ffd:
    ret
