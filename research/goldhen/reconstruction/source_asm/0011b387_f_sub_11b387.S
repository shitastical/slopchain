/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11b387, "ax"
    .globl f_sub_11b387
f_sub_11b387:
    .globl a_11b387
a_11b387:
    endbr64
a_11b38b:
    push rbp
a_11b38c:
    push rbx
a_11b38d:
    sub rsp, 0x18
a_11b391:
    movsxd rbx, edi
a_11b394:
    lea rbp, [rsp + 8]
a_11b399:
    mov edx, 8
a_11b39e:
    mov rdi, rbp
a_11b3a1:
    xor esi, esi
a_11b3a3:
    call qword ptr [rip + d_18a650]
a_11b3a9:
    mov rsi, rbp
a_11b3ac:
    mov edi, 6
a_11b3b1:
    mov qword ptr [rsp + 8], rbx
a_11b3b6:
    call a_11b214
a_11b3bb:
    add rsp, 0x18
a_11b3bf:
    pop rbx
a_11b3c0:
    pop rbp
a_11b3c1:
    ret
