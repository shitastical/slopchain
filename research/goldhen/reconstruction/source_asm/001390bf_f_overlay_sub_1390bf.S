/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1390bf, "ax"
    .globl f_overlay_sub_1390bf
f_overlay_sub_1390bf:
    .globl a_1390bf
a_1390bf:
    endbr64
a_1390c3:
    push r12
a_1390c5:
    push rbp
a_1390c6:
    mov r12, rdx
a_1390c9:
    push r9
a_1390cb:
    mov rdx, rcx
a_1390ce:
    mov ecx, 1
a_1390d3:
    mov rbp, r8
a_1390d6:
    call a_11e7be
a_1390db:
    test rax, rax
a_1390de:
    .byte 0x74
    .byte (a_1390fa - . - 1) & 0xff
a_1390e0:
    test r12, r12
a_1390e3:
    .byte 0x74
    .byte (a_1390f1 - . - 1) & 0xff
a_1390e5:
    pop rcx
a_1390e6:
    mov rsi, rbp
a_1390e9:
    mov rdi, r12
a_1390ec:
    pop rbp
a_1390ed:
    pop r12
a_1390ef:
    jmp rax
a_1390f1:
    pop rdx
a_1390f2:
    mov rdi, rbp
a_1390f5:
    pop rbp
a_1390f6:
    pop r12
a_1390f8:
    jmp rax
a_1390fa:
    pop rax
a_1390fb:
    pop rbp
a_1390fc:
    pop r12
a_1390fe:
    ret
