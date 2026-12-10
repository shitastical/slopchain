/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1157ee, "ax"
    .globl f_sub_1157ee
f_sub_1157ee:
    .globl a_1157ee
a_1157ee:
    endbr64
a_1157f2:
    push r12
a_1157f4:
    xor r12d, r12d
a_1157f7:
    cmp byte ptr [rip + d_18a2a2], 0
a_1157fe:
    .byte 0x75
    .byte (a_11583c - . - 1) & 0xff
a_115800:
    mov dl, byte ptr [rip + d_18a2a1]
a_115806:
    cmp dl, 1
a_115809:
    .byte 0x76
    .byte (a_11583c - . - 1) & 0xff
a_11580b:
    mov cl, byte ptr [rip + d_18a2a0]
a_115811:
    test cl, cl
a_115813:
    lea eax, [rcx - 1]
a_115816:
    .byte 0x75
    .byte (a_11581b - . - 1) & 0xff
a_115818:
    lea eax, [rdx - 1]
a_11581b:
    mov byte ptr [rip + d_18a2a0], al
a_115821:
    call a_114d8a
a_115826:
    mov r12b, byte ptr [rip + d_18aa64]
a_11582d:
    test r12b, r12b
a_115830:
    .byte 0x74
    .byte (a_115839 - . - 1) & 0xff
a_115832:
    call a_1157c4
a_115837:
    .byte 0xeb
    .byte (a_11583c - . - 1) & 0xff
a_115839:
    mov r12b, 1
a_11583c:
    mov eax, r12d
a_11583f:
    pop r12
a_115841:
    ret
