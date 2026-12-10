/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_113c33, "ax"
    .globl f_sub_113c33
f_sub_113c33:
    .globl a_113c33
a_113c33:
    endbr64
a_113c37:
    push rax
a_113c38:
    xor eax, eax
a_113c3a:
    mov word ptr [rip + 0x88ae5], 0
a_113c43:
    call a_113620
a_113c48:
    pop rdx
a_113c49:
    movzx edi, ax
a_113c4c:
    jmp a_113720
