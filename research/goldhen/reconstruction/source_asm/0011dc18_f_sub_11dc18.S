/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11dc18, "ax"
    .globl f_sub_11dc18
f_sub_11dc18:
    .globl a_11dc18
a_11dc18:
    push r13
a_11dc1a:
    push r12
a_11dc1c:
    push rbp
a_11dc1d:
    mov rbp, rdi
a_11dc20:
    push rbx
a_11dc21:
    mov edi, 0x30
a_11dc26:
    push rax
a_11dc27:
    mov rbx, rsi
a_11dc2a:
    mov r13, rdx
a_11dc2d:
    mov r12, rcx
a_11dc30:
    call a_11c085
a_11dc35:
    mov rdi, qword ptr [rip + d_18a948]
a_11dc3c:
    mov rsi, rbp
a_11dc3f:
    mov dword ptr [rax], 0
a_11dc45:
    mov byte ptr [rax + 0x10], 1
a_11dc49:
    mov rdx, rax
a_11dc4c:
    mov qword ptr [rax + 0x18], r13
a_11dc50:
    mov qword ptr [rax + 0x20], r12
a_11dc54:
    mov qword ptr [rax + 0x28], rbx
a_11dc58:
    pop rcx
a_11dc59:
    pop rbx
a_11dc5a:
    pop rbp
a_11dc5b:
    pop r12
a_11dc5d:
    pop r13
a_11dc5f:
    jmp a_11bd1f
