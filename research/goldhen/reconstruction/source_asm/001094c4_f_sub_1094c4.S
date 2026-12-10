/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1094c4, "ax"
    .globl f_sub_1094c4
f_sub_1094c4:
a_1094c4:
    endbr64
a_1094c8:
    movabs rdx, 0x4658740046586c
a_1094d2:
    mov dword ptr [rdi], 0x2e0287
a_1094d8:
    mov word ptr [rdi + 4], 0x3beb
a_1094de:
    mov rax, rdi
a_1094e1:
    mov qword ptr [rdi + 8], rdx
a_1094e5:
    mov dword ptr [rdi + 0x10], 0x2bd3ad
a_1094ec:
    ret
