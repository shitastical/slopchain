/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_10ba14, "ax"
    .globl f_sub_10ba14
f_sub_10ba14:
a_10ba14:
    endbr64
a_10ba18:
    movabs rdx, 0x4663640046635c
a_10ba22:
    mov dword ptr [rdi], 0x2e05f7
a_10ba28:
    mov word ptr [rdi + 4], 0x3beb
a_10ba2e:
    mov rax, rdi
a_10ba31:
    mov qword ptr [rdi + 8], rdx
a_10ba35:
    mov dword ptr [rdi + 0x10], 0x2bd5ad
a_10ba3c:
    ret
