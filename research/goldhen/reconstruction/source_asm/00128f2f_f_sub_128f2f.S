/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_128f2f, "ax"
    .globl f_sub_128f2f
f_sub_128f2f:
    .globl a_128f2f
a_128f2f:
    endbr64
a_128f33:
    push rbp
a_128f34:
    push rbx
a_128f35:
    mov rbp, rdx
a_128f38:
    push rax
a_128f39:
    mov rbx, rdi
a_128f3c:
    call a_128a8e
a_128f41:
    pop rcx
a_128f42:
    lea rdi, [rbx + 0xf0]
a_128f49:
    mov rsi, rbp
a_128f4c:
    pop rbx
a_128f4d:
    pop rbp
a_128f4e:
    mov edx, 0x10
a_128f53:
    jmp qword ptr [rip + d_18a658]
