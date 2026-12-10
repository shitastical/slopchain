/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11bc08, "ax"
    .globl f_sub_11bc08
f_sub_11bc08:
    .globl a_11bc08
a_11bc08:
    endbr64
a_11bc0c:
    test rdi, rdi
a_11bc0f:
    mov eax, 0x1505
a_11bc14:
    .byte 0x74
    .byte (a_11bc29 - . - 1) & 0xff
a_11bc16:
    movsx edx, byte ptr [rdi]
a_11bc19:
    inc rdi
a_11bc1c:
    test edx, edx
a_11bc1e:
    .byte 0x74
    .byte (a_11bc29 - . - 1) & 0xff
a_11bc20:
    imul rax, rax, 0x21
a_11bc24:
    xor rax, rdx
a_11bc27:
    .byte 0xeb
    .byte (a_11bc16 - . - 1) & 0xff
a_11bc29:
    ret
