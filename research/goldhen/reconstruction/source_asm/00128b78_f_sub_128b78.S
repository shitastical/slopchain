/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_128b78, "ax"
    .globl f_sub_128b78
f_sub_128b78:
    .globl a_128b78
a_128b78:
    mov eax, edi
a_128b7a:
    mov dl, 0x1b
a_128b7c:
    shr al, 7
a_128b7f:
    add edi, edi
a_128b81:
    imul eax, edx
a_128b84:
    xor eax, edi
a_128b86:
    ret
