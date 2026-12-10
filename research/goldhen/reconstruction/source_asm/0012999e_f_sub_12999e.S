/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_12999e, "ax"
    .globl f_sub_12999e
f_sub_12999e:
    .globl a_12999e
a_12999e:
    test rdi, rdi
a_1299a1:
    .byte 0x74
    .byte (a_129a17 - . - 1) & 0xff
a_1299a3:
    push rbp
a_1299a4:
    push rbx
a_1299a5:
    mov rbp, rdi
a_1299a8:
    push rdx
a_1299a9:
    mov rdi, qword ptr [rdi]
a_1299ac:
    call a_129788
a_1299b1:
    mov rdi, qword ptr [rbp + 8]
a_1299b5:
    test rdi, rdi
a_1299b8:
    .byte 0x74
    .byte (a_1299bf - . - 1) & 0xff
a_1299ba:
    call a_129788
a_1299bf:
    mov rbx, qword ptr [rbp + 0x10]
a_1299c3:
    test rbx, rbx
a_1299c6:
    .byte 0x74
    .byte (a_1299e5 - . - 1) & 0xff
a_1299c8:
    mov rdi, qword ptr [rbx]
a_1299cb:
    test rdi, rdi
a_1299ce:
    .byte 0x74
    .byte (a_1299db - . - 1) & 0xff
a_1299d0:
    call a_1298cf
a_1299d5:
    add rbx, 8
a_1299d9:
    .byte 0xeb
    .byte (a_1299c8 - . - 1) & 0xff
a_1299db:
    mov rdi, qword ptr [rbp + 0x10]
a_1299df:
    call qword ptr [rip + d_18a690]
a_1299e5:
    mov rbx, qword ptr [rbp + 0x18]
a_1299e9:
    test rbx, rbx
a_1299ec:
    .byte 0x74
    .byte (a_129a0b - . - 1) & 0xff
a_1299ee:
    mov rdi, qword ptr [rbx]
a_1299f1:
    test rdi, rdi
a_1299f4:
    .byte 0x74
    .byte (a_129a01 - . - 1) & 0xff
a_1299f6:
    .byte 0xe8
    .long a_12999e - . - 4
a_1299fb:
    add rbx, 8
a_1299ff:
    .byte 0xeb
    .byte (a_1299ee - . - 1) & 0xff
a_129a01:
    mov rdi, qword ptr [rbp + 0x18]
a_129a05:
    call qword ptr [rip + d_18a690]
a_129a0b:
    pop rax
a_129a0c:
    mov rdi, rbp
a_129a0f:
    pop rbx
a_129a10:
    pop rbp
a_129a11:
    jmp qword ptr [rip + d_18a690]
a_129a17:
    ret
