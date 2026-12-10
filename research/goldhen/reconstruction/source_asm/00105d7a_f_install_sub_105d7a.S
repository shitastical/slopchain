/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_105d7a, "ax"
    .globl f_install_sub_105d7a
f_install_sub_105d7a:
    .globl a_105d7a
a_105d7a:
    endbr64
a_105d7e:
    mov byte ptr [rdi], 0xff
a_105d81:
    mov byte ptr [rdi + 1], 0x25
a_105d85:
    mov byte ptr [rdi + 2], 0
a_105d89:
    mov byte ptr [rdi + 3], 0
a_105d8d:
    mov byte ptr [rdi + 4], 0
a_105d91:
    mov byte ptr [rdi + 5], 0
a_105d95:
    mov qword ptr [rdi + 6], rsi
a_105d99:
    ret
