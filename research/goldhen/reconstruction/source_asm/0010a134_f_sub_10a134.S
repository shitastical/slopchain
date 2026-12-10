/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_10a134, "ax"
    .globl f_sub_10a134
f_sub_10a134:
a_10a134:
    endbr64
a_10a138:
    movabs rdx, 0x465af400465aec
a_10a142:
    mov dword ptr [rdi], 0x2e0507
a_10a148:
    mov word ptr [rdi + 4], 0x3beb
a_10a14e:
    mov rax, rdi
a_10a151:
    mov qword ptr [rdi + 8], rdx
a_10a155:
    mov dword ptr [rdi + 0x10], 0x2bd4cd
a_10a15c:
    ret
