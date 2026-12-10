/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1116d4, "ax"
    .globl f_sub_1116d4
f_sub_1116d4:
a_1116d4:
    endbr64
a_1116d8:
    movabs rdx, 0x37bf440037bf3c
a_1116e2:
    mov dword ptr [rdi], 0xb7b17
a_1116e8:
    mov word ptr [rdi + 4], 0x3beb
a_1116ee:
    mov rax, rdi
a_1116f1:
    mov qword ptr [rdi + 8], rdx
a_1116f5:
    mov dword ptr [rdi + 0x10], 0x2714bd
a_1116fc:
    ret
