/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_12981c, "ax"
    .globl f_sub_12981c
f_sub_12981c:
    .globl a_12981c
a_12981c:
    push rbx
a_12981d:
    mov rbx, rdi
a_129820:
    mov rdi, rbx
a_129823:
    call a_1297ee
a_129828:
    mov rdx, qword ptr [rbx + 8]
a_12982c:
    mov rsi, qword ptr [rbx + 0x10]
a_129830:
    lea rax, [rdx + 4]
a_129834:
    cmp rax, rsi
a_129837:
    .byte 0x73
    .byte (a_129887 - . - 1) & 0xff
a_129839:
    mov rcx, qword ptr [rbx]
a_12983c:
    cmp byte ptr [rcx + rdx], 0x3c
a_129840:
    .byte 0x75
    .byte (a_129887 - . - 1) & 0xff
a_129842:
    cmp byte ptr [rcx + rdx + 1], 0x21
a_129847:
    .byte 0x75
    .byte (a_129887 - . - 1) & 0xff
a_129849:
    cmp byte ptr [rcx + rdx + 2], 0x2d
a_12984e:
    .byte 0x75
    .byte (a_129887 - . - 1) & 0xff
a_129850:
    cmp byte ptr [rcx + rdx + 3], 0x2d
a_129855:
    .byte 0x75
    .byte (a_129887 - . - 1) & 0xff
a_129857:
    lea rdi, [rax + 3]
a_12985b:
    mov qword ptr [rbx + 8], rax
a_12985f:
    cmp rsi, rdi
a_129862:
    .byte 0x72
    .byte (a_129820 - . - 1) & 0xff
a_129864:
    cmp byte ptr [rcx + rax], 0x2d
a_129868:
    lea rdx, [rax + 1]
a_12986c:
    .byte 0x75
    .byte (a_129882 - . - 1) & 0xff
a_12986e:
    cmp byte ptr [rcx + rax + 1], 0x2d
a_129873:
    .byte 0x75
    .byte (a_129882 - . - 1) & 0xff
a_129875:
    cmp byte ptr [rcx + rax + 2], 0x3e
a_12987a:
    .byte 0x75
    .byte (a_129882 - . - 1) & 0xff
a_12987c:
    mov qword ptr [rbx + 8], rdi
a_129880:
    .byte 0xeb
    .byte (a_129820 - . - 1) & 0xff
a_129882:
    mov rax, rdx
a_129885:
    .byte 0xeb
    .byte (a_129857 - . - 1) & 0xff
a_129887:
    lea rax, [rdx + 2]
a_12988b:
    cmp rsi, rax
a_12988e:
    .byte 0x76
    .byte (a_1298cd - . - 1) & 0xff
a_129890:
    mov rcx, qword ptr [rbx]
a_129893:
    cmp byte ptr [rcx + rdx], 0x3c
a_129897:
    .byte 0x75
    .byte (a_1298cd - . - 1) & 0xff
a_129899:
    cmp byte ptr [rcx + rdx + 1], 0x3f
a_12989e:
    .byte 0x75
    .byte (a_1298cd - . - 1) & 0xff
a_1298a0:
    lea rdx, [rax + 2]
a_1298a4:
    mov qword ptr [rbx + 8], rax
a_1298a8:
    cmp rsi, rdx
a_1298ab:
    .byte 0x0f, 0x82
    .long a_129820 - . - 4
a_1298b1:
    mov dil, byte ptr [rcx + rax]
a_1298b5:
    inc rax
a_1298b8:
    cmp dil, 0x3f
a_1298bc:
    .byte 0x75
    .byte (a_1298a0 - . - 1) & 0xff
a_1298be:
    cmp byte ptr [rcx + rax], 0x3e
a_1298c2:
    .byte 0x75
    .byte (a_1298a0 - . - 1) & 0xff
a_1298c4:
    mov qword ptr [rbx + 8], rdx
a_1298c8:
    .byte 0xe9
    .long a_129820 - . - 4
a_1298cd:
    pop rbx
a_1298ce:
    ret
