/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_126d3a, "ax"
    .globl f_shellui_sce_vsh_shell_settings_126d3a
f_shellui_sce_vsh_shell_settings_126d3a:
a_126d3a:
    endbr64
a_126d3e:
    push r15
a_126d40:
    push r14
a_126d42:
    push r13
a_126d44:
    push r12
a_126d46:
    push rbp
a_126d47:
    push rbx
a_126d48:
    sub rsp, 0x18
a_126d4c:
    mov rbx, rsi
a_126d4f:
    mov qword ptr [rsp + 8], rdi
a_126d54:
    mov rdi, qword ptr [rip + d_18a9c0]
a_126d5b:
    lea rsi, [rip + d_1876b9]
a_126d62:
    mov r13, rdx
a_126d65:
    lea rdx, [rip + d_188b6a]
a_126d6c:
    mov r14, r8
a_126d6f:
    mov r15, rcx
a_126d72:
    call a_11e562
a_126d77:
    mov rdi, rax
a_126d7a:
    mov rbp, rax
a_126d7d:
    call a_11e56c
a_126d82:
    mov r12, rax
a_126d85:
    mov rdi, rax
a_126d88:
    call qword ptr [rip + d_18a420]
a_126d8e:
    mov rdi, qword ptr [rsp + 8]
a_126d93:
    xor eax, eax
a_126d95:
    call a_11e5a2
a_126d9a:
    lea rdx, [rip + d_187d6e]
a_126da1:
    mov rsi, r12
a_126da4:
    mov rcx, rax
a_126da7:
    mov rdi, rbp
a_126daa:
    call a_1381ec
a_126daf:
    mov rdi, rbx
a_126db2:
    xor eax, eax
a_126db4:
    call a_11e5a2
a_126db9:
    lea rdx, [rip + d_188777]
a_126dc0:
    mov rsi, r12
a_126dc3:
    mov rcx, rax
a_126dc6:
    mov rdi, rbp
a_126dc9:
    call a_1381ec
a_126dce:
    test r13, r13
a_126dd1:
    .byte 0x74
    .byte (a_126df2 - . - 1) & 0xff
a_126dd3:
    mov rdi, r13
a_126dd6:
    xor eax, eax
a_126dd8:
    call a_11e5a2
a_126ddd:
    lea rdx, [rip + d_188771]
a_126de4:
    mov rsi, r12
a_126de7:
    mov rcx, rax
a_126dea:
    mov rdi, rbp
a_126ded:
    call a_1381ec
a_126df2:
    mov rdi, r15
a_126df5:
    xor eax, eax
a_126df7:
    call a_11e5a2
a_126dfc:
    mov rsi, r12
a_126dff:
    lea rdx, [rip + d_1888ec]
a_126e06:
    mov rcx, rax
a_126e09:
    mov rdi, rbp
a_126e0c:
    call a_1381ec
a_126e11:
    mov rdi, r14
a_126e14:
    xor eax, eax
a_126e16:
    call a_11e5a2
a_126e1b:
    mov rsi, r12
a_126e1e:
    mov rdi, rbp
a_126e21:
    mov rcx, rax
a_126e24:
    lea rdx, [rip + d_188e39]
a_126e2b:
    call a_1381ec
a_126e30:
    add rsp, 0x18
a_126e34:
    mov rax, r12
a_126e37:
    pop rbx
a_126e38:
    pop rbp
a_126e39:
    pop r12
a_126e3b:
    pop r13
a_126e3d:
    pop r14
a_126e3f:
    pop r15
a_126e41:
    ret
