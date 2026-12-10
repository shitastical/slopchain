/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1921d4, "ax"
    .globl f_sub_1921d4
f_sub_1921d4:
    .globl a_1921d4
a_1921d4:
    endbr64
a_1921d8:
    sub rsp, 8
a_1921dc:
    mov rcx, rdx
a_1921df:
    xor eax, eax
a_1921e1:
    mov rdx, rsi
a_1921e4:
    mov esi, edi
a_1921e6:
    mov edi, 0x24f
a_1921eb:
    call a_192e0b
a_1921f0:
    add rsp, 8
a_1921f4:
    ret
