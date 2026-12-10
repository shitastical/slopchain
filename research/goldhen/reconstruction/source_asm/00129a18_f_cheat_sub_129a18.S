/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_129a18, "ax"
    .globl f_cheat_sub_129a18
f_cheat_sub_129a18:
    .globl a_129a18
a_129a18:
    endbr64
a_129a1c:
    push rbp
a_129a1d:
    push rbx
a_129a1e:
    mov rbp, rdi
a_129a21:
    push rdx
a_129a22:
    mov rdi, qword ptr [rdi + 0x10]
a_129a26:
    mov ebx, esi
a_129a28:
    call a_12999e
a_129a2d:
    test bl, bl
a_129a2f:
    .byte 0x74
    .byte (a_129a3b - . - 1) & 0xff
a_129a31:
    mov rdi, qword ptr [rbp]
a_129a35:
    call qword ptr [rip + d_18a690]
a_129a3b:
    pop rax
a_129a3c:
    mov rdi, rbp
a_129a3f:
    pop rbx
a_129a40:
    pop rbp
a_129a41:
    jmp qword ptr [rip + d_18a690]
