/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1270de, "ax"
    .globl f_overlay_uimanager_sce_vsh_shell_1270de
f_overlay_uimanager_sce_vsh_shell_1270de:
a_1270de:
    endbr64
a_1270e2:
    mov rdi, qword ptr [rip + d_18a9c0]
a_1270e9:
    push rbp
a_1270ea:
    lea rdx, [rip + d_187768]
a_1270f1:
    lea rsi, [rip + d_1876b9]
a_1270f8:
    call a_11e562
a_1270fd:
    lea rsi, [rip + d_18703d]
a_127104:
    mov rdi, rax
a_127107:
    mov rbp, rax
a_12710a:
    call a_11e84e
a_12710f:
    test rax, rax
a_127112:
    .byte 0x74
    .byte (a_12712e - . - 1) & 0xff
a_127114:
    mov rsi, rbp
a_127117:
    mov rdi, qword ptr [rip + d_18a9c0]
a_12711e:
    pop rbp
a_12711f:
    mov rdx, rax
a_127122:
    lea rcx, [rip + d_188bc6]
a_127129:
    jmp a_139098
a_12712e:
    pop rbp
a_12712f:
    ret
