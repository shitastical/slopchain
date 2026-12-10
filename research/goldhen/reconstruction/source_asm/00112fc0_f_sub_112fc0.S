/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_112fc0, "ax"
    .globl f_sub_112fc0
f_sub_112fc0:
a_112fc0:
    endbr64
a_112fc4:
    movabs rdx, 0x188aa400188a9c
a_112fce:
    mov dword ptr [rdi], 0x205557
a_112fd4:
    mov word ptr [rdi + 4], 0x3beb
a_112fda:
    mov rax, rdi
a_112fdd:
    mov qword ptr [rdi + 8], rdx
a_112fe1:
    mov dword ptr [rdi + 0x10], 0x201ccd
a_112fe8:
    ret
