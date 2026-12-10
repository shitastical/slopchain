/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_114dca, "ax"
    .globl f_sub_114dca
f_sub_114dca:
    .globl a_114dca
a_114dca:
    endbr64
a_114dce:
    sub rsp, 0x18
a_114dd2:
    movsxd rdi, dword ptr [rip + d_189d68]
a_114dd9:
    mov rsi, qword ptr [rip + d_189d38]
a_114de0:
    xor r8d, r8d
a_114de3:
    lea rdx, [rsp + 0xf]
a_114de8:
    mov ecx, 1
a_114ded:
    mov byte ptr [rsp + 0xf], 0
a_114df2:
    call a_11b1bb
a_114df7:
    test eax, eax
a_114df9:
    .byte 0x74
    .byte (a_114e00 - . - 1) & 0xff
a_114dfb:
    mov byte ptr [rsp + 0xf], 0
a_114e00:
    movzx eax, byte ptr [rsp + 0xf]
a_114e05:
    add rsp, 0x18
a_114e09:
    ret
