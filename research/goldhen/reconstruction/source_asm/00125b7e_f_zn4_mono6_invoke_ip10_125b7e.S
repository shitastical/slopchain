/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_125b7e, "ax"
    .globl f_zn4_mono6_invoke_ip10_125b7e
f_zn4_mono6_invoke_ip10_125b7e:
    .globl a_125b7e
a_125b7e:
    endbr64
a_125b82:
    push rdx
a_125b83:
    cmp byte ptr [rip + d_18974c], 0
a_125b8a:
    .byte 0x74
    .byte (a_125b91 - . - 1) & 0xff
a_125b8c:
    call a_125b58
a_125b91:
    mov byte ptr [rip + d_1899b0], 1
a_125b98:
    pop rax
a_125b99:
    lea rdx, [rip + 0xbf148]
a_125ba0:
    xor esi, esi
a_125ba2:
    lea rdi, [rip + d_125b6e]
a_125ba9:
    jmp qword ptr [rip + d_18a6f0]
