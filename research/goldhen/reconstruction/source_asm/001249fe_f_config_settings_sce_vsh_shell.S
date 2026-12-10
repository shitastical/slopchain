/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1249fe, "ax"
    .globl f_config_settings_sce_vsh_shell
f_config_settings_sce_vsh_shell:
a_1249fe:
    endbr64
a_124a02:
    push r14
a_124a04:
    push r13
a_124a06:
    push r12
a_124a08:
    push rbp
a_124a09:
    sub rsp, 0x28
a_124a0d:
    mov r13, rdi
a_124a10:
    mov rdi, qword ptr [rip + d_18a9c0]
a_124a17:
    lea rdx, [rip + d_18843e]
a_124a1e:
    lea rsi, [rip + d_188452]
a_124a25:
    call a_11e562
a_124a2a:
    lea rdi, [rip + d_1886af]
a_124a31:
    mov r12, rax
a_124a34:
    xor eax, eax
a_124a36:
    call a_11e5a2
a_124a3b:
    mov rdi, qword ptr [rip + d_18a9c0]
a_124a42:
    mov ecx, 1
a_124a47:
    lea rdx, [rip + d_185309]
a_124a4e:
    mov rsi, r12
a_124a51:
    mov rbp, rax
a_124a54:
    call a_11e7be
a_124a59:
    test rax, rax
a_124a5c:
    .byte 0x0f, 0x84
    .long a_124bc3 - . - 4
a_124a62:
    test r13, r13
a_124a65:
    .byte 0x74
    .byte (a_124a71 - . - 1) & 0xff
a_124a67:
    mov rsi, rbp
a_124a6a:
    mov rdi, r13
a_124a6d:
    call rax
a_124a6f:
    .byte 0xeb
    .byte (a_124a76 - . - 1) & 0xff
a_124a71:
    mov rdi, rbp
a_124a74:
    call rax
a_124a76:
    test rax, rax
a_124a79:
    mov rbp, rax
a_124a7c:
    .byte 0x0f, 0x84
    .long a_124bc3 - . - 4
a_124a82:
    mov rdi, qword ptr [rip + d_18a9c0]
a_124a89:
    lea rdx, [rip + d_187768]
a_124a90:
    lea rsi, [rip + d_1876b9]
a_124a97:
    xor r12d, r12d
a_124a9a:
    call a_11e562
a_124a9f:
    test r13, r13
a_124aa2:
    mov r14, rax
a_124aa5:
    .byte 0x74
    .byte (a_124ae7 - . - 1) & 0xff
a_124aa7:
    mov r12, qword ptr [r13]
a_124aab:
    test r12, r12
a_124aae:
    .byte 0x74
    .byte (a_124ae7 - . - 1) & 0xff
a_124ab0:
    mov r12, qword ptr [r12]
a_124ab4:
    test r12, r12
a_124ab7:
    .byte 0x74
    .byte (a_124ae7 - . - 1) & 0xff
a_124ab9:
    mov rdi, r12
a_124abc:
    lea rsi, [rip + d_1886b8]
a_124ac3:
    call qword ptr [rip + d_18a498]
a_124ac9:
    test rax, rax
a_124acc:
    mov r12, rax
a_124acf:
    .byte 0x74
    .byte (a_124ae7 - . - 1) & 0xff
a_124ad1:
    lea rdx, [rsp + 0x18]
a_124ad6:
    mov rsi, rax
a_124ad9:
    mov rdi, r13
a_124adc:
    call qword ptr [rip + d_18a408]
a_124ae2:
    mov r12, qword ptr [rsp + 0x18]
a_124ae7:
    mov rdi, rbp
a_124aea:
    call qword ptr [rip + d_18a3f8]
a_124af0:
    lea rsi, [rip + d_188075]
a_124af7:
    mov rbp, rax
a_124afa:
    mov rdi, rax
a_124afd:
    call qword ptr [rip + d_18a638]
a_124b03:
    test eax, eax
a_124b05:
    .byte 0x75
    .byte (a_124b21 - . - 1) & 0xff
a_124b07:
    lea rdi, [rip + d_1886c2]
a_124b0e:
    call a_11e5a2
a_124b13:
    lea rdi, [rip + d_1880bc]
a_124b1a:
    mov qword ptr [rsp + 8], rax
a_124b1f:
    .byte 0xeb
    .byte (a_124b4d - . - 1) & 0xff
a_124b21:
    lea rsi, [rip + d_18818c]
a_124b28:
    mov rdi, rbp
a_124b2b:
    call qword ptr [rip + d_18a638]
a_124b31:
    test eax, eax
a_124b33:
    .byte 0x75
    .byte (a_124b8c - . - 1) & 0xff
a_124b35:
    lea rdi, [rip + d_1885ae]
a_124b3c:
    call a_11e5a2
a_124b41:
    lea rdi, [rip + d_188102]
a_124b48:
    mov qword ptr [rsp + 8], rax
a_124b4d:
    xor eax, eax
a_124b4f:
    call a_11e5a2
a_124b54:
    mov rdi, qword ptr [rip + d_18a9c0]
a_124b5b:
    mov rdx, r12
a_124b5e:
    mov r8, rax
a_124b61:
    push rax
a_124b62:
    push 1
a_124b64:
    mov r9, qword ptr [rsp + 0x18]
a_124b69:
    mov rsi, r14
a_124b6c:
    lea rcx, [rip + d_1886d2]
a_124b73:
    call a_139033
a_124b78:
    add rsp, 0x38
a_124b7c:
    mov rdi, rbp
a_124b7f:
    pop rbp
a_124b80:
    pop r12
a_124b82:
    pop r13
a_124b84:
    pop r14
a_124b86:
    jmp qword ptr [rip + d_18a3c8]
a_124b8c:
    lea rsi, [rip + d_18863f]
a_124b93:
    mov rdi, rbp
a_124b96:
    call qword ptr [rip + d_18a638]
a_124b9c:
    test eax, eax
a_124b9e:
    .byte 0x75
    .byte (a_124bba - . - 1) & 0xff
a_124ba0:
    lea rdi, [rip + d_188573]
a_124ba7:
    call a_11e5a2
a_124bac:
    lea rdi, [rip + d_18814e]
a_124bb3:
    mov qword ptr [rsp + 8], rax
a_124bb8:
    .byte 0xeb
    .byte (a_124b4d - . - 1) & 0xff
a_124bba:
    mov rdi, rbp
a_124bbd:
    call qword ptr [rip + d_18a3c8]
a_124bc3:
    mov rax, qword ptr [rip + d_18ab30]
a_124bca:
    mov rdi, r13
a_124bcd:
    mov rax, qword ptr [rax + 8]
a_124bd1:
    add rsp, 0x28
a_124bd5:
    pop rbp
a_124bd6:
    pop r12
a_124bd8:
    pop r13
a_124bda:
    pop r14
a_124bdc:
    jmp rax
