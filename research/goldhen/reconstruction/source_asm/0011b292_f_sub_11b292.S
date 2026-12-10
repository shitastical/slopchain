/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11b292, "ax"
    .globl f_sub_11b292
f_sub_11b292:
    .globl a_11b292
a_11b292:
    endbr64
a_11b296:
    push rbp
a_11b297:
    push rbx
a_11b298:
    sub rsp, 0x18
a_11b29c:
    movsxd rbx, edi
a_11b29f:
    lea rbp, [rsp + 8]
a_11b2a4:
    mov edx, 8
a_11b2a9:
    mov rdi, rbp
a_11b2ac:
    xor esi, esi
a_11b2ae:
    call qword ptr [rip + d_18a650]
a_11b2b4:
    mov rsi, rbp
a_11b2b7:
    mov edi, 3
a_11b2bc:
    mov qword ptr [rsp + 8], rbx
a_11b2c1:
    call a_11b214
a_11b2c6:
    add rsp, 0x18
a_11b2ca:
    pop rbx
a_11b2cb:
    pop rbp
a_11b2cc:
    ret
