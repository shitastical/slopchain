/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_122dc2, "ax"
    .globl f_plusdestination_pssettings_play_settings
f_plusdestination_pssettings_play_settings:
a_122dc2:
    endbr64
a_122dc6:
    push r14
a_122dc8:
    push r13
a_122dca:
    mov r14, rcx
a_122dcd:
    push r12
a_122dcf:
    mov r13, rdx
a_122dd2:
    push rbp
a_122dd3:
    mov r12d, esi
a_122dd6:
    push r9
a_122dd8:
    mov rbp, rdi
a_122ddb:
    call qword ptr [rip + d_18a3f8]
a_122de1:
    lea rsi, [rip + d_18803d]
a_122de8:
    mov rdi, rax
a_122deb:
    call qword ptr [rip + d_18a4d0]
a_122df1:
    test rax, rax
a_122df4:
    .byte 0x74
    .byte (a_122e07 - . - 1) & 0xff
a_122df6:
    lea rdi, [rip + d_18804e]
a_122dfd:
    xor eax, eax
a_122dff:
    call a_11e5a2
a_122e04:
    mov rbp, rax
a_122e07:
    mov rax, qword ptr [rip + d_18aae8]
a_122e0e:
    mov rcx, r14
a_122e11:
    mov rdx, r13
a_122e14:
    mov esi, r12d
a_122e17:
    mov rdi, rbp
a_122e1a:
    mov rax, qword ptr [rax + 8]
a_122e1e:
    pop r8
a_122e20:
    pop rbp
a_122e21:
    pop r12
a_122e23:
    pop r13
a_122e25:
    pop r14
a_122e27:
    jmp rax
