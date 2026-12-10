/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_110a75, "ax"
    .globl f_sub_110a75
f_sub_110a75:
a_110a75:
    endbr64
a_110a79:
    movabs rdx, 0x219a7400219a6c
a_110a83:
    mov dword ptr [rdi], 0x15d657
a_110a89:
    mov word ptr [rdi + 4], 0x3beb
a_110a8f:
    mov rax, rdi
a_110a92:
    mov qword ptr [rdi + 8], rdx
a_110a96:
    mov dword ptr [rdi + 0x10], 0x3a40fd
a_110a9d:
    ret
