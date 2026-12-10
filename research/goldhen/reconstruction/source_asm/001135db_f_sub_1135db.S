/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1135db, "ax"
    .globl f_sub_1135db
f_sub_1135db:
a_1135db:
    endbr64
a_1135df:
    movabs rdx, 0x188aa400188a9c
a_1135e9:
    mov dword ptr [rdi], 0x205557
a_1135ef:
    mov word ptr [rdi + 4], 0x3beb
a_1135f5:
    mov rax, rdi
a_1135f8:
    mov qword ptr [rdi + 8], rdx
a_1135fc:
    mov dword ptr [rdi + 0x10], 0x201ccd
a_113603:
    ret
