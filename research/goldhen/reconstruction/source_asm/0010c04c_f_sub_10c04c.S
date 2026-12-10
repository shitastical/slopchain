/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_10c04c, "ax"
    .globl f_sub_10c04c
f_sub_10c04c:
a_10c04c:
    endbr64
a_10c050:
    movabs rdx, 0x4666140046660c
a_10c05a:
    mov dword ptr [rdi], 0x2e08a7
a_10c060:
    mov word ptr [rdi + 4], 0x3beb
a_10c066:
    mov rax, rdi
a_10c069:
    mov qword ptr [rdi + 8], rdx
a_10c06d:
    mov dword ptr [rdi + 0x10], 0x2bd85d
a_10c074:
    ret
