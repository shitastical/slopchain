/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_198704, "ax"
    .globl f_sub_198704
f_sub_198704:
    .globl a_198704
a_198704:
    endbr64
a_198708:
    sub rsp, 8
a_19870c:
    mov ecx, edx
a_19870e:
    xor eax, eax
a_198710:
    mov edx, esi
a_198712:
    mov rsi, rdi
a_198715:
    mov edi, 5
a_19871a:
    call a_198884
a_19871f:
    add rsp, 8
a_198723:
    ret
