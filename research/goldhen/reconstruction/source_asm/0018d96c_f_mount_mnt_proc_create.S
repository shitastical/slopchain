/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_18d96c, "ax"
    .globl f_mount_mnt_proc_create
f_mount_mnt_proc_create:
a_18d96c:
    endbr64
a_18d970:
    push r14
a_18d972:
    push r13
a_18d974:
    push r12
a_18d976:
    push rbp
a_18d977:
    lea rbp, [rip + d_1930cf]
a_18d97e:
    push rbx
a_18d97f:
    mov esi, 0x1ff
a_18d984:
    mov rbx, rdi
a_18d987:
    mov rdi, rbp
a_18d98a:
    call a_18c8a8
a_18d98f:
    test eax, eax
a_18d991:
    .byte 0x79
    .byte (a_18da04 - . - 1) & 0xff
a_18d993:
    lea rdx, [rip + 0x65d2]
a_18d99a:
    xor eax, eax
a_18d99c:
    call qword ptr [rdx]
a_18d99e:
    cmp dword ptr [rax], 0x11
a_18d9a1:
    .byte 0x74
    .byte (a_18da04 - . - 1) & 0xff
a_18d9a3:
    lea rbp, [rip + 0x6592]
a_18d9aa:
    lea r13, [rip + d_19341c]
a_18d9b1:
    lea r12, [rip + 0x66a4]
a_18d9b8:
    mov r14, qword ptr [rbp]
a_18d9bc:
    mov rdi, r13
a_18d9bf:
    call qword ptr [r12]
a_18d9c3:
    mov edi, dword ptr [rbx + 8]
a_18d9c6:
    mov rsi, r13
a_18d9c9:
    mov rdx, rax
a_18d9cc:
    mov ecx, 0x20000
a_18d9d1:
    call r14
a_18d9d4:
    mov r13, qword ptr [rbp]
a_18d9d8:
    lea rbp, [rip + d_1933e4]
a_18d9df:
    mov rdi, rbp
a_18d9e2:
    call qword ptr [r12]
a_18d9e6:
    mov edi, dword ptr [rbx + 8]
a_18d9e9:
    mov rsi, rbp
a_18d9ec:
    pop rbx
a_18d9ed:
    mov rdx, rax
a_18d9f0:
    pop rbp
a_18d9f1:
    mov rax, r13
a_18d9f4:
    pop r12
a_18d9f6:
    mov ecx, 0x20000
a_18d9fb:
    pop r13
a_18d9fd:
    pop r14
a_18d9ff:
    jmp rax
    .byte 0x0f, 0x1f, 0x00
a_18da04:
    xor ecx, ecx
a_18da06:
    xor edx, edx
a_18da08:
    mov rsi, rbp
a_18da0b:
    lea rdi, [rip + d_1930d9]
a_18da12:
    call a_18c884
a_18da17:
    test eax, eax
a_18da19:
    .byte 0x79
    .byte (a_18da3c - . - 1) & 0xff
a_18da1b:
    lea rbp, [rip + 0x651a]
a_18da22:
    lea r13, [rip + d_1930e0]
a_18da29:
    lea r12, [rip + 0x662c]
a_18da30:
    mov r14, qword ptr [rbp]
a_18da34:
    .byte 0xeb
    .byte (a_18d9bc - . - 1) & 0xff
    .byte 0x66, 0x0f, 0x1f, 0x44, 0x00, 0x00
a_18da3c:
    lea rax, [rip + 0x64f9]
a_18da43:
    lea rbp, [rip + d_192f27]
a_18da4a:
    mov rdi, rbp
a_18da4d:
    mov r12, qword ptr [rax]
a_18da50:
    lea rax, [rip + 0x6605]
a_18da57:
    call qword ptr [rax]
a_18da59:
    mov edi, dword ptr [rbx + 8]
a_18da5c:
    mov rsi, rbp
a_18da5f:
    pop rbx
a_18da60:
    mov rdx, rax
a_18da63:
    pop rbp
a_18da64:
    mov rax, r12
a_18da67:
    pop r12
a_18da69:
    mov ecx, 0x20000
a_18da6e:
    pop r13
a_18da70:
    pop r14
a_18da72:
    jmp rax
