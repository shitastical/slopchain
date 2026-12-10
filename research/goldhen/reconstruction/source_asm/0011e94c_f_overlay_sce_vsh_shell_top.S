/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11e94c, "ax"
    .globl f_overlay_sce_vsh_shell_top
f_overlay_sce_vsh_shell_top:
    .globl a_11e94c
a_11e94c:
    endbr64
a_11e950:
    mov rdi, qword ptr [rip + d_18a9c0]
a_11e957:
    push rbp
a_11e958:
    lea rbp, [rip + d_1853a7]
a_11e95f:
    lea rdx, [rip + d_187046]
a_11e966:
    mov rsi, rbp
a_11e969:
    call a_11e562
a_11e96e:
    mov esi, 0xa
a_11e973:
    mov rdi, rax
a_11e976:
    call a_11e90e
a_11e97b:
    mov rdi, qword ptr [rip + d_18a9c0]
a_11e982:
    mov rsi, rbp
a_11e985:
    lea rdx, [rip + d_185393]
a_11e98c:
    call a_11e562
a_11e991:
    pop rbp
a_11e992:
    mov esi, 0xa
a_11e997:
    mov rdi, rax
a_11e99a:
    jmp a_11e90e
