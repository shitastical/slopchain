/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_126c58, "ax"
    .globl f_shellui_sce_vsh_shell_settings
f_shellui_sce_vsh_shell_settings:
    .globl a_126c58
a_126c58:
    endbr64
a_126c5c:
    push r15
a_126c5e:
    push r14
a_126c60:
    push r13
a_126c62:
    push r12
a_126c64:
    push rbp
a_126c65:
    push rbx
a_126c66:
    mov rbx, rdi
a_126c69:
    push r8
a_126c6b:
    mov rdi, qword ptr [rip + d_18a9c0]
a_126c72:
    mov r15, rsi
a_126c75:
    mov r14, rdx
a_126c78:
    lea rsi, [rip + d_1876b9]
a_126c7f:
    lea rdx, [rip + d_188b58]
a_126c86:
    mov r13, rcx
a_126c89:
    call a_11e562
a_126c8e:
    mov rdi, rax
a_126c91:
    mov rbp, rax
a_126c94:
    call a_11e56c
a_126c99:
    mov r12, rax
a_126c9c:
    mov rdi, rax
a_126c9f:
    call qword ptr [rip + d_18a420]
a_126ca5:
    mov rdi, rbx
a_126ca8:
    xor eax, eax
a_126caa:
    call a_11e5a2
a_126caf:
    lea rdx, [rip + d_187d6e]
a_126cb6:
    mov rsi, r12
a_126cb9:
    mov rcx, rax
a_126cbc:
    mov rdi, rbp
a_126cbf:
    call a_1381ec
a_126cc4:
    mov rdi, r15
a_126cc7:
    xor eax, eax
a_126cc9:
    call a_11e5a2
a_126cce:
    lea rdx, [rip + d_188777]
a_126cd5:
    mov rsi, r12
a_126cd8:
    mov rcx, rax
a_126cdb:
    mov rdi, rbp
a_126cde:
    call a_1381ec
a_126ce3:
    test r14, r14
a_126ce6:
    .byte 0x74
    .byte (a_126d07 - . - 1) & 0xff
a_126ce8:
    mov rdi, r14
a_126ceb:
    xor eax, eax
a_126ced:
    call a_11e5a2
a_126cf2:
    lea rdx, [rip + d_188771]
a_126cf9:
    mov rsi, r12
a_126cfc:
    mov rcx, rax
a_126cff:
    mov rdi, rbp
a_126d02:
    call a_1381ec
a_126d07:
    test r13, r13
a_126d0a:
    .byte 0x74
    .byte (a_126d2b - . - 1) & 0xff
a_126d0c:
    mov rdi, r13
a_126d0f:
    xor eax, eax
a_126d11:
    call a_11e5a2
a_126d16:
    lea rdx, [rip + d_1888ec]
a_126d1d:
    mov rsi, r12
a_126d20:
    mov rcx, rax
a_126d23:
    mov rdi, rbp
a_126d26:
    call a_1381ec
a_126d2b:
    pop rdx
a_126d2c:
    mov rax, r12
a_126d2f:
    pop rbx
a_126d30:
    pop rbp
a_126d31:
    pop r12
a_126d33:
    pop r13
a_126d35:
    pop r14
a_126d37:
    pop r15
a_126d39:
    ret
