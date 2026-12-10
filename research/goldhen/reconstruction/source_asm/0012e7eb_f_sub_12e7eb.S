/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_12e7eb, "ax"
    .globl f_sub_12e7eb
f_sub_12e7eb:
    .globl a_12e7eb
a_12e7eb:
    endbr64
a_12e7ef:
    test edi, edi
a_12e7f1:
    mov ecx, 6
a_12e7f6:
    .byte 0x78
    .byte (a_12e802 - . - 1) & 0xff
a_12e7f8:
    mov ecx, 0xa
a_12e7fd:
    cmp edi, ecx
a_12e7ff:
    cmovle ecx, edi
a_12e802:
    xor eax, eax
a_12e804:
    cmp edi, 3
a_12e807:
    setle al
a_12e80a:
    movsxd rcx, ecx
a_12e80d:
    lea r8, [rip + d_184008]
a_12e814:
    shl eax, 0xe
a_12e817:
    or eax, dword ptr [r8 + rcx*4]
a_12e81b:
    test esi, esi
a_12e81d:
    .byte 0x7e
    .byte (a_12e822 - . - 1) & 0xff
a_12e81f:
    or ah, 0x10
a_12e822:
    test edi, edi
a_12e824:
    .byte 0x75
    .byte (a_12e82c - . - 1) & 0xff
a_12e826:
    or eax, 0x80000
a_12e82b:
    ret
a_12e82c:
    cmp edx, 1
a_12e82f:
    .byte 0x75
    .byte (a_12e837 - . - 1) & 0xff
a_12e831:
    or eax, 0x20000
a_12e836:
    ret
a_12e837:
    cmp edx, 2
a_12e83a:
    .byte 0x75
    .byte (a_12e842 - . - 1) & 0xff
a_12e83c:
    and eax, 0xfffff000
a_12e841:
    ret
a_12e842:
    cmp edx, 4
a_12e845:
    .byte 0x75
    .byte (a_12e84d - . - 1) & 0xff
a_12e847:
    or eax, 0x40000
a_12e84c:
    ret
a_12e84d:
    cmp edx, 3
a_12e850:
    .byte 0x75
    .byte (a_12e857 - . - 1) & 0xff
a_12e852:
    or eax, 0x10000
a_12e857:
    ret
