/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_100384, "ax"
    .globl f_sub_100384
f_sub_100384:
    .globl a_100384
a_100384:
    xor eax, eax
a_100386:
    test rdi, rdi
a_100389:
    .byte 0x74
    .byte (a_1003a0 - . - 1) & 0xff
a_10038b:
    mov rax, qword ptr [rip + 0x9c3c6]
a_100392:
    mov rax, qword ptr [rax]
a_100395:
    test rax, rax
a_100398:
    .byte 0x74
    .byte (a_1003a0 - . - 1) & 0xff
a_10039a:
    cmp qword ptr [rax + 0x20], rdi
a_10039e:
    .byte 0x75
    .byte (a_100392 - . - 1) & 0xff
a_1003a0:
    ret
