/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11dbbd, "ax"
    .globl f_sub_11dbbd
f_sub_11dbbd:
    .globl a_11dbbd
a_11dbbd:
    push r15
a_11dbbf:
    push r14
a_11dbc1:
    push r13
a_11dbc3:
    push r12
a_11dbc5:
    push rbp
a_11dbc6:
    mov rbp, rdi
a_11dbc9:
    push rbx
a_11dbca:
    mov edi, 0x30
a_11dbcf:
    push rax
a_11dbd0:
    mov r14, rsi
a_11dbd3:
    mov r15d, edx
a_11dbd6:
    mov rbx, rcx
a_11dbd9:
    mov r13, r8
a_11dbdc:
    mov r12, r9
a_11dbdf:
    call a_11c085
a_11dbe4:
    mov rdi, qword ptr [rip + d_18a948]
a_11dbeb:
    mov rsi, rbp
a_11dbee:
    mov qword ptr [rax + 8], r14
a_11dbf2:
    mov dword ptr [rax], r15d
a_11dbf5:
    mov rdx, rax
a_11dbf8:
    mov byte ptr [rax + 0x10], 1
a_11dbfc:
    mov qword ptr [rax + 0x18], r13
a_11dc00:
    mov qword ptr [rax + 0x20], r12
a_11dc04:
    mov qword ptr [rax + 0x28], rbx
a_11dc08:
    pop rcx
a_11dc09:
    pop rbx
a_11dc0a:
    pop rbp
a_11dc0b:
    pop r12
a_11dc0d:
    pop r13
a_11dc0f:
    pop r14
a_11dc11:
    pop r15
a_11dc13:
    jmp a_11bd1f
