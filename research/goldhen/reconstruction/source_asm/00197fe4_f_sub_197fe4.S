/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_197fe4, "ax"
    .globl f_sub_197fe4
f_sub_197fe4:
    .globl a_197fe4
a_197fe4:
    endbr64
a_197fe8:
    sub rsp, 8
a_197fec:
    mov rdx, rsi
a_197fef:
    xor eax, eax
a_197ff1:
    mov rsi, rdi
a_197ff4:
    mov edi, 0xc5
a_197ff9:
    call a_198884
a_197ffe:
    add rsp, 8
a_198002:
    ret
