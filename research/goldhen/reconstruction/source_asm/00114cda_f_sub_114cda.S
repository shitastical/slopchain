/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_114cda, "ax"
    .globl f_sub_114cda
f_sub_114cda:
    .globl a_114cda
a_114cda:
    endbr64
a_114cde:
    movzx edx, byte ptr [rip + d_18a2a0]
a_114ce5:
    lea rcx, [rip + d_189d48]
a_114cec:
    mov r9, rdi
a_114cef:
    mov eax, esi
a_114cf1:
    imul rdx, rdx, 0xa0
a_114cf8:
    mov edx, dword ptr [rcx + rdx + 0x58]
a_114cfc:
    lea ecx, [rdx - 1]
a_114cff:
    cmp ecx, 1
a_114d02:
    .byte 0x76
    .byte (a_114d09 - . - 1) & 0xff
a_114d04:
    cmp edx, 3
a_114d07:
    .byte 0x75
    .byte (a_114d3a - . - 1) & 0xff
a_114d09:
    lea rdi, [rsp - 0x40]
a_114d0e:
    mov ecx, 0xe
a_114d13:
    lea rsi, [rsp + 8]
a_114d18:
    movzx r8d, al
a_114d1c:
    .byte 0xf3, 0xa5
a_114d1e:
    lea rsi, [rsp - 0x40]
a_114d23:
    mov ecx, 0xe
a_114d28:
    lea rdi, [rsp + 8]
a_114d2d:
    .byte 0xf3, 0xa5
a_114d2f:
    mov esi, r8d
a_114d32:
    mov rdi, r9
a_114d35:
    jmp a_114c06
a_114d3a:
    mov eax, 1
a_114d3f:
    ret
