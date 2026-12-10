/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_129312, "ax"
    .globl f_sub_129312
f_sub_129312:
    .globl a_129312
a_129312:
    endbr64
a_129316:
    push rcx
a_129317:
    call a_1292ba
a_12931c:
    test rax, rax
a_12931f:
    .byte 0x74
    .byte (a_12932f - . - 1) & 0xff
a_129321:
    cmp dword ptr [rax + 0x20], 1
a_129325:
    .byte 0x7e
    .byte (a_12932d - . - 1) & 0xff
a_129327:
    mov rax, qword ptr [rax + 0x10]
a_12932b:
    .byte 0xeb
    .byte (a_12932f - . - 1) & 0xff
a_12932d:
    xor eax, eax
a_12932f:
    pop rdx
a_129330:
    ret
