/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1190fe, "ax"
    .globl f_sub_1190fe
f_sub_1190fe:
    .globl a_1190fe
a_1190fe:
    endbr64
a_119102:
    xor eax, eax
a_119104:
    cmp dword ptr [rip + d_18aa70], 1
a_11910b:
    sete al
a_11910e:
    add eax, eax
a_119110:
    mov dword ptr [rip + d_18a2e0], eax
a_119116:
    ret
