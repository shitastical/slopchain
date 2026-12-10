/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1366bb, "ax"
    .globl f_sub_1366bb
f_sub_1366bb:
    .globl a_1366bb
a_1366bb:
    push r12
a_1366bd:
    push rbp
a_1366be:
    sub rsp, 0x48
a_1366c2:
    mov rbp, rdi
a_1366c5:
    mov r9, rcx
a_1366c8:
    xor eax, eax
a_1366ca:
    lea rdi, [rsp + 8]
a_1366cf:
    mov ecx, 0xe
a_1366d4:
    .byte 0xf3, 0xab
a_1366d6:
    lea r8, [rsp + 8]
a_1366db:
    mov rdi, rbp
a_1366de:
    mov rcx, r9
a_1366e1:
    call a_136100
a_1366e6:
    mov rdi, rbp
a_1366e9:
    mov r12d, eax
a_1366ec:
    call a_1309f9
a_1366f1:
    test eax, eax
a_1366f3:
    mov eax, 0xffffffe7
a_1366f8:
    cmove r12d, eax
a_1366fc:
    add rsp, 0x48
a_136700:
    mov eax, r12d
a_136703:
    pop rbp
a_136704:
    pop r12
a_136706:
    ret
