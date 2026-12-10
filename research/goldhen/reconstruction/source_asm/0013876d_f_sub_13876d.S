/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_13876d, "ax"
    .globl f_sub_13876d
f_sub_13876d:
    .globl a_13876d
a_13876d:
    endbr64
a_138771:
    test rdi, rdi
a_138774:
    mov r8, rdi
a_138777:
    mov ecx, edx
a_138779:
    .byte 0x74
    .byte (a_138796 - . - 1) & 0xff
a_13877b:
    mov rax, qword ptr [rdi]
a_13877e:
    test rax, rax
a_138781:
    .byte 0x74
    .byte (a_138796 - . - 1) & 0xff
a_138783:
    mov rdi, qword ptr [rax]
a_138786:
    test rdi, rdi
a_138789:
    .byte 0x74
    .byte (a_138796 - . - 1) & 0xff
a_13878b:
    mov rdx, rsi
a_13878e:
    mov rsi, r8
a_138791:
    jmp a_13870b
a_138796:
    ret
