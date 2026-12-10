/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_138cfe, "ax"
    .globl f_sub_138cfe
f_sub_138cfe:
    .globl a_138cfe
a_138cfe:
    endbr64
a_138d02:
    push r14
a_138d04:
    push r13
a_138d06:
    mov r13, rdx
a_138d09:
    push r12
a_138d0b:
    mov rdx, rcx
a_138d0e:
    push rbp
a_138d0f:
    mov ecx, 3
a_138d14:
    push r10
a_138d16:
    mov ebp, r8d
a_138d19:
    mov r14, qword ptr [rsp + 0x30]
a_138d1e:
    mov r12, r9
a_138d21:
    call a_11e7be
a_138d26:
    test rax, rax
a_138d29:
    .byte 0x74
    .byte (a_138d58 - . - 1) & 0xff
a_138d2b:
    test r13, r13
a_138d2e:
    .byte 0x74
    .byte (a_138d46 - . - 1) & 0xff
a_138d30:
    pop r8
a_138d32:
    mov rcx, r14
a_138d35:
    mov rdx, r12
a_138d38:
    mov esi, ebp
a_138d3a:
    mov rdi, r13
a_138d3d:
    pop rbp
a_138d3e:
    pop r12
a_138d40:
    pop r13
a_138d42:
    pop r14
a_138d44:
    jmp rax
a_138d46:
    pop rcx
a_138d47:
    mov rdx, r14
a_138d4a:
    mov rsi, r12
a_138d4d:
    mov edi, ebp
a_138d4f:
    pop rbp
a_138d50:
    pop r12
a_138d52:
    pop r13
a_138d54:
    pop r14
a_138d56:
    jmp rax
a_138d58:
    pop rax
a_138d59:
    pop rbp
a_138d5a:
    pop r12
a_138d5c:
    pop r13
a_138d5e:
    pop r14
a_138d60:
    ret
