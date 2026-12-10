/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_13839c, "ax"
    .globl f_sub_13839c
f_sub_13839c:
    .globl a_13839c
a_13839c:
    endbr64
a_1383a0:
    push r12
a_1383a2:
    push rbp
a_1383a3:
    mov r12, rdx
a_1383a6:
    push r9
a_1383a8:
    mov rdx, rcx
a_1383ab:
    mov ecx, 1
a_1383b0:
    mov rbp, r8
a_1383b3:
    call a_11e7be
a_1383b8:
    test rax, rax
a_1383bb:
    .byte 0x74
    .byte (a_1383d7 - . - 1) & 0xff
a_1383bd:
    test r12, r12
a_1383c0:
    .byte 0x74
    .byte (a_1383ce - . - 1) & 0xff
a_1383c2:
    pop rcx
a_1383c3:
    mov rsi, rbp
a_1383c6:
    mov rdi, r12
a_1383c9:
    pop rbp
a_1383ca:
    pop r12
a_1383cc:
    jmp rax
a_1383ce:
    pop rdx
a_1383cf:
    mov rdi, rbp
a_1383d2:
    pop rbp
a_1383d3:
    pop r12
a_1383d5:
    jmp rax
a_1383d7:
    pop rax
a_1383d8:
    pop rbp
a_1383d9:
    pop r12
a_1383db:
    ret
