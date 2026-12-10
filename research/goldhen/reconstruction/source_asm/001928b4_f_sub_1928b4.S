/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1928b4, "ax"
    .globl f_sub_1928b4
f_sub_1928b4:
    .globl a_1928b4
a_1928b4:
    endbr64
a_1928b8:
    test rdi, rdi
a_1928bb:
    .byte 0x74
    .byte (a_19290e - . - 1) & 0xff
a_1928bd:
    test rsi, rsi
a_1928c0:
    .byte 0x78
    .byte (a_1928e4 - . - 1) & 0xff
a_1928c2:
    test rcx, rcx
a_1928c5:
    .byte 0x78
    .byte (a_1928f4 - . - 1) & 0xff
a_1928c7:
    cmp rsi, rcx
a_1928ca:
    .byte 0x72
    .byte (a_1928f4 - . - 1) & 0xff
a_1928cc:
    test rcx, rcx
a_1928cf:
    .byte 0x74
    .byte (a_1928de - . - 1) & 0xff
a_1928d1:
    add rcx, rdi
a_1928d4:
    mov byte ptr [rdi], dl
a_1928d6:
    inc rdi
a_1928d9:
    cmp rdi, rcx
a_1928dc:
    .byte 0x75
    .byte (a_1928d4 - . - 1) & 0xff
a_1928de:
    xor eax, eax
a_1928e0:
    ret
    .byte 0x0f, 0x1f, 0x00
a_1928e4:
    test rdi, rdi
a_1928e7:
    .byte 0x74
    .byte (a_19290e - . - 1) & 0xff
a_1928e9:
    test rsi, rsi
a_1928ec:
    .byte 0x78
    .byte (a_19290e - . - 1) & 0xff
a_1928ee:
    .byte 0x66, 0x0f, 0x1f, 0x44, 0x00, 0x00
a_1928f4:
    test rsi, rsi
a_1928f7:
    .byte 0x74
    .byte (a_19290e - . - 1) & 0xff
a_1928f9:
    add rsi, rdi
a_1928fc:
    .byte 0x0f, 0x1f, 0x84, 0x00, 0x00, 0x00, 0x00, 0x00
a_192904:
    mov byte ptr [rdi], dl
a_192906:
    inc rdi
a_192909:
    cmp rdi, rsi
a_19290c:
    .byte 0x75
    .byte (a_192904 - . - 1) & 0xff
a_19290e:
    mov eax, 1
a_192913:
    ret
