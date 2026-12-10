/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1280d4, "ax"
    .globl f_sub_1280d4
f_sub_1280d4:
    .globl a_1280d4
a_1280d4:
    endbr64
a_1280d8:
    movzx esi, sil
a_1280dc:
    movzx edi, dil
a_1280e0:
    mov ecx, 8
a_1280e5:
    mov eax, edi
a_1280e7:
    sub ecx, esi
a_1280e9:
    sar eax, cl
a_1280eb:
    mov ecx, esi
a_1280ed:
    shl edi, cl
a_1280ef:
    or eax, edi
a_1280f1:
    ret
