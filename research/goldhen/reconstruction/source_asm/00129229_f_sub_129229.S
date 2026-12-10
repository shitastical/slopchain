/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_129229, "ax"
    .globl f_sub_129229
f_sub_129229:
    .globl a_129229
a_129229:
    mov r8, rdi
a_12922c:
    lea rdx, [rip + d_188e55]
a_129233:
    movsx edi, byte ptr [r8]
a_129237:
    test dil, dil
a_12923a:
    .byte 0x74
    .byte (a_12924d - . - 1) & 0xff
a_12923c:
    mov rsi, rdx
a_12923f:
    call a_1291d2
a_129244:
    test al, al
a_129246:
    .byte 0x74
    .byte (a_129250 - . - 1) & 0xff
a_129248:
    inc r8
a_12924b:
    .byte 0xeb
    .byte (a_129233 - . - 1) & 0xff
a_12924d:
    xor r8d, r8d
a_129250:
    mov rax, r8
a_129253:
    ret
