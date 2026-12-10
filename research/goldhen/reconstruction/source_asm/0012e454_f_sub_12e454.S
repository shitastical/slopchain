/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_12e454, "ax"
    .globl f_sub_12e454
f_sub_12e454:
    .globl a_12e454
a_12e454:
    endbr64
a_12e458:
    sub rsp, 0x18
a_12e45c:
    mov r9d, ecx
a_12e45f:
    mov qword ptr [rsp + 8], rdx
a_12e464:
    xor r8d, r8d
a_12e467:
    lea rdx, [rsp + 8]
a_12e46c:
    xor ecx, ecx
a_12e46e:
    call a_12d93f
a_12e473:
    add rsp, 0x18
a_12e477:
    ret
