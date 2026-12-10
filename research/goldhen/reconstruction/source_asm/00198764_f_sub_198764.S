/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_198764, "ax"
    .globl f_sub_198764
f_sub_198764:
    .globl a_198764
a_198764:
    endbr64
a_198768:
    test rcx, rcx
a_19876b:
    mov rax, rdi
a_19876e:
    .byte 0x74
    .byte (a_1987c8 - . - 1) & 0xff
a_198770:
    cmp rdi, rdx
a_198773:
    .byte 0x74
    .byte (a_1987c8 - . - 1) & 0xff
a_198775:
    test rdi, rdi
a_198778:
    .byte 0x74
    .byte (a_1987c6 - . - 1) & 0xff
a_19877a:
    test rdx, rdx
a_19877d:
    .byte 0x74
    .byte (a_1987c6 - . - 1) & 0xff
a_19877f:
    cmp rcx, rsi
a_198782:
    movzx r11d, byte ptr [rdx + rcx - 1]
a_198788:
    lea r9, [rcx - 1]
a_19878c:
    .byte 0x77
    .byte (a_1987c6 - . - 1) & 0xff
a_19878e:
    movzx r10d, byte ptr [rdx]
a_198792:
    lea r8, [rdi + rsi]
a_198796:
    .byte 0xeb
    .byte (a_1987aa - . - 1) & 0xff
    .byte 0x0f, 0x1f, 0x40, 0x00
a_19879c:
    inc rax
a_19879f:
    mov rsi, r8
a_1987a2:
    sub rsi, rax
a_1987a5:
    cmp rcx, rsi
a_1987a8:
    .byte 0x77
    .byte (a_1987c6 - . - 1) & 0xff
a_1987aa:
    cmp byte ptr [rax], r10b
a_1987ad:
    .byte 0x75
    .byte (a_19879c - . - 1) & 0xff
a_1987af:
    xor esi, esi
a_1987b1:
    cmp byte ptr [rax + rcx - 1], r11b
a_1987b6:
    .byte 0x74
    .byte (a_1987da - . - 1) & 0xff
a_1987b8:
    inc rax
a_1987bb:
    mov rsi, r8
a_1987be:
    sub rsi, rax
a_1987c1:
    cmp rcx, rsi
a_1987c4:
    .byte 0x76
    .byte (a_1987aa - . - 1) & 0xff
a_1987c6:
    xor eax, eax
a_1987c8:
    ret
    .byte 0x0f, 0x1f, 0x00
a_1987cc:
    movzx edi, byte ptr [rax + rsi]
a_1987d0:
    inc rsi
a_1987d3:
    cmp dil, byte ptr [rdx + rsi - 1]
a_1987d8:
    .byte 0x75
    .byte (a_19879c - . - 1) & 0xff
a_1987da:
    cmp r9, rsi
a_1987dd:
    .byte 0x75
    .byte (a_1987cc - . - 1) & 0xff
a_1987df:
    ret
