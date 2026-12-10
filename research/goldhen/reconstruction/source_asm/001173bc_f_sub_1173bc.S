/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1173bc, "ax"
    .globl f_sub_1173bc
f_sub_1173bc:
a_1173bc:
    endbr64
a_1173c0:
    push rbp
a_1173c1:
    mov rsi, rdi
a_1173c4:
    sub rsp, 0x20
a_1173c8:
    mov rbp, rsp
a_1173cb:
    mov rdi, rbp
a_1173ce:
    call a_11ebe8
a_1173d3:
    sub rsp, 0x20
a_1173d7:
    mov rsi, rbp
a_1173da:
    mov rdi, rsp
a_1173dd:
    mov ecx, 8
a_1173e2:
    .byte 0xf3, 0xa5
a_1173e4:
    mov edi, 1
a_1173e9:
    call a_1171a0
a_1173ee:
    add rsp, 0x40
a_1173f2:
    movzx eax, al
a_1173f5:
    pop rbp
a_1173f6:
    ret
