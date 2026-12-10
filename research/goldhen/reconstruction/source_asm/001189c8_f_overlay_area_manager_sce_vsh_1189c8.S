/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1189c8, "ax"
    .globl f_overlay_area_manager_sce_vsh_1189c8
f_overlay_area_manager_sce_vsh_1189c8:
    .globl a_1189c8
a_1189c8:
    endbr64
a_1189cc:
    mov rdi, qword ptr [rip + d_18a9c0]
a_1189d3:
    push rbp
a_1189d4:
    lea rdx, [rip + d_185393]
a_1189db:
    lea rsi, [rip + d_1853a7]
a_1189e2:
    call a_11e562
a_1189e7:
    mov esi, 0xa
a_1189ec:
    mov rdi, rax
a_1189ef:
    call a_11e90e
a_1189f4:
    test rax, rax
a_1189f7:
    .byte 0x74
    .byte (a_118a5d - . - 1) & 0xff
a_1189f9:
    mov rdi, rax
a_1189fc:
    lea rsi, [rip + d_1853bf]
a_118a03:
    call a_13850a
a_118a08:
    lea rsi, [rip + d_1853c7]
a_118a0f:
    mov rdi, rax
a_118a12:
    call a_138475
a_118a17:
    mov rbp, rax
a_118a1a:
    mov rdi, rax
a_118a1d:
    call qword ptr [rip + d_18a438]
a_118a23:
    cmp rax, 1
a_118a27:
    .byte 0x76
    .byte (a_118a5d - . - 1) & 0xff
a_118a29:
    xor edx, edx
a_118a2b:
    mov esi, 8
a_118a30:
    mov rdi, rbp
a_118a33:
    call qword ptr [rip + d_18a428]
a_118a39:
    mov rdi, qword ptr [rax]
a_118a3c:
    call a_118924
a_118a41:
    mov rdi, rbp
a_118a44:
    mov edx, 1
a_118a49:
    mov esi, 8
a_118a4e:
    call qword ptr [rip + d_18a428]
a_118a54:
    pop rbp
a_118a55:
    mov rdi, qword ptr [rax]
a_118a58:
    jmp a_118924
a_118a5d:
    pop rbp
a_118a5e:
    ret
