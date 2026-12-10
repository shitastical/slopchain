/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_12bf13, "ax"
    .globl f_sub_12bf13
f_sub_12bf13:
    .globl a_12bf13
a_12bf13:
    push rbp
a_12bf14:
    push rbx
a_12bf15:
    mov rbp, rdi
a_12bf18:
    push rcx
a_12bf19:
    lea rdi, [rsi + 1]
a_12bf1d:
    mov rbx, rsi
a_12bf20:
    mov esi, 1
a_12bf25:
    call qword ptr [rip + d_18a688]
a_12bf2b:
    test rax, rax
a_12bf2e:
    .byte 0x74
    .byte (a_12bf47 - . - 1) & 0xff
a_12bf30:
    xor edx, edx
a_12bf32:
    cmp rdx, rbx
a_12bf35:
    .byte 0x74
    .byte (a_12bf47 - . - 1) & 0xff
a_12bf37:
    mov cl, byte ptr [rbp + rdx]
a_12bf3b:
    test cl, cl
a_12bf3d:
    .byte 0x74
    .byte (a_12bf47 - . - 1) & 0xff
a_12bf3f:
    mov byte ptr [rax + rdx], cl
a_12bf42:
    inc rdx
a_12bf45:
    .byte 0xeb
    .byte (a_12bf32 - . - 1) & 0xff
a_12bf47:
    pop rdx
a_12bf48:
    pop rbx
a_12bf49:
    pop rbp
a_12bf4a:
    ret
