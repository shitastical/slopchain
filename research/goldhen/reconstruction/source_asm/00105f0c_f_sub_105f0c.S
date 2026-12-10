/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_105f0c, "ax"
    .globl f_sub_105f0c
f_sub_105f0c:
    .globl a_105f0c
a_105f0c:
    endbr64
a_105f10:
    mov esi, 0x2f
a_105f15:
    mov r9, rdi
a_105f18:
    call a_105ed7
a_105f1d:
    test rax, rax
a_105f20:
    .byte 0x74
    .byte (a_105f26 - . - 1) & 0xff
a_105f22:
    lea r9, [rax + 1]
a_105f26:
    mov rax, r9
a_105f29:
    ret
