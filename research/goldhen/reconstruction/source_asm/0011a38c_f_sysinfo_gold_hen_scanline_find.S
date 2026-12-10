/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11a38c, "ax"
    .globl f_sysinfo_gold_hen_scanline_find
f_sysinfo_gold_hen_scanline_find:
    .globl a_11a38c
a_11a38c:
    endbr64
a_11a390:
    cmp qword ptr [rip + d_18a2f8], 0
a_11a398:
    .byte 0x74
    .byte (a_11a3f8 - . - 1) & 0xff
a_11a39a:
    mov rsi, qword ptr [rip + d_18a958]
a_11a3a1:
    push rbp
a_11a3a2:
    mov rdi, qword ptr [rip + d_18a9b0]
a_11a3a9:
    lea rdx, [rip + d_18884a]
a_11a3b0:
    call a_11e562
a_11a3b5:
    lea rdi, [rip + d_18586b]
a_11a3bc:
    mov rbp, rax
a_11a3bf:
    xor eax, eax
a_11a3c1:
    call a_11e5a2
a_11a3c6:
    mov rdx, qword ptr [rip + d_18a2f8]
a_11a3cd:
    mov rsi, rbp
a_11a3d0:
    mov rdi, qword ptr [rip + d_18a9c0]
a_11a3d7:
    mov r8, rax
a_11a3da:
    lea rcx, [rip + d_185371]
a_11a3e1:
    call a_138cbb
a_11a3e6:
    pop rbp
a_11a3e7:
    xor edx, edx
a_11a3e9:
    mov rdi, rax
a_11a3ec:
    lea rsi, [rip + d_187e3f]
a_11a3f3:
    jmp a_1386e0
a_11a3f8:
    ret
