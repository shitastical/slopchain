/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_126e42, "ax"
    .globl f_shellui_sce_vsh_shell_settings_126e42
f_shellui_sce_vsh_shell_settings_126e42:
    .globl a_126e42
a_126e42:
    endbr64
a_126e46:
    push r14
a_126e48:
    push r13
a_126e4a:
    mov r14, rdi
a_126e4d:
    push r12
a_126e4f:
    push rbp
a_126e50:
    push rax
a_126e51:
    mov rdi, qword ptr [rip + d_18a9c0]
a_126e58:
    lea rbp, [rip + d_1876b9]
a_126e5f:
    mov r13, rsi
a_126e62:
    lea rdx, [rip + d_188b7a]
a_126e69:
    mov rsi, rbp
a_126e6c:
    call a_11e562
a_126e71:
    mov rdi, qword ptr [rip + d_18a9c0]
a_126e78:
    mov rsi, rbp
a_126e7b:
    lea rdx, [rip + d_188bb0]
a_126e82:
    mov r12, rax
a_126e85:
    call a_11e562
a_126e8a:
    mov rdi, r12
a_126e8d:
    mov rbp, rax
a_126e90:
    call a_11e56c
a_126e95:
    mov r12, rax
a_126e98:
    mov rdi, rax
a_126e9b:
    call qword ptr [rip + d_18a420]
a_126ea1:
    mov rdi, r14
a_126ea4:
    xor eax, eax
a_126ea6:
    call a_11e5a2
a_126eab:
    mov rsi, r12
a_126eae:
    lea rdx, [rip + d_187d6e]
a_126eb5:
    mov rcx, rax
a_126eb8:
    mov rdi, rbp
a_126ebb:
    call a_1381ec
a_126ec0:
    mov rdi, r13
a_126ec3:
    xor eax, eax
a_126ec5:
    call a_11e5a2
a_126eca:
    lea rdx, [rip + d_188777]
a_126ed1:
    mov rsi, r12
a_126ed4:
    mov rcx, rax
a_126ed7:
    mov rdi, rbp
a_126eda:
    call a_1381ec
a_126edf:
    pop rdx
a_126ee0:
    mov rax, r12
a_126ee3:
    pop rbp
a_126ee4:
    pop r12
a_126ee6:
    pop r13
a_126ee8:
    pop r14
a_126eea:
    ret
