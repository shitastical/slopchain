/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_138534, "ax"
    .globl f_overlay_sub_138534
f_overlay_sub_138534:
    .globl a_138534
a_138534:
    endbr64
a_138538:
    test rdi, rdi
a_13853b:
    mov r8, rdi
a_13853e:
    mov rcx, rdx
a_138541:
    .byte 0x74
    .byte (a_13855e - . - 1) & 0xff
a_138543:
    mov rax, qword ptr [rdi]
a_138546:
    test rax, rax
a_138549:
    .byte 0x74
    .byte (a_13855e - . - 1) & 0xff
a_13854b:
    mov rdi, qword ptr [rax]
a_13854e:
    test rdi, rdi
a_138551:
    .byte 0x74
    .byte (a_13855e - . - 1) & 0xff
a_138553:
    mov rdx, rsi
a_138556:
    mov rsi, r8
a_138559:
    jmp a_1381ec
a_13855e:
    ret
