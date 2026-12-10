/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_127b12, "ax"
    .globl f_config_sub_127b12
f_config_sub_127b12:
    .globl a_127b12
a_127b12:
    endbr64
a_127b16:
    xor esi, esi
a_127b18:
    mov edx, 0x1ff
a_127b1d:
    push rcx
a_127b1e:
    call qword ptr [rip + d_18a8b8]
a_127b24:
    mov edi, eax
a_127b26:
    xor eax, eax
a_127b28:
    test edi, edi
a_127b2a:
    .byte 0x78
    .byte (a_127b37 - . - 1) & 0xff
a_127b2c:
    call qword ptr [rip + d_18a8a0]
a_127b32:
    mov eax, 1
a_127b37:
    pop rdx
a_127b38:
    ret
