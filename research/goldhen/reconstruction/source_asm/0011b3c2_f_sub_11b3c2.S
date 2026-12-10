/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11b3c2, "ax"
    .globl f_sub_11b3c2
f_sub_11b3c2:
    .globl a_11b3c2
a_11b3c2:
    endbr64
a_11b3c6:
    push rbp
a_11b3c7:
    push rbx
a_11b3c8:
    sub rsp, 0x18
a_11b3cc:
    movsxd rbx, edi
a_11b3cf:
    lea rbp, [rsp + 8]
a_11b3d4:
    mov edx, 8
a_11b3d9:
    mov rdi, rbp
a_11b3dc:
    xor esi, esi
a_11b3de:
    call qword ptr [rip + d_18a650]
a_11b3e4:
    mov rsi, rbp
a_11b3e7:
    mov edi, 8
a_11b3ec:
    mov qword ptr [rsp + 8], rbx
a_11b3f1:
    call a_11b214
a_11b3f6:
    add rsp, 0x18
a_11b3fa:
    pop rbx
a_11b3fb:
    pop rbp
a_11b3fc:
    ret
