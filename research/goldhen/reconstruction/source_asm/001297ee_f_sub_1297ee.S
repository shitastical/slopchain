/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1297ee, "ax"
    .globl f_sub_1297ee
f_sub_1297ee:
    .globl a_1297ee
a_1297ee:
    push rbx
a_1297ef:
    mov rbx, rdi
a_1297f2:
    mov rdx, qword ptr [rbx]
a_1297f5:
    mov rax, qword ptr [rbx + 8]
a_1297f9:
    movzx edi, byte ptr [rdx + rax]
a_1297fd:
    call qword ptr [rip + d_18a4e0]
a_129803:
    test eax, eax
a_129805:
    .byte 0x74
    .byte (a_12981a - . - 1) & 0xff
a_129807:
    mov rax, qword ptr [rbx + 8]
a_12980b:
    inc rax
a_12980e:
    cmp rax, qword ptr [rbx + 0x10]
a_129812:
    .byte 0x73
    .byte (a_12981a - . - 1) & 0xff
a_129814:
    mov qword ptr [rbx + 8], rax
a_129818:
    .byte 0xeb
    .byte (a_1297f2 - . - 1) & 0xff
a_12981a:
    pop rbx
a_12981b:
    ret
