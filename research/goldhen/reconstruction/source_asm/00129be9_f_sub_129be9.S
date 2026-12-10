/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_129be9, "ax"
    .globl f_sub_129be9
f_sub_129be9:
    .globl a_129be9
a_129be9:
    endbr64
a_129bed:
    mov rax, rdi
a_129bf0:
    mov rdi, rsi
a_129bf3:
    test rax, rax
a_129bf6:
    .byte 0x74
    .byte (a_129c0c - . - 1) & 0xff
a_129bf8:
    mov rcx, qword ptr [rax + 8]
a_129bfc:
    mov rsi, qword ptr [rax]
a_129bff:
    cmp rdx, rcx
a_129c02:
    cmova rdx, rcx
a_129c06:
    jmp qword ptr [rip + d_18a658]
a_129c0c:
    ret
