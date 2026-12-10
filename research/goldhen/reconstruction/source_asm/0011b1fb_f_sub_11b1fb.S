/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11b1fb, "ax"
    .globl f_sub_11b1fb
f_sub_11b1fb:
    .globl a_11b1fb
a_11b1fb:
    endbr64
a_11b1ff:
    mov rdx, rsi
a_11b202:
    mov rsi, rdi
a_11b205:
    push rax
a_11b206:
    mov edi, 0xc8
a_11b20b:
    xor eax, eax
a_11b20d:
    call a_12565a
a_11b212:
    pop rdx
a_11b213:
    ret
