/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11f5bc, "ax"
    .globl f_sub_11f5bc
f_sub_11f5bc:
    .globl a_11f5bc
a_11f5bc:
    endbr64
a_11f5c0:
    cmp qword ptr [rdi + 8], 0
a_11f5c5:
    .byte 0x74
    .byte (a_11f5ef - . - 1) & 0xff
a_11f5c7:
    push rbx
a_11f5c8:
    mov rbx, rdi
a_11f5cb:
    mov rsi, qword ptr [rdi + 0x10]
a_11f5cf:
    mov edx, 7
a_11f5d4:
    mov rdi, qword ptr [rdi]
a_11f5d7:
    call qword ptr [rip + d_18a900]
a_11f5dd:
    mov rdx, qword ptr [rbx + 0x10]
a_11f5e1:
    mov rsi, qword ptr [rbx + 8]
a_11f5e5:
    mov rdi, qword ptr [rbx]
a_11f5e8:
    pop rbx
a_11f5e9:
    jmp qword ptr [rip + d_18a658]
a_11f5ef:
    ret
