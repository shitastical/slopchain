/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1280f2, "ax"
    .globl f_sub_1280f2
f_sub_1280f2:
    .globl a_1280f2
a_1280f2:
    endbr64
a_1280f6:
    movzx esi, sil
a_1280fa:
    movzx edi, dil
a_1280fe:
    mov ecx, 8
a_128103:
    mov eax, edi
a_128105:
    sub ecx, esi
a_128107:
    shl eax, cl
a_128109:
    mov ecx, esi
a_12810b:
    sar edi, cl
a_12810d:
    or eax, edi
a_12810f:
    ret
