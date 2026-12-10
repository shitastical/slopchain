/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_138475, "ax"
    .globl f_overlay_sub_138475
f_overlay_sub_138475:
    .globl a_138475
a_138475:
    endbr64
a_138479:
    xor eax, eax
a_13847b:
    test rdi, rdi
a_13847e:
    .byte 0x74
    .byte (a_1384c2 - . - 1) & 0xff
a_138480:
    push rbp
a_138481:
    mov rbp, rdi
a_138484:
    sub rsp, 0x10
a_138488:
    mov rax, qword ptr [rdi]
a_13848b:
    test rax, rax
a_13848e:
    .byte 0x74
    .byte (a_1384bc - . - 1) & 0xff
a_138490:
    mov rax, qword ptr [rax]
a_138493:
    test rax, rax
a_138496:
    .byte 0x74
    .byte (a_1384bc - . - 1) & 0xff
a_138498:
    mov rdi, rax
a_13849b:
    call qword ptr [rip + d_18a498]
a_1384a1:
    test rax, rax
a_1384a4:
    .byte 0x74
    .byte (a_1384bc - . - 1) & 0xff
a_1384a6:
    mov rsi, rax
a_1384a9:
    lea rdx, [rsp + 8]
a_1384ae:
    mov rdi, rbp
a_1384b1:
    call qword ptr [rip + d_18a408]
a_1384b7:
    mov rax, qword ptr [rsp + 8]
a_1384bc:
    add rsp, 0x10
a_1384c0:
    pop rbp
a_1384c1:
    ret
a_1384c2:
    ret
