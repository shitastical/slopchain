/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_106f9d, "ax"
    .globl f_sub_106f9d
f_sub_106f9d:
a_106f9d:
    endbr64
a_106fa1:
    movabs rdx, 0x33b1140033b10c
a_106fab:
    mov dword ptr [rdi], 0xc51d7
a_106fb1:
    mov word ptr [rdi + 4], 0x3beb
a_106fb7:
    mov rax, rdi
a_106fba:
    mov qword ptr [rdi + 8], rdx
a_106fbe:
    mov dword ptr [rdi + 0x10], 0x472d2d
a_106fc5:
    ret
