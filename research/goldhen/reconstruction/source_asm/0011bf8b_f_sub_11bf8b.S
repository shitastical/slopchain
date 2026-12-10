/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11bf8b, "ax"
    .globl f_sub_11bf8b
f_sub_11bf8b:
    .globl a_11bf8b
a_11bf8b:
    endbr64
a_11bf8f:
    push rbp
a_11bf90:
    mov rbp, rdi
a_11bf93:
    mov rdi, qword ptr [rdi + 8]
a_11bf97:
    call qword ptr [rip + d_18a690]
a_11bf9d:
    mov rdi, rbp
a_11bfa0:
    pop rbp
a_11bfa1:
    jmp qword ptr [rip + d_18a690]
