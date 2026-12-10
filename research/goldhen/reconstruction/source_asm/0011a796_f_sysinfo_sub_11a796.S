/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11a796, "ax"
    .globl f_sysinfo_sub_11a796
f_sysinfo_sub_11a796:
    .globl a_11a796
a_11a796:
    endbr64
a_11a79a:
    push rdx
a_11a79b:
    cmp byte ptr [rip + d_18aa78], 0
a_11a7a2:
    .byte 0x74
    .byte (a_11a7ab - . - 1) & 0xff
a_11a7a4:
    call a_11a718
a_11a7a9:
    .byte 0xeb
    .byte (a_11a7b0 - . - 1) & 0xff
a_11a7ab:
    call a_11a38c
a_11a7b0:
    pop rax
a_11a7b1:
    jmp a_121f44
