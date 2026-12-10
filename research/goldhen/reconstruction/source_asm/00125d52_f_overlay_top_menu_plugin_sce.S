/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_125d52, "ax"
    .globl f_overlay_top_menu_plugin_sce
f_overlay_top_menu_plugin_sce:
    .globl a_125d52
a_125d52:
    endbr64
a_125d56:
    test rdi, rdi
a_125d59:
    .byte 0x0f, 0x84
    .long a_125e0f - . - 4
a_125d5f:
    push r13
a_125d61:
    xor eax, eax
a_125d63:
    push r12
a_125d65:
    push rbp
a_125d66:
    mov rbp, rdi
a_125d69:
    lea rdi, [rip + d_1887ec]
a_125d70:
    mov r12, rsi
a_125d73:
    call a_11e5a2
a_125d78:
    mov rcx, rax
a_125d7b:
    mov rax, qword ptr [rbp]
a_125d7f:
    test rax, rax
a_125d82:
    .byte 0x74
    .byte (a_125d9b - . - 1) & 0xff
a_125d84:
    mov rdi, qword ptr [rax]
a_125d87:
    test rdi, rdi
a_125d8a:
    .byte 0x74
    .byte (a_125d9b - . - 1) & 0xff
a_125d8c:
    lea rdx, [rip + d_188dc3]
a_125d93:
    mov rsi, rbp
a_125d96:
    call a_1381ec
a_125d9b:
    test r12, r12
a_125d9e:
    .byte 0x74
    .byte (a_125e09 - . - 1) & 0xff
a_125da0:
    mov rdi, qword ptr [rip + d_18a9c0]
a_125da7:
    lea rdx, [rip + d_1887fe]
a_125dae:
    lea rsi, [rip + d_1853a7]
a_125db5:
    call a_11e562
a_125dba:
    lea rsi, [rip + d_187cca]
a_125dc1:
    lea rdi, [rip + d_1887e2]
a_125dc8:
    mov r13, rax
a_125dcb:
    xor eax, eax
a_125dcd:
    call a_11e5a2
a_125dd2:
    mov rdi, qword ptr [rip + d_18a9c0]
a_125dd9:
    mov ecx, 5
a_125dde:
    lea rdx, [rip + d_18880c]
a_125de5:
    mov rsi, r13
a_125de8:
    mov rbp, rax
a_125deb:
    call a_11e7be
a_125df0:
    test rax, rax
a_125df3:
    .byte 0x74
    .byte (a_125e09 - . - 1) & 0xff
a_125df5:
    mov rsi, rbp
a_125df8:
    mov rdi, r12
a_125dfb:
    pop rbp
a_125dfc:
    xor r8d, r8d
a_125dff:
    pop r12
a_125e01:
    xor ecx, ecx
a_125e03:
    pop r13
a_125e05:
    xor edx, edx
a_125e07:
    jmp rax
a_125e09:
    pop rbp
a_125e0a:
    pop r12
a_125e0c:
    pop r13
a_125e0e:
    ret
a_125e0f:
    ret
