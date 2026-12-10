/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1291e4, "ax"
    .globl f_sub_1291e4
f_sub_1291e4:
    .globl a_1291e4
a_1291e4:
    push r12
a_1291e6:
    mov r12, rdi
a_1291e9:
    movsx edi, byte ptr [r12]
a_1291ee:
    test dil, dil
a_1291f1:
    .byte 0x74
    .byte (a_129202 - . - 1) & 0xff
a_1291f3:
    call qword ptr [rip + d_18a4e8]
a_1291f9:
    test eax, eax
a_1291fb:
    .byte 0x74
    .byte (a_129205 - . - 1) & 0xff
a_1291fd:
    inc r12
a_129200:
    .byte 0xeb
    .byte (a_1291e9 - . - 1) & 0xff
a_129202:
    xor r12d, r12d
a_129205:
    mov rax, r12
a_129208:
    pop r12
a_12920a:
    ret
