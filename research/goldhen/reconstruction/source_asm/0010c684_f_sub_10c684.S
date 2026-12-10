/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_10c684, "ax"
    .globl f_sub_10c684
f_sub_10c684:
a_10c684:
    endbr64
a_10c688:
    movabs rdx, 0x4669f4004669ec
a_10c692:
    mov dword ptr [rdi], 0x2e0c07
a_10c698:
    mov word ptr [rdi + 4], 0x3beb
a_10c69e:
    mov rax, rdi
a_10c6a1:
    mov qword ptr [rdi + 8], rdx
a_10c6a5:
    mov dword ptr [rdi + 0x10], 0x2bdb5d
a_10c6ac:
    ret
