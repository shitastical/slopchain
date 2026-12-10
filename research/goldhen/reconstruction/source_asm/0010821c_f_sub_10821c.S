/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_10821c, "ax"
    .globl f_sub_10821c
f_sub_10821c:
a_10821c:
    endbr64
a_108220:
    movabs rdx, 0x428a3400428a2c
a_10822a:
    mov dword ptr [rdi], 0x450f67
a_108230:
    mov word ptr [rdi + 4], 0x3beb
a_108236:
    mov rax, rdi
a_108239:
    mov qword ptr [rdi + 8], rdx
a_10823d:
    mov dword ptr [rdi + 0x10], 0xd737d
a_108244:
    ret
