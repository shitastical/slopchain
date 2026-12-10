/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_10b3dc, "ax"
    .globl f_sub_10b3dc
f_sub_10b3dc:
a_10b3dc:
    endbr64
a_10b3e0:
    movabs rdx, 0x465f6400465f5c
a_10b3ea:
    mov dword ptr [rdi], 0x2e0547
a_10b3f0:
    mov word ptr [rdi + 4], 0x3beb
a_10b3f6:
    mov rax, rdi
a_10b3f9:
    mov qword ptr [rdi + 8], rdx
a_10b3fd:
    mov dword ptr [rdi + 0x10], 0x2bd50d
a_10b404:
    ret
