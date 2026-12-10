/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_10cc84, "ax"
    .globl f_sub_10cc84
f_sub_10cc84:
a_10cc84:
    endbr64
a_10cc88:
    movabs rdx, 0xfcd56000fcd48
a_10cc92:
    mov dword ptr [rdi], 0x43612a
a_10cc98:
    mov word ptr [rdi + 4], 0x38eb
a_10cc9e:
    mov rax, rdi
a_10cca1:
    mov qword ptr [rdi + 8], rdx
a_10cca5:
    mov dword ptr [rdi + 0x10], 0x1ea53d
a_10ccac:
    ret
