/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11dad0, "ax"
    .globl f_goldhen_toggle_bdapp_autoeject
f_goldhen_toggle_bdapp_autoeject:
a_11dad0:
    endbr64
a_11dad4:
    push rbp
a_11dad5:
    mov rbp, rdi
a_11dad8:
    sub rsp, 0x10
a_11dadc:
    lea rdi, [rip + d_186b67]
a_11dae3:
    mov qword ptr [rsp + 8], rsi
a_11dae8:
    mov qword ptr [rsp], rdx
a_11daec:
    call a_1272e0
a_11daf1:
    mov rdx, qword ptr [rsp]
a_11daf5:
    mov rdi, rbp
a_11daf8:
    mov rsi, qword ptr [rsp + 8]
a_11dafd:
    add rsp, 0x10
a_11db01:
    pop rbp
a_11db02:
    jmp a_122ca8
