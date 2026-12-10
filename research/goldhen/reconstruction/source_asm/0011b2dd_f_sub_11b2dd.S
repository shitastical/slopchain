/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11b2dd, "ax"
    .globl f_sub_11b2dd
f_sub_11b2dd:
    .globl a_11b2dd
a_11b2dd:
    endbr64
a_11b2e1:
    push rbp
a_11b2e2:
    push rbx
a_11b2e3:
    sub rsp, 0x18
a_11b2e7:
    mov rbx, rdi
a_11b2ea:
    lea rbp, [rsp + 8]
a_11b2ef:
    mov edx, 8
a_11b2f4:
    mov rdi, rbp
a_11b2f7:
    xor esi, esi
a_11b2f9:
    call qword ptr [rip + d_18a650]
a_11b2ff:
    mov rsi, rbp
a_11b302:
    mov edi, 4
a_11b307:
    mov qword ptr [rsp + 8], rbx
a_11b30c:
    call a_11b214
a_11b311:
    add rsp, 0x18
a_11b315:
    pop rbx
a_11b316:
    pop rbp
a_11b317:
    ret
