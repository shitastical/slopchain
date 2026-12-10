/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_125b10, "ax"
    .globl f_thread_gold_hen_monitor
f_thread_gold_hen_monitor:
    .globl a_125b10
a_125b10:
    endbr64
a_125b14:
    push rbp
a_125b15:
    sub rsp, 0x10
a_125b19:
    mov rbp, rsp
a_125b1c:
    mov rdi, rbp
a_125b1f:
    call qword ptr [rip + d_18a7c8]
a_125b25:
    mov rdi, rbp
a_125b28:
    mov esi, 0x80000
a_125b2d:
    call qword ptr [rip + d_18a7c0]
a_125b33:
    lea rdi, [rsp + 8]
a_125b38:
    mov rsi, rbp
a_125b3b:
    lea r8, [rip + d_188795]
a_125b42:
    xor ecx, ecx
a_125b44:
    lea rdx, [rip - 0x2e5]
a_125b4b:
    call qword ptr [rip + d_18a7b8]
a_125b51:
    add rsp, 0x10
a_125b55:
    pop rbp
a_125b56:
    ret
