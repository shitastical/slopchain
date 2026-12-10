/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1277d3, "ax"
    .globl f_kern_sdk
f_kern_sdk:
    .globl a_1277d3
a_1277d3:
    endbr64
a_1277d7:
    sub rsp, 0x18
a_1277db:
    xor r8d, r8d
a_1277de:
    mov qword ptr [rsp + 8], 4
a_1277e7:
    lea rdx, [rsp + 8]
a_1277ec:
    lea rsi, [rsp + 4]
a_1277f1:
    xor ecx, ecx
a_1277f3:
    lea rdi, [rip + d_188c8f]
a_1277fa:
    call qword ptr [rip + d_18a910]
a_127800:
    mov eax, dword ptr [rsp + 4]
a_127804:
    add rsp, 0x18
a_127808:
    ret
