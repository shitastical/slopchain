/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_10fdf9, "ax"
    .globl f_sub_10fdf9
f_sub_10fdf9:
a_10fdf9:
    endbr64
a_10fdfd:
    movabs rdx, 0x1b4c40001b4bc
a_10fe07:
    mov dword ptr [rdi], 0x430bc7
a_10fe0d:
    mov word ptr [rdi + 4], 0x3beb
a_10fe13:
    mov rax, rdi
a_10fe16:
    mov qword ptr [rdi + 8], rdx
a_10fe1a:
    mov dword ptr [rdi + 0x10], 0x25e1cd
a_10fe21:
    ret
