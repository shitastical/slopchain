/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11e7be, "ax"
    .globl f_overlay_sub_11e7be
f_overlay_sub_11e7be:
    .globl a_11e7be
a_11e7be:
    endbr64
a_11e7c2:
    test rsi, rsi
a_11e7c5:
    mov rdi, rsi
a_11e7c8:
    .byte 0x74
    .byte (a_11e803 - . - 1) & 0xff
a_11e7ca:
    push rbp
a_11e7cb:
    mov rsi, rdx
a_11e7ce:
    mov edx, ecx
a_11e7d0:
    call qword ptr [rip + d_18a430]
a_11e7d6:
    test rax, rax
a_11e7d9:
    mov rbp, rax
a_11e7dc:
    .byte 0x75
    .byte (a_11e7e2 - . - 1) & 0xff
a_11e7de:
    xor eax, eax
a_11e7e0:
    .byte 0xeb
    .byte (a_11e801 - . - 1) & 0xff
a_11e7e2:
    mov rdi, qword ptr [rip + d_18a9d0]
a_11e7e9:
    mov rsi, rax
a_11e7ec:
    call qword ptr [rip + d_18a4c8]
a_11e7f2:
    test rax, rax
a_11e7f5:
    .byte 0x75
    .byte (a_11e801 - . - 1) & 0xff
a_11e7f7:
    mov rdi, rbp
a_11e7fa:
    pop rbp
a_11e7fb:
    jmp qword ptr [rip + d_18a4c0]
a_11e801:
    pop rbp
a_11e802:
    ret
a_11e803:
    xor eax, eax
a_11e805:
    ret
