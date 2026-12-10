/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_100e48, "ax"
    .globl f_sub_100e48
f_sub_100e48:
a_100e48:
    test rdi, rdi
a_100e4b:
    mov rdx, qword ptr [rip + 0x9b906]
a_100e52:
    mov rax, rdi
a_100e55:
    .byte 0x74
    .byte (a_100e6e - . - 1) & 0xff
a_100e57:
    mov rdx, qword ptr [rdx]
a_100e5a:
    test rdx, rdx
a_100e5d:
    .byte 0x74
    .byte (a_100e6b - . - 1) & 0xff
a_100e5f:
    cmp rax, qword ptr [rdx + 0x20]
a_100e63:
    .byte 0x75
    .byte (a_100e57 - . - 1) & 0xff
a_100e65:
    mov rax, qword ptr [rdx + 0x10]
a_100e69:
    .byte 0xeb
    .byte (a_100e6e - . - 1) & 0xff
a_100e6b:
    xor eax, eax
a_100e6d:
    ret
a_100e6e:
    ret
