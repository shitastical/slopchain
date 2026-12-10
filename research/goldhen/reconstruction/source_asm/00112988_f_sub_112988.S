/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_112988, "ax"
    .globl f_sub_112988
f_sub_112988:
a_112988:
    endbr64
a_11298c:
    movabs rdx, 0x188aa400188a9c
a_112996:
    mov dword ptr [rdi], 0x205557
a_11299c:
    mov word ptr [rdi + 4], 0x3beb
a_1129a2:
    mov rax, rdi
a_1129a5:
    mov qword ptr [rdi + 8], rdx
a_1129a9:
    mov dword ptr [rdi + 0x10], 0x201ccd
a_1129b0:
    ret
