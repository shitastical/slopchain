/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11a7b6, "ax"
    .globl f_config_ini
f_config_ini:
    .globl a_11a7b6
a_11a7b6:
    endbr64
a_11a7ba:
    mov r8, rdi
a_11a7bd:
    lea rcx, [rip + d_1858d8]
a_11a7c4:
    mov rdi, rsi
a_11a7c7:
    lea rdx, [rip + d_184fc6]
a_11a7ce:
    mov esi, 0x100
a_11a7d3:
    xor eax, eax
a_11a7d5:
    jmp qword ptr [rip + d_18a668]
