/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_104a23, "ax"
    .globl f_sub_104a23
f_sub_104a23:
    .globl a_104a23
a_104a23:
    endbr64
a_104a27:
    test rdi, rdi
a_104a2a:
    .byte 0x74
    .byte (a_104a65 - . - 1) & 0xff
a_104a2c:
    cmp rsi, 4
a_104a30:
    .byte 0x76
    .byte (a_104a65 - . - 1) & 0xff
a_104a32:
    mov edx, dword ptr [rdi]
a_104a34:
    mov eax, 1
a_104a39:
    cmp edx, 0x464c457f
a_104a3f:
    .byte 0x74
    .byte (a_104a68 - . - 1) & 0xff
a_104a41:
    xor eax, eax
a_104a43:
    cmp edx, 0xe5894855
a_104a49:
    .byte 0x74
    .byte (a_104a68 - . - 1) & 0xff
a_104a4b:
    or eax, 0xffffffff
a_104a4e:
    cmp byte ptr [rdi], 0xe9
a_104a51:
    .byte 0x75
    .byte (a_104a68 - . - 1) & 0xff
a_104a53:
    mov edx, dword ptr [rdi + 1]
a_104a56:
    add edx, 5
a_104a59:
    .byte 0x78
    .byte (a_104a68 - . - 1) & 0xff
a_104a5b:
    xor eax, eax
a_104a5d:
    cmp edx, esi
a_104a5f:
    setg al
a_104a62:
    neg eax
a_104a64:
    ret
a_104a65:
    or eax, 0xffffffff
a_104a68:
    ret
