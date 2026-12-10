/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_115842, "ax"
    .globl f_sub_115842
f_sub_115842:
    .globl a_115842
a_115842:
    endbr64
a_115846:
    mov dl, byte ptr [rip + d_18a2a2]
a_11584c:
    push r12
a_11584e:
    xor r12d, r12d
a_115851:
    test dl, dl
a_115853:
    .byte 0x75
    .byte (a_115893 - . - 1) & 0xff
a_115855:
    movzx eax, byte ptr [rip + d_18a2a1]
a_11585c:
    cmp al, 1
a_11585e:
    .byte 0x76
    .byte (a_115893 - . - 1) & 0xff
a_115860:
    movzx ecx, byte ptr [rip + d_18a2a0]
a_115867:
    mov esi, ecx
a_115869:
    inc ecx
a_11586b:
    cmp ecx, eax
a_11586d:
    .byte 0x7d
    .byte (a_115872 - . - 1) & 0xff
a_11586f:
    lea edx, [rsi + 1]
a_115872:
    mov byte ptr [rip + d_18a2a0], dl
a_115878:
    call a_114d8a
a_11587d:
    mov r12b, byte ptr [rip + d_18aa64]
a_115884:
    test r12b, r12b
a_115887:
    .byte 0x74
    .byte (a_115890 - . - 1) & 0xff
a_115889:
    call a_1157c4
a_11588e:
    .byte 0xeb
    .byte (a_115893 - . - 1) & 0xff
a_115890:
    mov r12b, 1
a_115893:
    mov eax, r12d
a_115896:
    pop r12
a_115898:
    ret
