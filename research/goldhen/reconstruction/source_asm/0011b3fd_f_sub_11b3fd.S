/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11b3fd, "ax"
    .globl f_sub_11b3fd
f_sub_11b3fd:
    .globl a_11b3fd
a_11b3fd:
    endbr64
a_11b401:
    push rbp
a_11b402:
    push rbx
a_11b403:
    sub rsp, 0x18
a_11b407:
    movsxd rbx, edi
a_11b40a:
    lea rbp, [rsp + 8]
a_11b40f:
    mov edx, 8
a_11b414:
    mov rdi, rbp
a_11b417:
    xor esi, esi
a_11b419:
    call qword ptr [rip + d_18a650]
a_11b41f:
    mov rsi, rbp
a_11b422:
    mov edi, 9
a_11b427:
    mov qword ptr [rsp + 8], rbx
a_11b42c:
    call a_11b214
a_11b431:
    add rsp, 0x18
a_11b435:
    pop rbx
a_11b436:
    pop rbp
a_11b437:
    ret
