/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_18c904, "ax"
    .globl f_sub_18c904
f_sub_18c904:
    .globl a_18c904
a_18c904:
    endbr64
a_18c908:
    sub rsp, 8
a_18c90c:
    xor edx, edx
a_18c90e:
    xor esi, esi
a_18c910:
    call a_18c83c
a_18c915:
    mov edi, eax
a_18c917:
    xor eax, eax
a_18c919:
    cmp edi, -1
a_18c91c:
    .byte 0x75
    .byte (a_18c924 - . - 1) & 0xff
a_18c91e:
    add rsp, 8
a_18c922:
    ret
    .byte 0x90
a_18c924:
    call a_18c848
a_18c929:
    mov eax, 1
a_18c92e:
    add rsp, 8
a_18c932:
    ret
