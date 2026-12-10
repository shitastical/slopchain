/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11e588, "ax"
    .globl f_sub_11e588
f_sub_11e588:
a_11e588:
    endbr64
a_11e58c:
    push r8
a_11e58e:
    call a_11e562
a_11e593:
    test rax, rax
a_11e596:
    .byte 0x74
    .byte (a_11e59e - . - 1) & 0xff
a_11e598:
    pop rcx
a_11e599:
    mov rdi, rax
a_11e59c:
    .byte 0xeb, 0xce  # a_11e56c
a_11e59e:
    xor eax, eax
a_11e5a0:
    pop rdx
a_11e5a1:
    ret
