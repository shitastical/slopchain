/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_130ebd, "ax"
    .globl f_sub_130ebd
f_sub_130ebd:
    .globl a_130ebd
a_130ebd:
    endbr64
a_130ec1:
    xor eax, eax
a_130ec3:
    test rdi, rdi
a_130ec6:
    .byte 0x74
    .byte (a_130f26 - . - 1) & 0xff
a_130ec8:
    mov rdx, qword ptr [rdi + 0x68]
a_130ecc:
    test rdx, rdx
a_130ecf:
    .byte 0x74
    .byte (a_130ee4 - . - 1) & 0xff
a_130ed1:
    cmp esi, dword ptr [rdi + 0x10]
a_130ed4:
    .byte 0x73
    .byte (a_130ee4 - . - 1) & 0xff
a_130ed6:
    mov rax, qword ptr [rdx + 0x20]
a_130eda:
    mov esi, esi
a_130edc:
    mov eax, dword ptr [rax + rsi*4]
a_130edf:
    add rax, qword ptr [rdx]
a_130ee2:
    .byte 0x75
    .byte (a_130eed - . - 1) & 0xff
a_130ee4:
    mov dword ptr [rdi + 0x1c], 0x18
a_130eeb:
    .byte 0xeb
    .byte (a_130f24 - . - 1) & 0xff
a_130eed:
    mov dx, word ptr [rax + 8]
a_130ef1:
    movzx eax, word ptr [rax + 0xa]
a_130ef5:
    test eax, 0xfff7
a_130efa:
    .byte 0x74
    .byte (a_130f05 - . - 1) & 0xff
a_130efc:
    mov dword ptr [rdi + 0x1c], 4
a_130f03:
    .byte 0xeb
    .byte (a_130f24 - . - 1) & 0xff
a_130f05:
    test dl, 0x41
a_130f08:
    .byte 0x74
    .byte (a_130f13 - . - 1) & 0xff
a_130f0a:
    mov dword ptr [rdi + 0x1c], 5
a_130f11:
    .byte 0xeb
    .byte (a_130f24 - . - 1) & 0xff
a_130f13:
    and dl, 0x20
a_130f16:
    mov eax, 1
a_130f1b:
    .byte 0x74
    .byte (a_130f26 - . - 1) & 0xff
a_130f1d:
    mov dword ptr [rdi + 0x1c], 6
a_130f24:
    xor eax, eax
a_130f26:
    ret
