/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11db62, "ax"
    .globl f_sub_11db62
f_sub_11db62:
    .globl a_11db62
a_11db62:
    push r15
a_11db64:
    push r14
a_11db66:
    push r13
a_11db68:
    push r12
a_11db6a:
    push rbp
a_11db6b:
    mov rbp, rdi
a_11db6e:
    push rbx
a_11db6f:
    mov edi, 0x30
a_11db74:
    push rax
a_11db75:
    mov r14, rsi
a_11db78:
    mov r15d, edx
a_11db7b:
    mov rbx, rcx
a_11db7e:
    mov r13, r8
a_11db81:
    mov r12, r9
a_11db84:
    call a_11c085
a_11db89:
    mov rdi, qword ptr [rip + d_18a948]
a_11db90:
    mov rsi, rbp
a_11db93:
    mov qword ptr [rax + 8], r14
a_11db97:
    mov dword ptr [rax], r15d
a_11db9a:
    mov rdx, rax
a_11db9d:
    mov byte ptr [rax + 0x10], 1
a_11dba1:
    mov qword ptr [rax + 0x18], r13
a_11dba5:
    mov qword ptr [rax + 0x20], r12
a_11dba9:
    mov qword ptr [rax + 0x28], rbx
a_11dbad:
    pop rcx
a_11dbae:
    pop rbx
a_11dbaf:
    pop rbp
a_11dbb0:
    pop r12
a_11dbb2:
    pop r13
a_11dbb4:
    pop r14
a_11dbb6:
    pop r15
a_11dbb8:
    jmp a_11bd1f
