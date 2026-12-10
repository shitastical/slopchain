/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_192cfc, "ax"
    .globl f_update_ps4_pup_net
f_update_ps4_pup_net:
a_192cfc:
    endbr64
a_192d00:
    push r12
a_192d02:
    lea r12, [rip + d_193cea]
a_192d09:
    push rbp
a_192d0a:
    mov rdi, r12
a_192d0d:
    sub rsp, 8
a_192d11:
    lea rbp, [rip + d_193c84]
a_192d18:
    call a_18c854
a_192d1d:
    mov rdi, rbp
a_192d20:
    call a_18c854
a_192d25:
    mov rdi, r12
a_192d28:
    mov esi, 0x1ff
a_192d2d:
    call a_18c8a8
a_192d32:
    add rsp, 8
a_192d36:
    mov rdi, rbp
a_192d39:
    pop rbp
a_192d3a:
    mov esi, 0x1ff
a_192d3f:
    pop r12
a_192d41:
    jmp a_18c8a8
