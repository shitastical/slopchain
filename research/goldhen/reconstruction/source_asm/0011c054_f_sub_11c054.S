/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11c054, "ax"
    .globl f_sub_11c054
f_sub_11c054:
    .globl a_11c054
a_11c054:
    endbr64
a_11c058:
    mov rdx, rsi
a_11c05b:
    mov rsi, rdi
a_11c05e:
    push rax
a_11c05f:
    mov edi, 0xbc
a_11c064:
    xor eax, eax
a_11c066:
    call a_12565a
a_11c06b:
    pop rdx
a_11c06c:
    ret
