/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_10ada4, "ax"
    .globl f_sub_10ada4
f_sub_10ada4:
a_10ada4:
    endbr64
a_10ada8:
    movabs rdx, 0x465b2400465b1c
a_10adb2:
    mov dword ptr [rdi], 0x2e0537
a_10adb8:
    mov word ptr [rdi + 4], 0x3beb
a_10adbe:
    mov rax, rdi
a_10adc1:
    mov qword ptr [rdi + 8], rdx
a_10adc5:
    mov dword ptr [rdi + 0x10], 0x2bd4fd
a_10adcc:
    ret
