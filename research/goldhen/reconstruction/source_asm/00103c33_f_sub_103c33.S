/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_103c33, "ax"
    .globl f_sub_103c33
f_sub_103c33:
    .globl a_103c33
a_103c33:
    endbr64
a_103c37:
    push r15
a_103c39:
    push r14
a_103c3b:
    push r13
a_103c3d:
    push r12
a_103c3f:
    push rbp
a_103c40:
    push rbx
a_103c41:
    sub rsp, 0x58
a_103c45:
    mov rbp, r8
a_103c48:
    mov r8, qword ptr gs:[0]
a_103c51:
    test rdi, rdi
a_103c54:
    mov eax, 1
a_103c59:
    .byte 0x0f, 0x84
    .long a_103d1b - . - 4
a_103c5f:
    test rdx, rdx
a_103c62:
    mov rbx, rdx
a_103c65:
    .byte 0x75
    .byte (a_103c7f - . - 1) & 0xff
a_103c67:
    xor eax, eax
a_103c69:
    test rbp, rbp
a_103c6c:
    .byte 0x0f, 0x84
    .long a_103d1b - . - 4
a_103c72:
    mov qword ptr [rbp], 0
a_103c7a:
    .byte 0xe9
    .long a_103d1b - . - 4
a_103c7f:
    mov r15, rcx
a_103c82:
    lea rcx, [rsp + 0x10]
a_103c87:
    mov r13d, r9d
a_103c8a:
    mov qword ptr [rsp + 8], r8
a_103c8f:
    mov qword ptr [rsp], rcx
a_103c93:
    mov r12, rdi
a_103c96:
    mov r14, rsi
a_103c99:
    mov rdi, rcx
a_103c9c:
    xor esi, esi
a_103c9e:
    mov edx, 0x10
a_103ca3:
    call qword ptr [rip + 0x98cbf]
a_103ca9:
    mov qword ptr [rsp + 0x10], r15
a_103cae:
    lea r15, [rsp + 0x20]
a_103cb3:
    mov qword ptr [rsp + 0x18], rbx
a_103cb8:
    xor esi, esi
a_103cba:
    mov edx, 0x30
a_103cbf:
    mov rdi, r15
a_103cc2:
    call qword ptr [rip + 0x98ca0]
a_103cc8:
    mov rcx, qword ptr [rsp]
a_103ccc:
    xor eax, eax
a_103cce:
    mov r8, qword ptr [rsp + 8]
a_103cd3:
    test r13d, r13d
a_103cd6:
    setne al
a_103cd9:
    mov dword ptr [rsp + 0x28], 1
a_103ce1:
    mov rsi, r15
a_103ce4:
    mov qword ptr [rsp + 0x20], rcx
a_103ce9:
    mov rdi, r12
a_103cec:
    mov qword ptr [rsp + 0x30], r14
a_103cf1:
    mov qword ptr [rsp + 0x38], rbx
a_103cf6:
    mov dword ptr [rsp + 0x40], 1
a_103cfe:
    mov dword ptr [rsp + 0x44], eax
a_103d02:
    mov qword ptr [rsp + 0x48], r8
a_103d07:
    call qword ptr [rip + 0x98bcb]
a_103d0d:
    test rbp, rbp
a_103d10:
    .byte 0x74
    .byte (a_103d1b - . - 1) & 0xff
a_103d12:
    sub rbx, qword ptr [rsp + 0x38]
a_103d17:
    mov qword ptr [rbp], rbx
a_103d1b:
    add rsp, 0x58
a_103d1f:
    pop rbx
a_103d20:
    pop rbp
a_103d21:
    pop r12
a_103d23:
    pop r13
a_103d25:
    pop r14
a_103d27:
    pop r15
a_103d29:
    ret
