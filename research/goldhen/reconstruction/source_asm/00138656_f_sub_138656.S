/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_138656, "ax"
    .globl f_sub_138656
f_sub_138656:
    .globl a_138656
a_138656:
    endbr64
a_13865a:
    test rdi, rdi
a_13865d:
    mov r8, rdi
a_138660:
    mov rcx, rdx
a_138663:
    .byte 0x74
    .byte (a_138680 - . - 1) & 0xff
a_138665:
    mov rax, qword ptr [rdi]
a_138668:
    test rax, rax
a_13866b:
    .byte 0x74
    .byte (a_138680 - . - 1) & 0xff
a_13866d:
    mov rdi, qword ptr [rax]
a_138670:
    test rdi, rdi
a_138673:
    .byte 0x74
    .byte (a_138680 - . - 1) & 0xff
a_138675:
    mov rdx, rsi
a_138678:
    mov rsi, r8
a_13867b:
    jmp a_1385f1
a_138680:
    ret
