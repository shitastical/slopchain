/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11b438, "ax"
    .globl f_sub_11b438
f_sub_11b438:
    .globl a_11b438
a_11b438:
    endbr64
a_11b43c:
    push rbp
a_11b43d:
    push rbx
a_11b43e:
    sub rsp, 0x18
a_11b442:
    movsxd rbx, edi
a_11b445:
    lea rbp, [rsp + 8]
a_11b44a:
    mov edx, 8
a_11b44f:
    mov rdi, rbp
a_11b452:
    xor esi, esi
a_11b454:
    call qword ptr [rip + d_18a650]
a_11b45a:
    mov rsi, rbp
a_11b45d:
    mov edi, 0xa
a_11b462:
    mov qword ptr [rsp + 8], rbx
a_11b467:
    call a_11b214
a_11b46c:
    add rsp, 0x18
a_11b470:
    pop rbx
a_11b471:
    pop rbp
a_11b472:
    ret
