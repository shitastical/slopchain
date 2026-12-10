/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_10a76c, "ax"
    .globl f_sub_10a76c
f_sub_10a76c:
a_10a76c:
    endbr64
a_10a770:
    movabs rdx, 0x465b1400465b0c
a_10a77a:
    mov dword ptr [rdi], 0x2e0527
a_10a780:
    mov word ptr [rdi + 4], 0x3beb
a_10a786:
    mov rax, rdi
a_10a789:
    mov qword ptr [rdi + 8], rdx
a_10a78d:
    mov dword ptr [rdi + 0x10], 0x2bd4ed
a_10a794:
    ret
