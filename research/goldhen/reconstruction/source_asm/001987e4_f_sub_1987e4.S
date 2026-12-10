/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1987e4, "ax"
    .globl f_sub_1987e4
f_sub_1987e4:
    .globl a_1987e4
a_1987e4:
    endbr64
a_1987e8:
    test rdi, rdi
a_1987eb:
    .byte 0x74
    .byte (a_19883e - . - 1) & 0xff
a_1987ed:
    test rsi, rsi
a_1987f0:
    .byte 0x78
    .byte (a_198814 - . - 1) & 0xff
a_1987f2:
    test rcx, rcx
a_1987f5:
    .byte 0x78
    .byte (a_198824 - . - 1) & 0xff
a_1987f7:
    cmp rsi, rcx
a_1987fa:
    .byte 0x72
    .byte (a_198824 - . - 1) & 0xff
a_1987fc:
    test rcx, rcx
a_1987ff:
    .byte 0x74
    .byte (a_19880e - . - 1) & 0xff
a_198801:
    add rcx, rdi
a_198804:
    mov byte ptr [rdi], dl
a_198806:
    inc rdi
a_198809:
    cmp rdi, rcx
a_19880c:
    .byte 0x75
    .byte (a_198804 - . - 1) & 0xff
a_19880e:
    xor eax, eax
a_198810:
    ret
    .byte 0x0f, 0x1f, 0x00
a_198814:
    test rdi, rdi
a_198817:
    .byte 0x74
    .byte (a_19883e - . - 1) & 0xff
a_198819:
    test rsi, rsi
a_19881c:
    .byte 0x78
    .byte (a_19883e - . - 1) & 0xff
a_19881e:
    .byte 0x66, 0x0f, 0x1f, 0x44, 0x00, 0x00
a_198824:
    test rsi, rsi
a_198827:
    .byte 0x74
    .byte (a_19883e - . - 1) & 0xff
a_198829:
    add rsi, rdi
a_19882c:
    .byte 0x0f, 0x1f, 0x84, 0x00, 0x00, 0x00, 0x00, 0x00
a_198834:
    mov byte ptr [rdi], dl
a_198836:
    inc rdi
a_198839:
    cmp rdi, rsi
a_19883c:
    .byte 0x75
    .byte (a_198834 - . - 1) & 0xff
a_19883e:
    mov eax, 1
a_198843:
    ret
