/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_125e10, "ax"
    .globl f_overlay_sce_vsh_shell_top_125e10
f_overlay_sce_vsh_shell_top_125e10:
    .globl a_125e10
a_125e10:
    endbr64
a_125e14:
    push r14
a_125e16:
    push r13
a_125e18:
    push r12
a_125e1a:
    push rbp
a_125e1b:
    push rcx
a_125e1c:
    mov rdi, qword ptr [rip + d_18a9c0]
a_125e23:
    lea r12, [rip + d_1853a7]
a_125e2a:
    lea rdx, [rip + d_187046]
a_125e31:
    mov rsi, r12
a_125e34:
    call a_11e562
a_125e39:
    mov esi, 0xa
a_125e3e:
    mov rdi, rax
a_125e41:
    call a_11e90e
a_125e46:
    test rax, rax
a_125e49:
    .byte 0x0f, 0x84
    .long a_125f46 - . - 4
a_125e4f:
    mov rdi, rax
a_125e52:
    lea rsi, [rip + d_188822]
a_125e59:
    call a_13850a
a_125e5e:
    test rax, rax
a_125e61:
    mov rbp, rax
a_125e64:
    .byte 0x0f, 0x84
    .long a_125f46 - . - 4
a_125e6a:
    mov rdi, qword ptr [rip + d_18a9c0]
a_125e71:
    lea rdx, [rip + d_188834]
a_125e78:
    mov rsi, r12
a_125e7b:
    lea r14, [rip + d_188866]
a_125e82:
    call a_11e562
a_125e87:
    mov rdi, rbp
a_125e8a:
    lea rsi, [rip + d_188844]
a_125e91:
    call a_13850a
a_125e96:
    mov rsi, qword ptr [rip + d_18a958]
a_125e9d:
    lea rdx, [rip + d_188851]
a_125ea4:
    mov rdi, qword ptr [rip + d_18a9b0]
a_125eab:
    mov r12, rax
a_125eae:
    call a_11e562
a_125eb3:
    lea rdi, [rip + d_188858]
a_125eba:
    mov rbp, rax
a_125ebd:
    xor eax, eax
a_125ebf:
    call a_11e5a2
a_125ec4:
    mov rdi, qword ptr [rip + d_18a9c0]
a_125ecb:
    mov rdx, r12
a_125ece:
    mov r8, rax
a_125ed1:
    mov rcx, r14
a_125ed4:
    mov rsi, rbp
a_125ed7:
    call a_138cbb
a_125edc:
    test rax, rax
a_125edf:
    mov r12, rax
a_125ee2:
    .byte 0x74
    .byte (a_125f46 - . - 1) & 0xff
a_125ee4:
    lea rdi, [rip + d_188876]
a_125eeb:
    xor eax, eax
a_125eed:
    call a_11e5a2
a_125ef2:
    mov rdi, qword ptr [rip + d_18a9c0]
a_125ef9:
    mov rcx, r14
a_125efc:
    mov rdx, r12
a_125eff:
    mov rsi, rbp
a_125f02:
    mov r8, rax
a_125f05:
    call a_138cbb
a_125f0a:
    lea rdi, [rip + d_188884]
a_125f11:
    mov r13, rax
a_125f14:
    xor eax, eax
a_125f16:
    call a_11e5a2
a_125f1b:
    mov rdi, qword ptr [rip + d_18a9c0]
a_125f22:
    mov rdx, r12
a_125f25:
    mov rsi, rbp
a_125f28:
    mov rcx, r14
a_125f2b:
    mov r8, rax
a_125f2e:
    call a_138cbb
a_125f33:
    pop rdx
a_125f34:
    mov rdi, r13
a_125f37:
    pop rbp
a_125f38:
    mov rsi, rax
a_125f3b:
    pop r12
a_125f3d:
    pop r13
a_125f3f:
    pop r14
a_125f41:
    jmp a_125d52
a_125f46:
    pop rax
a_125f47:
    pop rbp
a_125f48:
    pop r12
a_125f4a:
    pop r13
a_125f4c:
    pop r14
a_125f4e:
    ret
