/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_105ed7, "ax"
    .globl f_sub_105ed7
f_sub_105ed7:
    .globl a_105ed7
a_105ed7:
    endbr64
a_105edb:
    xor r8d, r8d
a_105ede:
    movsx eax, byte ptr [rdi]
a_105ee1:
    test al, al
a_105ee3:
    .byte 0x74
    .byte (a_105ef0 - . - 1) & 0xff
a_105ee5:
    cmp eax, esi
a_105ee7:
    cmove r8, rdi
a_105eeb:
    inc rdi
a_105eee:
    .byte 0xeb
    .byte (a_105ede - . - 1) & 0xff
a_105ef0:
    mov rax, r8
a_105ef3:
    ret
