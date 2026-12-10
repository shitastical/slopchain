/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_112350, "ax"
    .globl f_sub_112350
f_sub_112350:
a_112350:
    endbr64
a_112354:
    movabs rdx, 0x37a1440037a13c
a_11235e:
    mov dword ptr [rdi], 0xb7ac7
a_112364:
    mov word ptr [rdi + 4], 0x3beb
a_11236a:
    mov rax, rdi
a_11236d:
    mov qword ptr [rdi + 8], rdx
a_112371:
    mov dword ptr [rdi + 0x10], 0x27113d
a_112378:
    ret
