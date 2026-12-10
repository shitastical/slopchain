/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_10eb73, "ax"
    .globl f_sub_10eb73
f_sub_10eb73:
a_10eb73:
    endbr64
a_10eb77:
    movabs rdx, 0x1754b4001754ac
a_10eb81:
    mov dword ptr [rdi], 0x26f827
a_10eb87:
    mov word ptr [rdi + 4], 0x3beb
a_10eb8d:
    mov rax, rdi
a_10eb90:
    mov qword ptr [rdi + 8], rdx
a_10eb94:
    mov dword ptr [rdi + 0x10], 0x28f80d
a_10eb9b:
    ret
