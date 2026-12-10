/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_10f19a, "ax"
    .globl f_sub_10f19a
f_sub_10f19a:
a_10f19a:
    endbr64
a_10f19e:
    movabs rdx, 0x1754b4001754ac
a_10f1a8:
    mov dword ptr [rdi], 0x26f827
a_10f1ae:
    mov word ptr [rdi + 4], 0x3beb
a_10f1b4:
    mov rax, rdi
a_10f1b7:
    mov qword ptr [rdi + 8], rdx
a_10f1bb:
    mov dword ptr [rdi + 0x10], 0x28f80d
a_10f1c2:
    ret
