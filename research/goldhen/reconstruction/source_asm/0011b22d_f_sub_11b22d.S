/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11b22d, "ax"
    .globl f_sub_11b22d
f_sub_11b22d:
    .globl a_11b22d
a_11b22d:
    endbr64
a_11b231:
    sub rsp, 0x18
a_11b235:
    xor eax, eax
a_11b237:
    mov qword ptr [rsp], rdi
a_11b23b:
    mov rdx, rsp
a_11b23e:
    mov qword ptr [rsp + 8], rsi
a_11b243:
    mov edi, 0xc8
a_11b248:
    mov esi, 7
a_11b24d:
    call a_12565a
a_11b252:
    add rsp, 0x18
a_11b256:
    ret
