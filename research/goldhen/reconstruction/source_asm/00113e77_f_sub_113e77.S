/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_113e77, "ax"
    .globl f_sub_113e77
f_sub_113e77:
    .globl a_113e77
a_113e77:
    endbr64
a_113e7b:
    mov rax, qword ptr [rip + 0x8891e]
a_113e82:
    lea rsi, [rdi + 0x3fff]
a_113e89:
    and rsi, 0xffffffffffffc000
a_113e90:
    mov rdi, qword ptr [rax]
a_113e93:
    jmp qword ptr [rip + 0x88abf]
