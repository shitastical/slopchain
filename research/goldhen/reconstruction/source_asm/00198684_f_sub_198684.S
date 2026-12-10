/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_198684, "ax"
    .globl f_sub_198684
f_sub_198684:
    .globl a_198684
a_198684:
    endbr64
a_198688:
    push rbx
a_198689:
    mov rbx, rdi
a_19868c:
    sub rsp, 0x10
a_198690:
    call qword ptr [rip + 0xc96]
a_198696:
    test rbx, rbx
a_198699:
    .byte 0x74
    .byte (a_1986b9 - . - 1) & 0xff
a_19869b:
    mov rdx, rax
a_19869e:
    lea rdi, [rbx + rax]
a_1986a2:
    .byte 0x66, 0x90
a_1986a4:
    movzx ecx, byte ptr [rsp + 0xf]
a_1986a9:
    inc rdx
a_1986ac:
    movzx ecx, byte ptr [rdx - 1]
a_1986b0:
    cmp rdi, rdx
a_1986b3:
    mov byte ptr [rsp + 0xf], cl
a_1986b7:
    .byte 0x75
    .byte (a_1986a4 - . - 1) & 0xff
a_1986b9:
    add rsp, 0x10
a_1986bd:
    pop rbx
a_1986be:
    ret
