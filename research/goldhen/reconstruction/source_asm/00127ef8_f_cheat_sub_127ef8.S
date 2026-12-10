/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_127ef8, "ax"
    .globl f_cheat_sub_127ef8
f_cheat_sub_127ef8:
    .globl a_127ef8
a_127ef8:
    endbr64
a_127efc:
    push r15
a_127efe:
    push r14
a_127f00:
    push r13
a_127f02:
    push r12
a_127f04:
    push rbp
a_127f05:
    push rbx
a_127f06:
    sub rsp, 0x28
a_127f0a:
    mov r14, rsi
a_127f0d:
    mov r13, rdx
a_127f10:
    mov rbx, qword ptr [rip + d_18a698]
a_127f17:
    mov r12, rdi
a_127f1a:
    call qword ptr [rip + d_18a628]
a_127f20:
    lea rdi, [rax + rax]
a_127f24:
    call rbx
a_127f26:
    mov rdi, r14
a_127f29:
    mov rbp, rax
a_127f2c:
    call qword ptr [rip + d_18a628]
a_127f32:
    mov rdi, r13
a_127f35:
    mov r15, rbp
a_127f38:
    mov qword ptr [rsp + 8], rax
a_127f3d:
    call qword ptr [rip + d_18a628]
a_127f43:
    mov r8, r12
a_127f46:
    mov rbx, rax
a_127f49:
    mov qword ptr [rsp + 0x10], r8
a_127f4e:
    mov rdi, r8
a_127f51:
    mov rsi, r14
a_127f54:
    call qword ptr [rip + d_18a4d0]
a_127f5a:
    mov r8, qword ptr [rsp + 0x10]
a_127f5f:
    test rax, rax
a_127f62:
    .byte 0x75
    .byte (a_127f93 - . - 1) & 0xff
a_127f64:
    mov rsi, r8
a_127f67:
    mov rdi, r15
a_127f6a:
    call qword ptr [rip + d_18a620]
a_127f70:
    mov rdi, r12
a_127f73:
    mov rsi, rbp
a_127f76:
    call qword ptr [rip + d_18a620]
a_127f7c:
    add rsp, 0x28
a_127f80:
    mov rdi, rbp
a_127f83:
    pop rbx
a_127f84:
    pop rbp
a_127f85:
    pop r12
a_127f87:
    pop r13
a_127f89:
    pop r14
a_127f8b:
    pop r15
a_127f8d:
    jmp qword ptr [rip + d_18a690]
a_127f93:
    mov rdx, rax
a_127f96:
    mov rsi, r8
a_127f99:
    sub rdx, r8
a_127f9c:
    mov rdi, r15
a_127f9f:
    mov qword ptr [rsp + 0x10], rdx
a_127fa4:
    mov qword ptr [rsp + 0x18], rax
a_127fa9:
    call qword ptr [rip + d_18a658]
a_127faf:
    mov rdx, qword ptr [rsp + 0x10]
a_127fb4:
    mov rsi, r13
a_127fb7:
    add r15, rdx
a_127fba:
    mov rdx, rbx
a_127fbd:
    mov rdi, r15
a_127fc0:
    add r15, rbx
a_127fc3:
    call qword ptr [rip + d_18a658]
a_127fc9:
    mov rax, qword ptr [rsp + 8]
a_127fce:
    mov rcx, qword ptr [rsp + 0x18]
a_127fd3:
    lea r8, [rcx + rax]
a_127fd7:
    .byte 0xe9
    .long a_127f49 - . - 4
