/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11b214, "ax"
    .globl f_sub_11b214
f_sub_11b214:
    .globl a_11b214
a_11b214:
    endbr64
a_11b218:
    mov rdx, rsi
a_11b21b:
    mov rsi, rdi
a_11b21e:
    push rax
a_11b21f:
    mov edi, 0xc9
a_11b224:
    xor eax, eax
a_11b226:
    call a_12565a
a_11b22b:
    pop rdx
a_11b22c:
    ret
