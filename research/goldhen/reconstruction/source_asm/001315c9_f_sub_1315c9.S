/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1315c9, "ax"
    .globl f_sub_1315c9
f_sub_1315c9:
    .globl a_1315c9
a_1315c9:
    endbr64
a_1315cd:
    sub rsp, 0x18
a_1315d1:
    lea r8, [rsp + 0xc]
a_1315d6:
    call a_131239
a_1315db:
    mov r8d, eax
a_1315de:
    or eax, 0xffffffff
a_1315e1:
    test r8d, r8d
a_1315e4:
    .byte 0x74
    .byte (a_1315ea - . - 1) & 0xff
a_1315e6:
    mov eax, dword ptr [rsp + 0xc]
a_1315ea:
    add rsp, 0x18
a_1315ee:
    ret
