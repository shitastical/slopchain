/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_135123, "ax"
    .globl f_sub_135123
f_sub_135123:
    .globl a_135123
a_135123:
    endbr64
a_135127:
    test rdi, rdi
a_13512a:
    .byte 0x74
    .byte (a_13514d - . - 1) & 0xff
a_13512c:
    cmp qword ptr [rdi + 0x68], 0
a_135131:
    .byte 0x74
    .byte (a_13513f - . - 1) & 0xff
a_135133:
    test rdx, rdx
a_135136:
    .byte 0x74
    .byte (a_13513f - . - 1) & 0xff
a_135138:
    cmp qword ptr [rdi + 0x48], 0
a_13513d:
    .byte 0x75
    .byte (a_135148 - . - 1) & 0xff
a_13513f:
    mov dword ptr [rdi + 0x1c], 0x18
a_135146:
    .byte 0xeb
    .byte (a_13514d - . - 1) & 0xff
a_135148:
    jmp a_134c41
a_13514d:
    xor eax, eax
a_13514f:
    ret
