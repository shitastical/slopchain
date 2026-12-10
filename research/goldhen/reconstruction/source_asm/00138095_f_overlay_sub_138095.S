/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_138095, "ax"
    .globl f_overlay_sub_138095
f_overlay_sub_138095:
    .globl a_138095
a_138095:
    endbr64
a_138099:
    test rdi, rdi
a_13809c:
    .byte 0x74
    .byte (a_1380ea - . - 1) & 0xff
a_13809e:
    push rbp
a_13809f:
    mov rax, qword ptr [rdi]
a_1380a2:
    mov rbp, rdi
a_1380a5:
    test rax, rax
a_1380a8:
    .byte 0x74
    .byte (a_1380e6 - . - 1) & 0xff
a_1380aa:
    mov rdi, qword ptr [rax]
a_1380ad:
    test rdi, rdi
a_1380b0:
    .byte 0x74
    .byte (a_1380e6 - . - 1) & 0xff
a_1380b2:
    call qword ptr [rip + d_18a4a0]
a_1380b8:
    test rax, rax
a_1380bb:
    mov rdi, rax
a_1380be:
    .byte 0x74
    .byte (a_1380e6 - . - 1) & 0xff
a_1380c0:
    call qword ptr [rip + d_18a490]
a_1380c6:
    test rax, rax
a_1380c9:
    mov rsi, rax
a_1380cc:
    .byte 0x74
    .byte (a_1380e6 - . - 1) & 0xff
a_1380ce:
    mov rdi, qword ptr [rip + d_18a9d0]
a_1380d5:
    call qword ptr [rip + d_18a4c8]
a_1380db:
    test rax, rax
a_1380de:
    .byte 0x74
    .byte (a_1380e6 - . - 1) & 0xff
a_1380e0:
    mov rdi, rbp
a_1380e3:
    pop rbp
a_1380e4:
    jmp rax
a_1380e6:
    xor eax, eax
a_1380e8:
    pop rbp
a_1380e9:
    ret
a_1380ea:
    xor eax, eax
a_1380ec:
    ret
