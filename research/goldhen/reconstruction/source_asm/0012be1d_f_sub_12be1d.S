/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_12be1d, "ax"
    .globl f_sub_12be1d
f_sub_12be1d:
    .globl a_12be1d
a_12be1d:
    push r15
a_12be1f:
    push r14
a_12be21:
    push r13
a_12be23:
    push r12
a_12be25:
    push rbp
a_12be26:
    push rbx
a_12be27:
    sub rsp, 0x1000
a_12be2e:
    or qword ptr [rsp], 0
a_12be33:
    push rax
a_12be34:
    mov ebx, edx
a_12be36:
    mov edx, 0x1000
a_12be3b:
    cmp ebx, edx
a_12be3d:
    mov r14, rsp
a_12be40:
    mov rbp, rdi
a_12be43:
    mov r12, rsi
a_12be46:
    cmovbe rdx, rbx
a_12be4a:
    mov rdi, r14
a_12be4d:
    xor esi, esi
a_12be4f:
    call qword ptr [rip + d_18a650]
a_12be55:
    test ebx, ebx
a_12be57:
    .byte 0x74
    .byte (a_12be91 - . - 1) & 0xff
a_12be59:
    mov r13d, 0x1000
a_12be5f:
    mov rdi, qword ptr [rbp + 0x60]
a_12be63:
    cmp ebx, r13d
a_12be66:
    cmovbe r13d, ebx
a_12be6a:
    mov rdx, r14
a_12be6d:
    mov r15d, r13d
a_12be70:
    mov rsi, r12
a_12be73:
    mov rcx, r15
a_12be76:
    call qword ptr [rbp + 0x50]
a_12be79:
    cmp r15, rax
a_12be7c:
    .byte 0x74
    .byte (a_12be89 - . - 1) & 0xff
a_12be7e:
    mov dword ptr [rbp + 0x1c], 0x13
a_12be85:
    xor eax, eax
a_12be87:
    .byte 0xeb
    .byte (a_12be96 - . - 1) & 0xff
a_12be89:
    add r12, r15
a_12be8c:
    sub ebx, r13d
a_12be8f:
    .byte 0xeb
    .byte (a_12be55 - . - 1) & 0xff
a_12be91:
    mov eax, 1
a_12be96:
    add rsp, 0x1008
a_12be9d:
    pop rbx
a_12be9e:
    pop rbp
a_12be9f:
    pop r12
a_12bea1:
    pop r13
a_12bea3:
    pop r14
a_12bea5:
    pop r15
a_12bea7:
    ret
