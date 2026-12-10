/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_104e46, "ax"
    .globl f_sub_104e46
f_sub_104e46:
    .globl a_104e46
a_104e46:
    endbr64
a_104e4a:
    push r15
a_104e4c:
    push r14
a_104e4e:
    push r13
a_104e50:
    push r12
a_104e52:
    push rbp
a_104e53:
    push rbx
a_104e54:
    sub rsp, 0x28
a_104e58:
    mov r14, rdi
a_104e5b:
    mov rbp, rsi
a_104e5e:
    mov r13, rdx
a_104e61:
    xor r12d, r12d
a_104e64:
    lea r15, [rsp + 0x18]
a_104e69:
    movzx eax, word ptr [rbp + 0x3c]
a_104e6d:
    cmp eax, r12d
a_104e70:
    .byte 0x0f, 0x8e
    .long a_104f00 - . - 4
a_104e76:
    mov rax, qword ptr [rbp + 0x28]
a_104e7a:
    test rax, rax
a_104e7d:
    .byte 0x74
    .byte (a_104ef7 - . - 1) & 0xff
a_104e7f:
    add rax, rbp
a_104e82:
    .byte 0x74
    .byte (a_104ef7 - . - 1) & 0xff
a_104e84:
    movzx ebx, word ptr [rbp + 0x3a]
a_104e88:
    imul ebx, r12d
a_104e8c:
    movsxd rbx, ebx
a_104e8f:
    add rbx, rax
a_104e92:
    cmp dword ptr [rbx + 4], 4
a_104e96:
    .byte 0x74
    .byte (a_104e9d - . - 1) & 0xff
a_104e98:
    inc r12d
a_104e9b:
    .byte 0xeb
    .byte (a_104e69 - . - 1) & 0xff
a_104e9d:
    xor r9d, r9d
a_104ea0:
    mov rax, qword ptr [rbx + 0x20]
a_104ea4:
    xor edx, edx
a_104ea6:
    div qword ptr [rbx + 0x38]
a_104eaa:
    cmp rax, r9
a_104ead:
    .byte 0x76
    .byte (a_104e98 - . - 1) & 0xff
a_104eaf:
    imul rdx, r9, 0x18
a_104eb3:
    mov rax, qword ptr [rbx + 0x18]
a_104eb7:
    add rax, rbp
a_104eba:
    add rax, rdx
a_104ebd:
    cmp dword ptr [rax + 8], 8
a_104ec1:
    .byte 0x75
    .byte (a_104ef2 - . - 1) & 0xff
a_104ec3:
    mov rcx, qword ptr [rax + 0x10]
a_104ec7:
    xor r8d, r8d
a_104eca:
    mov rsi, qword ptr [rax]
a_104ecd:
    mov edx, 8
a_104ed2:
    mov rdi, r14
a_104ed5:
    mov qword ptr [rsp + 8], r9
a_104eda:
    add rcx, r13
a_104edd:
    mov qword ptr [rsp + 0x18], rcx
a_104ee2:
    add rsi, r13
a_104ee5:
    mov rcx, r15
a_104ee8:
    call a_103d36
a_104eed:
    mov r9, qword ptr [rsp + 8]
a_104ef2:
    inc r9
a_104ef5:
    .byte 0xeb
    .byte (a_104ea0 - . - 1) & 0xff
a_104ef7:
    mov eax, dword ptr [4]
a_104efe:
    ud2
a_104f00:
    add rsp, 0x28
a_104f04:
    xor eax, eax
a_104f06:
    pop rbx
a_104f07:
    pop rbp
a_104f08:
    pop r12
a_104f0a:
    pop r13
a_104f0c:
    pop r14
a_104f0e:
    pop r15
a_104f10:
    ret
