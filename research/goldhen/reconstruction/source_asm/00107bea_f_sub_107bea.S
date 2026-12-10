/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_107bea, "ax"
    .globl f_sub_107bea
f_sub_107bea:
a_107bea:
    endbr64
a_107bee:
    movabs rdx, 0x428a3400428a2c
a_107bf8:
    mov dword ptr [rdi], 0x450f67
a_107bfe:
    mov word ptr [rdi + 4], 0x3beb
a_107c04:
    mov rax, rdi
a_107c07:
    mov qword ptr [rdi + 8], rdx
a_107c0b:
    mov dword ptr [rdi + 0x10], 0xd737d
a_107c12:
    ret
