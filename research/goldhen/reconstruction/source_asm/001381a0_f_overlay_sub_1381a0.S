/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1381a0, "ax"
    .globl f_overlay_sub_1381a0
f_overlay_sub_1381a0:
    .globl a_1381a0
a_1381a0:
    endbr64
a_1381a4:
    push r13
a_1381a6:
    mov r13, rdx
a_1381a9:
    push r12
a_1381ab:
    mov rdx, rcx
a_1381ae:
    push rbp
a_1381af:
    mov ecx, 2
a_1381b4:
    mov rbp, r8
a_1381b7:
    mov r12, r9
a_1381ba:
    call a_11e7be
a_1381bf:
    test rax, rax
a_1381c2:
    .byte 0x74
    .byte (a_1381e6 - . - 1) & 0xff
a_1381c4:
    test r13, r13
a_1381c7:
    .byte 0x74
    .byte (a_1381d9 - . - 1) & 0xff
a_1381c9:
    mov rdx, r12
a_1381cc:
    mov rsi, rbp
a_1381cf:
    mov rdi, r13
a_1381d2:
    pop rbp
a_1381d3:
    pop r12
a_1381d5:
    pop r13
a_1381d7:
    jmp rax
a_1381d9:
    mov rsi, r12
a_1381dc:
    mov rdi, rbp
a_1381df:
    pop rbp
a_1381e0:
    pop r12
a_1381e2:
    pop r13
a_1381e4:
    jmp rax
a_1381e6:
    pop rbp
a_1381e7:
    pop r12
a_1381e9:
    pop r13
a_1381eb:
    ret
