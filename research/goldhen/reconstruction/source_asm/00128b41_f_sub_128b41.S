/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_128b41, "ax"
    .globl f_sub_128b41
f_sub_128b41:
    .globl a_128b41
a_128b41:
    shl rdi, 4
a_128b45:
    xor eax, eax
a_128b47:
    and edi, 0xff0
a_128b4d:
    add rdx, rdi
a_128b50:
    lea rdi, [rsi + rax]
a_128b54:
    lea r8, [rax + rdx]
a_128b58:
    xor ecx, ecx
a_128b5a:
    mov r9b, byte ptr [r8 + rcx]
a_128b5e:
    inc rcx
a_128b61:
    xor byte ptr [rdi], r9b
a_128b64:
    inc rdi
a_128b67:
    cmp rcx, 4
a_128b6b:
    .byte 0x75
    .byte (a_128b5a - . - 1) & 0xff
a_128b6d:
    add rax, 4
a_128b71:
    cmp rax, 0x10
a_128b75:
    .byte 0x75
    .byte (a_128b50 - . - 1) & 0xff
a_128b77:
    ret
