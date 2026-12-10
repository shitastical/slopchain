/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_119a2a, "ax"
    .globl f_goldhen_patch_game_patches
f_goldhen_patch_game_patches:
    .globl a_119a2a
a_119a2a:
    endbr64
a_119a2e:
    lea rdi, [rip + d_185743]
a_119a35:
    lea rsi, [rip + d_185718]
a_119a3c:
    push rax
a_119a3d:
    call a_126ffe
a_119a42:
    pop rdx
a_119a43:
    mov rdi, rax
a_119a46:
    jmp a_127450
