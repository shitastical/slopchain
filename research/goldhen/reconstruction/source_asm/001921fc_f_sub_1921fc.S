/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1921fc, "ax"
    .globl f_sub_1921fc
f_sub_1921fc:
    .globl a_1921fc
a_1921fc:
    endbr64
a_192200:
    sub rsp, 8
a_192204:
    mov rcx, rsi
a_192207:
    xor r8d, r8d
a_19220a:
    mov rsi, rdi
a_19220d:
    xor edx, edx
a_19220f:
    mov edi, 0x252
a_192214:
    xor eax, eax
a_192216:
    call a_192e0b
a_19221b:
    add rsp, 8
a_19221f:
    ret
