/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1950f9, "ax"
    .globl f_plugin_sub_1950f9
f_plugin_sub_1950f9:
    .globl a_1950f9
a_1950f9:
    endbr64
a_1950fd:
    mov rdx, rsi
a_195100:
    mov rsi, rdi
a_195103:
    push rax
a_195104:
    mov edi, 0xc8
a_195109:
    xor eax, eax
a_19510b:
    call a_19609c
a_195110:
    pop rdx
a_195111:
    ret
