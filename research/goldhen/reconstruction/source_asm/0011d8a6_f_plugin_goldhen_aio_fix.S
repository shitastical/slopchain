/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11d8a6, "ax"
    .globl f_plugin_goldhen_aio_fix
f_plugin_goldhen_aio_fix:
a_11d8a6:
    endbr64
a_11d8aa:
    push r13
a_11d8ac:
    push r12
a_11d8ae:
    push rbp
a_11d8af:
    mov rbp, rdi
a_11d8b2:
    movzx edi, byte ptr [rip + d_18aa8c]
a_11d8b9:
    mov r13, rdx
a_11d8bc:
    mov r12, rsi
a_11d8bf:
    call a_11b438
a_11d8c4:
    movzx edx, byte ptr [rip + d_18aa8c]
a_11d8cb:
    cmp eax, edx
a_11d8cd:
    .byte 0x74
    .byte (a_11d8e4 - . - 1) & 0xff
a_11d8cf:
    test eax, eax
a_11d8d1:
    lea rdi, [rip + d_1868a3]
a_11d8d8:
    setne byte ptr [rip + d_18aa8c]
a_11d8df:
    call a_1272e0
a_11d8e4:
    mov rdx, r13
a_11d8e7:
    mov rsi, r12
a_11d8ea:
    mov rdi, rbp
a_11d8ed:
    pop rbp
a_11d8ee:
    pop r12
a_11d8f0:
    pop r13
a_11d8f2:
    jmp a_122ca8
