/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_191fe4, "ax"
    .globl f_sub_191fe4
f_sub_191fe4:
    .globl a_191fe4
a_191fe4:
    endbr64
a_191fe8:
    sub rsp, 8
a_191fec:
    mov rdx, rsi
a_191fef:
    xor eax, eax
a_191ff1:
    mov rsi, rdi
a_191ff4:
    mov edi, 0xc8
a_191ff9:
    call a_192e0b
a_191ffe:
    add rsp, 8
a_192002:
    ret
