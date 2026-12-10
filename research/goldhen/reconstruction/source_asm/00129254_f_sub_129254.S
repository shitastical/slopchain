/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_129254, "ax"
    .globl f_sub_129254
f_sub_129254:
    .globl a_129254
a_129254:
    mov r9, rsi
a_129257:
    xor eax, eax
a_129259:
    mov sil, byte ptr [rdx + rax]
a_12925d:
    lea r10, [rdi + rax]
a_129261:
    mov r8, r10
a_129264:
    test sil, sil
a_129267:
    .byte 0x74
    .byte (a_129277 - . - 1) & 0xff
a_129269:
    mov r8b, byte ptr [rdi + rax]
a_12926d:
    inc rax
a_129270:
    cmp r8b, sil
a_129273:
    .byte 0x74
    .byte (a_129259 - . - 1) & 0xff
a_129275:
    .byte 0xeb
    .byte (a_1292b3 - . - 1) & 0xff
a_129277:
    test r10, r10
a_12927a:
    .byte 0x74
    .byte (a_1292b6 - . - 1) & 0xff
a_12927c:
    movsx r11d, byte ptr [r10]
a_129280:
    cmp r11b, 0x2c
a_129284:
    .byte 0x74
    .byte (a_129292 - . - 1) & 0xff
a_129286:
    mov edi, r11d
a_129289:
    call a_12920b
a_12928e:
    test al, al
a_129290:
    .byte 0x74
    .byte (a_1292b3 - . - 1) & 0xff
a_129292:
    lea rsi, [rip + d_188e5b]
a_129299:
    mov edi, r11d
a_12929c:
    call a_1291d2
a_1292a1:
    test al, al
a_1292a3:
    .byte 0x75
    .byte (a_1292ad - . - 1) & 0xff
a_1292a5:
    mov byte ptr [r10], 0
a_1292a9:
    lea r8, [r10 + 1]
a_1292ad:
    mov dword ptr [r9 + 0x20], ecx
a_1292b1:
    .byte 0xeb
    .byte (a_1292b6 - . - 1) & 0xff
a_1292b3:
    xor r8d, r8d
a_1292b6:
    mov rax, r8
a_1292b9:
    ret
