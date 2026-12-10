/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_191ec4, "ax"
    .globl f_sub_191ec4
f_sub_191ec4:
    .globl a_191ec4
a_191ec4:
    endbr64
a_191ec8:
    mov ecx, dword ptr [rip + 0x1fa6]
a_191ece:
    test ecx, ecx
a_191ed0:
    .byte 0x75, 0x02  # a_191ed4
a_191ed2:
    ret
