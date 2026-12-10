/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_113604, "ax"
    .globl f_install_sub_113604
f_install_sub_113604:
    .globl a_113604
a_113604:
    endbr64
a_113608:
    mov ecx, 0xc0000082
a_11360d:
    rdmsr
a_11360f:
    shl rdx, 0x20
a_113613:
    mov eax, eax
a_113615:
    or rdx, rax
a_113618:
    lea rax, [rdx - 0x1c0]
a_11361f:
    ret
