/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1955f8, "ax"
    .globl f_sub_1955f8
f_sub_1955f8:
    .globl a_1955f8
a_1955f8:
    endbr64
a_1955fc:
    mov rcx, rdx
a_1955ff:
    mov rdx, rsi
a_195602:
    push rax
a_195603:
    mov esi, edi
a_195605:
    xor eax, eax
a_195607:
    mov edi, 0x24f
a_19560c:
    call a_19609c
a_195611:
    pop rdx
a_195612:
    ret
