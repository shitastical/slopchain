/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_118137, "ax"
    .globl f_sub_118137
f_sub_118137:
    .globl a_118137
a_118137:
    endbr64
a_11813b:
    push rbx
a_11813c:
    mov rbx, rcx
a_11813f:
    call a_11810b
a_118144:
    mov rdi, rax
a_118147:
    xor eax, eax
a_118149:
    test rdi, rdi
a_11814c:
    .byte 0x74
    .byte (a_118158 - . - 1) & 0xff
a_11814e:
    call qword ptr [rip + d_18a5d8]
a_118154:
    mov dword ptr [rbx], eax
a_118156:
    mov al, 1
a_118158:
    pop rbx
a_118159:
    ret
