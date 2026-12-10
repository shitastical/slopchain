/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11ebe8, "ax"
    .globl f_monitor_util_info_sce
f_monitor_util_info_sce:
    .globl a_11ebe8
a_11ebe8:
    endbr64
a_11ebec:
    push r15
a_11ebee:
    push r14
a_11ebf0:
    push r13
a_11ebf2:
    push r12
a_11ebf4:
    push rbp
a_11ebf5:
    mov r12, rdi
a_11ebf8:
    sub rsp, 0x10
a_11ebfc:
    test rsi, rsi
a_11ebff:
    .byte 0x0f, 0x84
    .long a_11ecfa - . - 4
a_11ec05:
    mov rdi, qword ptr [rip + d_18a9c0]
a_11ec0c:
    mov r13, rsi
a_11ec0f:
    lea rdx, [rip + d_1872b5]
a_11ec16:
    lea rsi, [rip + d_185585]
a_11ec1d:
    call a_11e562
a_11ec22:
    test rax, rax
a_11ec25:
    mov r15, rax
a_11ec28:
    .byte 0x0f, 0x84
    .long a_11ecfa - . - 4
a_11ec2e:
    mov rdi, qword ptr [rip + d_18a9d0]
a_11ec35:
    mov rsi, rax
a_11ec38:
    call qword ptr [rip + d_18a450]
a_11ec3e:
    mov esi, 1
a_11ec43:
    lea rdi, [rip + d_1872d5]
a_11ec4a:
    mov rbp, rax
a_11ec4d:
    call qword ptr [rip + d_18a3f0]
a_11ec53:
    test rax, rax
a_11ec56:
    mov r14, rax
a_11ec59:
    .byte 0x0f, 0x84
    .long a_11ecfa - . - 4
a_11ec5f:
    mov rsi, r15
a_11ec62:
    mov rdi, rax
a_11ec65:
    call qword ptr [rip + d_18a3e0]
a_11ec6b:
    mov rdi, r14
a_11ec6e:
    mov r15, rax
a_11ec71:
    call qword ptr [rip + d_18a3e8]
a_11ec77:
    test r15, r15
a_11ec7a:
    .byte 0x74
    .byte (a_11ecfa - . - 1) & 0xff
a_11ec7c:
    mov qword ptr [rsp + 8], r13
a_11ec81:
    xor ecx, ecx
a_11ec83:
    lea rdx, [rsp + 8]
a_11ec88:
    mov rsi, rbp
a_11ec8b:
    mov rdi, r15
a_11ec8e:
    call qword ptr [rip + d_18a480]
a_11ec94:
    test rbp, rbp
a_11ec97:
    .byte 0x74
    .byte (a_11ecfa - . - 1) & 0xff
a_11ec99:
    mov rdi, r13
a_11ec9c:
    call qword ptr [rip + d_18a3f8]
a_11eca2:
    lea rsi, [rip + d_188777]
a_11eca9:
    mov rdi, rbp
a_11ecac:
    mov r14, qword ptr [rip + d_18a3f8]
a_11ecb3:
    mov r13, rax
a_11ecb6:
    mov qword ptr [r12], rax
a_11ecba:
    call a_138095
a_11ecbf:
    mov rdi, rax
a_11ecc2:
    call r14
a_11ecc5:
    lea rsi, [rip + d_1872e4]
a_11eccc:
    mov rdi, rbp
a_11eccf:
    mov r14, qword ptr [rip + d_18a3f8]
a_11ecd6:
    mov qword ptr [r12 + 0x10], rax
a_11ecdb:
    call a_138095
a_11ece0:
    mov rdi, rax
a_11ece3:
    call r14
a_11ece6:
    xor esi, esi
a_11ece8:
    mov rdi, r13
a_11eceb:
    mov qword ptr [r12 + 0x18], rax
a_11ecf0:
    call a_11af54
a_11ecf5:
    mov qword ptr [r12 + 8], rax
a_11ecfa:
    add rsp, 0x10
a_11ecfe:
    mov rax, r12
a_11ed01:
    pop rbp
a_11ed02:
    pop r12
a_11ed04:
    pop r13
a_11ed06:
    pop r14
a_11ed08:
    pop r15
a_11ed0a:
    ret
