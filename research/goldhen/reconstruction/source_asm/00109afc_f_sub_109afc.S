/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_109afc, "ax"
    .globl f_sub_109afc
f_sub_109afc:
a_109afc:
    endbr64
a_109b00:
    movabs rdx, 0x465ab400465aac
a_109b0a:
    mov dword ptr [rdi], 0x2e04c7
a_109b10:
    mov word ptr [rdi + 4], 0x3beb
a_109b16:
    mov rax, rdi
a_109b19:
    mov qword ptr [rdi + 8], rdx
a_109b1d:
    mov dword ptr [rdi + 0x10], 0x2bd48d
a_109b24:
    ret
