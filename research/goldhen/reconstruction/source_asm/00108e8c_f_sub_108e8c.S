/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_108e8c, "ax"
    .globl f_sub_108e8c
f_sub_108e8c:
a_108e8c:
    endbr64
a_108e90:
    movabs rdx, 0x245f0400245efc
a_108e9a:
    mov dword ptr [rdi], 0x2fccd7
a_108ea0:
    mov word ptr [rdi + 4], 0x3beb
a_108ea6:
    mov rax, rdi
a_108ea9:
    mov qword ptr [rdi + 8], rdx
a_108ead:
    mov dword ptr [rdi + 0x10], 0x2dde1d
a_108eb4:
    ret
