/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1110b3, "ax"
    .globl f_sub_1110b3
f_sub_1110b3:
a_1110b3:
    endbr64
a_1110b7:
    movabs rdx, 0x219a7400219a6c
a_1110c1:
    mov dword ptr [rdi], 0x15d657
a_1110c7:
    mov word ptr [rdi + 4], 0x3beb
a_1110cd:
    mov rax, rdi
a_1110d0:
    mov qword ptr [rdi + 8], rdx
a_1110d4:
    mov dword ptr [rdi + 0x10], 0x3a40fd
a_1110db:
    ret
