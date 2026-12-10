/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_198004, "ax"
    .globl f_sub_198004
f_sub_198004:
    .globl a_198004
a_198004:
    endbr64
a_198008:
    sub rsp, 8
a_19800c:
    mov rcx, rdx
a_19800f:
    xor eax, eax
a_198011:
    mov rdx, rsi
a_198014:
    mov rsi, rdi
a_198017:
    mov edi, 0xc7
a_19801c:
    call a_198884
a_198021:
    add rsp, 8
a_198025:
    ret
