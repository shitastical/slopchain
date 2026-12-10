/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_12779d, "ax"
    .globl f_machdep_upd
f_machdep_upd:
    .globl a_12779d
a_12779d:
    endbr64
a_1277a1:
    sub rsp, 0x18
a_1277a5:
    xor r8d, r8d
a_1277a8:
    mov qword ptr [rsp + 8], 4
a_1277b1:
    lea rdx, [rsp + 8]
a_1277b6:
    lea rsi, [rsp + 4]
a_1277bb:
    xor ecx, ecx
a_1277bd:
    lea rdi, [rip + d_188c7b]
a_1277c4:
    call qword ptr [rip + d_18a910]
a_1277ca:
    mov eax, dword ptr [rsp + 4]
a_1277ce:
    add rsp, 0x18
a_1277d2:
    ret
