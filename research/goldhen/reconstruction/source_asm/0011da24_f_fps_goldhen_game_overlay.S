/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11da24, "ax"
    .globl f_fps_goldhen_game_overlay
f_fps_goldhen_game_overlay:
a_11da24:
    endbr64
a_11da28:
    push r13
a_11da2a:
    push r12
a_11da2c:
    push rbp
a_11da2d:
    mov rbp, rdi
a_11da30:
    movzx edi, byte ptr [rip + d_18aa65]
a_11da37:
    mov r13, rdx
a_11da3a:
    mov r12, rsi
a_11da3d:
    call a_11b292
a_11da42:
    movzx edx, byte ptr [rip + d_18aa65]
a_11da49:
    cmp eax, edx
a_11da4b:
    .byte 0x74
    .byte (a_11da62 - . - 1) & 0xff
a_11da4d:
    test eax, eax
a_11da4f:
    lea rdi, [rip + d_186abe]
a_11da56:
    setne byte ptr [rip + d_18aa65]
a_11da5d:
    call a_1272e0
a_11da62:
    lea rdi, [rip + d_186ae2]
a_11da69:
    call a_1272e0
a_11da6e:
    mov rdx, r13
a_11da71:
    mov rsi, r12
a_11da74:
    mov rdi, rbp
a_11da77:
    pop rbp
a_11da78:
    pop r12
a_11da7a:
    pop r13
a_11da7c:
    jmp a_122ca8
