/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_10deeb, "ax"
    .globl f_sub_10deeb
f_sub_10deeb:
a_10deeb:
    endbr64
a_10deef:
    movabs rdx, 0x1171c6001171be
a_10def9:
    mov dword ptr [rdi], 0xbc817
a_10deff:
    mov word ptr [rdi + 4], 0x3beb
a_10df05:
    mov rax, rdi
a_10df08:
    mov qword ptr [rdi + 8], rdx
a_10df0c:
    mov dword ptr [rdi + 0x10], 0x2f04d
a_10df13:
    ret
