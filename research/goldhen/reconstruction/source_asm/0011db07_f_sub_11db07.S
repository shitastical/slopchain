/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11db07, "ax"
    .globl f_sub_11db07
f_sub_11db07:
    .globl a_11db07
a_11db07:
    push r15
a_11db09:
    push r14
a_11db0b:
    push r13
a_11db0d:
    push r12
a_11db0f:
    push rbp
a_11db10:
    mov rbp, rdi
a_11db13:
    push rbx
a_11db14:
    mov edi, 0x30
a_11db19:
    push rax
a_11db1a:
    mov r14, rsi
a_11db1d:
    mov r15d, edx
a_11db20:
    mov rbx, rcx
a_11db23:
    mov r13, r8
a_11db26:
    mov r12, r9
a_11db29:
    call a_11c085
a_11db2e:
    mov rdi, qword ptr [rip + d_18a948]
a_11db35:
    mov rsi, rbp
a_11db38:
    mov qword ptr [rax + 8], r14
a_11db3c:
    mov dword ptr [rax], r15d
a_11db3f:
    mov rdx, rax
a_11db42:
    mov byte ptr [rax + 0x10], 1
a_11db46:
    mov qword ptr [rax + 0x18], r13
a_11db4a:
    mov qword ptr [rax + 0x20], r12
a_11db4e:
    mov qword ptr [rax + 0x28], rbx
a_11db52:
    pop rcx
a_11db53:
    pop rbx
a_11db54:
    pop rbp
a_11db55:
    pop r12
a_11db57:
    pop r13
a_11db59:
    pop r14
a_11db5b:
    pop r15
a_11db5d:
    jmp a_11bd1f
