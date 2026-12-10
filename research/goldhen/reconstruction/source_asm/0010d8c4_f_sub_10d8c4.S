/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_10d8c4, "ax"
    .globl f_sub_10d8c4
f_sub_10d8c4:
a_10d8c4:
    endbr64
a_10d8c8:
    movabs rdx, 0x250803002507f5
a_10d8d2:
    mov dword ptr [rdi], 0x123367
a_10d8d8:
    mov word ptr [rdi + 4], 0x38eb
a_10d8de:
    mov rax, rdi
a_10d8e1:
    mov qword ptr [rdi + 8], rdx
a_10d8e5:
    mov dword ptr [rdi + 0x10], 0x3c15bd
a_10d8ec:
    ret
