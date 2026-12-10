/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_121efc, "ax"
    .globl f_sub_121efc
f_sub_121efc:
a_121efc:
    endbr64
a_121f00:
    push rax
a_121f01:
    lea rdi, [rip + d_18aa48]
a_121f08:
    lea rsi, [rip + d_1835c8]
a_121f0f:
    mov ecx, 0x1a
a_121f14:
    .byte 0xf3, 0xa5
a_121f16:
    call a_1216c0
a_121f1b:
    movzx edi, byte ptr [rip + d_18aa80]
a_121f22:
    call a_11b387
a_121f27:
    movzx edi, byte ptr [rip + d_18aa81]
a_121f2e:
    call a_11b3c2
a_121f33:
    movzx edi, byte ptr [rip + d_18aa8c]
a_121f3a:
    call a_11b438
a_121f3f:
    mov al, 1
a_121f41:
    pop rdx
a_121f42:
    ret
