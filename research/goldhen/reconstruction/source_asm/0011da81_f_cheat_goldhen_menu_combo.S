/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11da81, "ax"
    .globl f_cheat_goldhen_menu_combo
f_cheat_goldhen_menu_combo:
a_11da81:
    endbr64
a_11da85:
    push rbp
a_11da86:
    mov rbp, rdi
a_11da89:
    sub rsp, 0x10
a_11da8d:
    lea rdi, [rip + d_186b06]
a_11da94:
    mov qword ptr [rsp + 8], rsi
a_11da99:
    mov qword ptr [rsp], rdx
a_11da9d:
    call a_1272e0
a_11daa2:
    lea rdi, [rip + d_186b22]
a_11daa9:
    call a_1272e0
a_11daae:
    lea rdi, [rip + d_186b4c]
a_11dab5:
    call a_1272e0
a_11daba:
    mov rdx, qword ptr [rsp]
a_11dabe:
    mov rdi, rbp
a_11dac1:
    mov rsi, qword ptr [rsp + 8]
a_11dac6:
    add rsp, 0x10
a_11daca:
    pop rbp
a_11dacb:
    jmp a_122ca8
