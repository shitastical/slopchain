/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11a93a, "ax"
    .globl f_sub_11a93a
f_sub_11a93a:
    .globl a_11a93a
a_11a93a:
    endbr64
a_11a93e:
    mov edx, 3
a_11a943:
    lea rsi, [rip + d_18591c]
a_11a94a:
    push rax
a_11a94b:
    call qword ptr [rip + d_18a630]
a_11a951:
    pop rdx
a_11a952:
    test eax, eax
a_11a954:
    setne al
a_11a957:
    ret
