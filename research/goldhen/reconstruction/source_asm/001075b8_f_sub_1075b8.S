/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1075b8, "ax"
    .globl f_sub_1075b8
f_sub_1075b8:
a_1075b8:
    endbr64
a_1075bc:
    movabs rdx, 0x33b1140033b10c
a_1075c6:
    mov dword ptr [rdi], 0xc51d7
a_1075cc:
    mov word ptr [rdi + 4], 0x3beb
a_1075d2:
    mov rax, rdi
a_1075d5:
    mov qword ptr [rdi + 8], rdx
a_1075d9:
    mov dword ptr [rdi + 0x10], 0x472d2d
a_1075e0:
    ret
