/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_10e52f, "ax"
    .globl f_sub_10e52f
f_sub_10e52f:
a_10e52f:
    endbr64
a_10e533:
    movabs rdx, 0x1754b4001754ac
a_10e53d:
    mov dword ptr [rdi], 0x26f827
a_10e543:
    mov word ptr [rdi + 4], 0x3beb
a_10e549:
    mov rax, rdi
a_10e54c:
    mov qword ptr [rdi + 8], rdx
a_10e550:
    mov dword ptr [rdi + 0x10], 0x28f80d
a_10e557:
    ret
