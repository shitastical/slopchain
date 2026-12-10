/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_127fdc, "ax"
    .globl f_sub_127fdc
f_sub_127fdc:
    .globl a_127fdc
a_127fdc:
    endbr64
a_127fe0:
    sub rsp, 0x18
a_127fe4:
    lea rdx, [rip + d_185656]
a_127feb:
    lea rsi, [rip + d_185657]
a_127ff2:
    mov qword ptr [rsp + 8], rdi
a_127ff7:
    call a_127ef8
a_127ffc:
    mov rdi, qword ptr [rsp + 8]
a_128001:
    lea rdx, [rip + d_188ca0]
a_128008:
    lea rsi, [rip + d_188ca1]
a_12800f:
    add rsp, 0x18
a_128013:
    jmp a_127ef8
