/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_198034, "ax"
    .globl f_binloader_sub_198034
f_binloader_sub_198034:
    .globl a_198034
a_198034:
    endbr64
a_198038:
    sub rsp, 8
a_19803c:
    mov rdx, rsi
a_19803f:
    xor eax, eax
a_198041:
    mov rsi, rdi
a_198044:
    mov edi, 0xc8
a_198049:
    call a_198884
a_19804e:
    add rsp, 8
a_198052:
    ret
