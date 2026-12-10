/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_115356, "ax"
    .globl f_cheat_what_how_when
f_cheat_what_how_when:
    .globl a_115356
a_115356:
    endbr64
a_11535a:
    test rdi, rdi
a_11535d:
    .byte 0x74
    .byte (a_115387 - . - 1) & 0xff
a_11535f:
    push rbx
a_115360:
    mov rbx, rdi
a_115363:
    mov rdi, qword ptr [rdi + 0x10]
a_115367:
    test rdi, rdi
a_11536a:
    .byte 0x74
    .byte (a_115385 - . - 1) & 0xff
a_11536c:
    lea rsi, [rip + d_184feb]
a_115373:
    call qword ptr [rip + d_18a638]
a_115379:
    test eax, eax
a_11537b:
    .byte 0x75
    .byte (a_115385 - . - 1) & 0xff
a_11537d:
    mov qword ptr [rbx + 0x10], 0
a_115385:
    pop rbx
a_115386:
    ret
a_115387:
    ret
