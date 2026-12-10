/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_126a8e, "ax"
    .globl f_belize_aeolia_unknown_baikal
f_belize_aeolia_unknown_baikal:
a_126a8e:
    endbr64
a_126a92:
    cmp edi, 0x20200
a_126a98:
    lea rax, [rip + d_188ac3]
a_126a9f:
    .byte 0x0f, 0x84
    .long a_126b45 - . - 4
a_126aa5:
    .byte 0x7f
    .byte (a_126af7 - . - 1) & 0xff
a_126aa7:
    cmp edi, 0x10300
a_126aad:
    lea rax, [rip + d_188aaf]
a_126ab4:
    .byte 0x0f, 0x84
    .long a_126b45 - . - 4
a_126aba:
    .byte 0x7f
    .byte (a_126ae1 - . - 1) & 0xff
a_126abc:
    cmp edi, 0x10100
a_126ac2:
    lea rax, [rip + d_188a9b]
a_126ac9:
    .byte 0x74
    .byte (a_126b45 - . - 1) & 0xff
a_126acb:
    cmp edi, 0x10200
a_126ad1:
    lea rax, [rip + d_188af6]
a_126ad8:
    lea rdx, [rip + d_188aa5]
a_126adf:
    .byte 0xeb
    .byte (a_126b41 - . - 1) & 0xff
a_126ae1:
    cmp edi, 0x20100
a_126ae7:
    lea rax, [rip + d_188af6]
a_126aee:
    lea rdx, [rip + d_188ab9]
a_126af5:
    .byte 0xeb
    .byte (a_126b41 - . - 1) & 0xff
a_126af7:
    cmp edi, 0x30201
a_126afd:
    lea rax, [rip + d_188ae1]
a_126b04:
    .byte 0x74
    .byte (a_126b45 - . - 1) & 0xff
a_126b06:
    .byte 0x7f
    .byte (a_126b2d - . - 1) & 0xff
a_126b08:
    cmp edi, 0x30100
a_126b0e:
    lea rax, [rip + d_188acd]
a_126b15:
    .byte 0x74
    .byte (a_126b45 - . - 1) & 0xff
a_126b17:
    cmp edi, 0x30200
a_126b1d:
    lea rax, [rip + d_188af6]
a_126b24:
    lea rdx, [rip + d_188ad7]
a_126b2b:
    .byte 0xeb
    .byte (a_126b41 - . - 1) & 0xff
a_126b2d:
    cmp edi, 0x40100
a_126b33:
    lea rax, [rip + d_188af6]
a_126b3a:
    lea rdx, [rip + d_188aeb]
a_126b41:
    cmove rax, rdx
a_126b45:
    ret
