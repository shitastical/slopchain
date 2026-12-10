/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11d29c, "ax"
    .globl f_overlay_color
f_overlay_color:
    .globl a_11d29c
a_11d29c:
    endbr64
a_11d2a0:
    push rbx
a_11d2a1:
    mov rbx, rdi
a_11d2a4:
    vucomiss xmm0, dword ptr [rdi + 0x28]
a_11d2a9:
    .byte 0x7a
    .byte (a_11d2c8 - . - 1) & 0xff
a_11d2ab:
    .byte 0x75
    .byte (a_11d2c8 - . - 1) & 0xff
a_11d2ad:
    vucomiss xmm1, dword ptr [rdi + 0x2c]
a_11d2b2:
    .byte 0x7a
    .byte (a_11d2c8 - . - 1) & 0xff
a_11d2b4:
    .byte 0x75
    .byte (a_11d2c8 - . - 1) & 0xff
a_11d2b6:
    vucomiss xmm2, dword ptr [rdi + 0x30]
a_11d2bb:
    .byte 0x7a
    .byte (a_11d2c8 - . - 1) & 0xff
a_11d2bd:
    .byte 0x75
    .byte (a_11d2c8 - . - 1) & 0xff
a_11d2bf:
    vucomiss xmm3, dword ptr [rdi + 0x34]
a_11d2c4:
    .byte 0x7a
    .byte (a_11d2c8 - . - 1) & 0xff
a_11d2c6:
    .byte 0x74
    .byte (a_11d2f4 - . - 1) & 0xff
a_11d2c8:
    vmovss dword ptr [rbx + 0x28], xmm0
a_11d2cd:
    vmovss dword ptr [rbx + 0x2c], xmm1
a_11d2d2:
    vmovss dword ptr [rbx + 0x30], xmm2
a_11d2d7:
    vmovss dword ptr [rbx + 0x34], xmm3
a_11d2dc:
    call a_1264a2
a_11d2e1:
    mov rdi, qword ptr [rbx]
a_11d2e4:
    lea rsi, [rip + d_18541a]
a_11d2eb:
    pop rbx
a_11d2ec:
    mov rdx, rax
a_11d2ef:
    jmp a_138305
a_11d2f4:
    pop rbx
a_11d2f5:
    ret
