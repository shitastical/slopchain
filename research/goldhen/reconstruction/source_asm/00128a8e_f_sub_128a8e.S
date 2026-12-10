/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_128a8e, "ax"
    .globl f_sub_128a8e
f_sub_128a8e:
    .globl a_128a8e
a_128a8e:
    xor eax, eax
a_128a90:
    mov dl, byte ptr [rsi + rax]
a_128a93:
    mov byte ptr [rdi + rax], dl
a_128a96:
    mov dl, byte ptr [rsi + rax + 1]
a_128a9a:
    mov byte ptr [rdi + rax + 1], dl
a_128a9e:
    mov dl, byte ptr [rsi + rax + 2]
a_128aa2:
    mov byte ptr [rdi + rax + 2], dl
a_128aa6:
    mov dl, byte ptr [rsi + rax + 3]
a_128aaa:
    mov byte ptr [rdi + rax + 3], dl
a_128aae:
    add rax, 4
a_128ab2:
    cmp rax, 0x20
a_128ab6:
    .byte 0x75
    .byte (a_128a90 - . - 1) & 0xff
a_128ab8:
    mov r9d, 8
a_128abe:
    lea r8, [rip + d_183968]
a_128ac5:
    lea r10, [rip + d_183848]
a_128acc:
    mov r11d, r9d
a_128acf:
    movzx esi, byte ptr [rdi + 0x1c]
a_128ad3:
    and r11d, 7
a_128ad7:
    movzx ecx, byte ptr [rdi + 0x1d]
a_128adb:
    movzx edx, byte ptr [rdi + 0x1e]
a_128adf:
    movzx eax, byte ptr [rdi + 0x1f]
a_128ae3:
    .byte 0x75
    .byte (a_128b04 - . - 1) & 0xff
a_128ae5:
    mov r11b, byte ptr [r8 + rcx]
a_128ae9:
    mov cl, byte ptr [r8 + rdx]
a_128aed:
    mov dl, byte ptr [r8 + rax]
a_128af1:
    mov al, byte ptr [r8 + rsi]
a_128af5:
    mov esi, r9d
a_128af8:
    shr esi, 3
a_128afb:
    xor r11b, byte ptr [r10 + rsi]
a_128aff:
    mov esi, r11d
a_128b02:
    .byte 0xeb
    .byte (a_128b1a - . - 1) & 0xff
a_128b04:
    cmp r11d, 4
a_128b08:
    .byte 0x75
    .byte (a_128b1a - . - 1) & 0xff
a_128b0a:
    mov sil, byte ptr [r8 + rsi]
a_128b0e:
    mov cl, byte ptr [r8 + rcx]
a_128b12:
    mov dl, byte ptr [r8 + rdx]
a_128b16:
    mov al, byte ptr [r8 + rax]
a_128b1a:
    xor sil, byte ptr [rdi]
a_128b1d:
    inc r9d
a_128b20:
    xor cl, byte ptr [rdi + 1]
a_128b23:
    add rdi, 4
a_128b27:
    xor dl, byte ptr [rdi - 2]
a_128b2a:
    xor al, byte ptr [rdi - 1]
a_128b2d:
    mov byte ptr [rdi + 0x1c], sil
a_128b31:
    mov byte ptr [rdi + 0x1d], cl
a_128b34:
    mov byte ptr [rdi + 0x1e], dl
a_128b37:
    mov byte ptr [rdi + 0x1f], al
a_128b3a:
    cmp r9d, 0x3c
a_128b3e:
    .byte 0x75
    .byte (a_128acc - . - 1) & 0xff
a_128b40:
    ret
