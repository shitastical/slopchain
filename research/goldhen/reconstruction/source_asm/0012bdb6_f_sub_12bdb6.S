/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_12bdb6, "ax"
    .globl f_sub_12bdb6
f_sub_12bdb6:
    .globl a_12bdb6
a_12bdb6:
    test rsi, rsi
a_12bdb9:
    mov dword ptr [rdi], 1
a_12bdbf:
    lea rax, [rdi + 4]
a_12bdc3:
    .byte 0x74
    .byte (a_12bdd5 - . - 1) & 0xff
a_12bdc5:
    mov rax, qword ptr [rsi]
a_12bdc8:
    mov esi, 8
a_12bdcd:
    mov qword ptr [rdi + 4], rax
a_12bdd1:
    lea rax, [rdi + 0xc]
a_12bdd5:
    test rdx, rdx
a_12bdd8:
    .byte 0x74
    .byte (a_12bde8 - . - 1) & 0xff
a_12bdda:
    mov rdx, qword ptr [rdx]
a_12bddd:
    add rax, 8
a_12bde1:
    add esi, 8
a_12bde4:
    mov qword ptr [rax - 8], rdx
a_12bde8:
    test rcx, rcx
a_12bdeb:
    .byte 0x74
    .byte (a_12bdfb - . - 1) & 0xff
a_12bded:
    mov rdx, qword ptr [rcx]
a_12bdf0:
    add rax, 8
a_12bdf4:
    add esi, 8
a_12bdf7:
    mov qword ptr [rax - 8], rdx
a_12bdfb:
    mov byte ptr [rdi + 2], sil
a_12bdff:
    sub eax, edi
a_12be01:
    mov byte ptr [rdi + 3], 0
a_12be05:
    ret
