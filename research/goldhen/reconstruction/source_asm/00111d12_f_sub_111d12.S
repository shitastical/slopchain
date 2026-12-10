/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_111d12, "ax"
    .globl f_sub_111d12
f_sub_111d12:
a_111d12:
    endbr64
a_111d16:
    movabs rdx, 0x37a1440037a13c
a_111d20:
    mov dword ptr [rdi], 0xb7ac7
a_111d26:
    mov word ptr [rdi + 4], 0x3beb
a_111d2c:
    mov rax, rdi
a_111d2f:
    mov qword ptr [rdi + 8], rdx
a_111d33:
    mov dword ptr [rdi + 0x10], 0x27113d
a_111d3a:
    ret
