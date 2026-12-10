/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_108854, "ax"
    .globl f_sub_108854
f_sub_108854:
a_108854:
    endbr64
a_108858:
    movabs rdx, 0x245ee400245edc
a_108862:
    mov dword ptr [rdi], 0x2fccb7
a_108868:
    mov word ptr [rdi + 4], 0x3beb
a_10886e:
    mov rax, rdi
a_108871:
    mov qword ptr [rdi + 8], rdx
a_108875:
    mov dword ptr [rdi + 0x10], 0x2dddfd
a_10887c:
    ret
