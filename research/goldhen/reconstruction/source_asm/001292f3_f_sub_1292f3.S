/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1292f3, "ax"
    .globl f_sub_1292f3
f_sub_1292f3:
    .globl a_1292f3
a_1292f3:
    endbr64
a_1292f7:
    push rcx
a_1292f8:
    call a_1292ba
a_1292fd:
    test rax, rax
a_129300:
    .byte 0x74
    .byte (a_129310 - . - 1) & 0xff
a_129302:
    cmp dword ptr [rax + 0x20], 2
a_129306:
    .byte 0x75
    .byte (a_12930e - . - 1) & 0xff
a_129308:
    mov rax, qword ptr [rax + 0x10]
a_12930c:
    .byte 0xeb
    .byte (a_129310 - . - 1) & 0xff
a_12930e:
    xor eax, eax
a_129310:
    pop rdx
a_129311:
    ret
