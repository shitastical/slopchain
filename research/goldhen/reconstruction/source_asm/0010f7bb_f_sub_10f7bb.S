/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_10f7bb, "ax"
    .globl f_sub_10f7bb
f_sub_10f7bb:
a_10f7bb:
    endbr64
a_10f7bf:
    movabs rdx, 0x1b4c40001b4bc
a_10f7c9:
    mov dword ptr [rdi], 0x430bc7
a_10f7cf:
    mov word ptr [rdi + 4], 0x3beb
a_10f7d5:
    mov rax, rdi
a_10f7d8:
    mov qword ptr [rdi + 8], rdx
a_10f7dc:
    mov dword ptr [rdi + 0x10], 0x25e1cd
a_10f7e3:
    ret
