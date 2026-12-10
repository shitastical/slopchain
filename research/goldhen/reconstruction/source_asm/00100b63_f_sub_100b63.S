/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_100b63, "ax"
    .globl f_sub_100b63
f_sub_100b63:
a_100b63:
    endbr64
a_100b67:
    push r15
a_100b69:
    push r14
a_100b6b:
    push r13
a_100b6d:
    push r12
a_100b6f:
    push rbp
a_100b70:
    push rbx
a_100b71:
    sub rsp, 0x28
a_100b75:
    mov rbp, rdi
a_100b78:
    lea rdi, [rsp + 0x18]
a_100b7d:
    call qword ptr [rip + 0x9bc85]
a_100b83:
    cmp dword ptr [rbp], 1
a_100b87:
    .byte 0x0f, 0x85
    .long a_100c26 - . - 4
a_100b8d:
    mov eax, dword ptr [rbp]
a_100b90:
    mov r12d, 0xc
a_100b96:
    mov rbx, qword ptr [rip + 0x9bbd3]
a_100b9d:
    mov dword ptr [rsp + 8], eax
a_100ba1:
    mov eax, dword ptr [rbp + 8]
a_100ba4:
    movzx r15d, word ptr [rbx + 0xc]
a_100ba9:
    mov dword ptr [rsp + 0xc], eax
a_100bad:
    movzx eax, word ptr [rbx + 0xe]
a_100bb1:
    add r15d, eax
a_100bb4:
    mov edi, r15d
a_100bb7:
    call a_113e99
a_100bbc:
    test rax, rax
a_100bbf:
    mov r13, rax
a_100bc2:
    .byte 0x74
    .byte (a_100c42 - . - 1) & 0xff
a_100bc4:
    movsxd r14, r15d
a_100bc7:
    mov rsi, qword ptr [rbp + 0x38]
a_100bcb:
    mov rdx, r14
a_100bce:
    mov rdi, rax
a_100bd1:
    call qword ptr [rip + 0x9bd99]
a_100bd7:
    mov rdi, qword ptr [rbp + 0x38]
a_100bdb:
    mov rdx, r14
a_100bde:
    mov rsi, rbx
a_100be1:
    call qword ptr [rip + 0x9bd89]
a_100be7:
    mov dword ptr [rbp], 2
a_100bee:
    mov rdi, rbp
a_100bf1:
    mov dword ptr [rbp + 8], r15d
a_100bf5:
    call qword ptr [rip + 0x9bc1d]
a_100bfb:
    mov rdi, qword ptr [rbp + 0x38]
a_100bff:
    mov rdx, r14
a_100c02:
    mov r12d, eax
a_100c05:
    mov rsi, r13
a_100c08:
    call qword ptr [rip + 0x9bd62]
a_100c0e:
    mov eax, dword ptr [rsp + 8]
a_100c12:
    mov rdi, r13
a_100c15:
    mov dword ptr [rbp], eax
a_100c18:
    mov eax, dword ptr [rsp + 0xc]
a_100c1c:
    mov dword ptr [rbp + 8], eax
a_100c1f:
    call a_113eb1
a_100c24:
    .byte 0xeb
    .byte (a_100c42 - . - 1) & 0xff
a_100c26:
    mov rdi, rbp
a_100c29:
    call a_100b26
a_100c2e:
    test eax, eax
a_100c30:
    .byte 0x0f, 0x85
    .long a_100b8d - . - 4
a_100c36:
    mov rdi, rbp
a_100c39:
    call qword ptr [rip + 0x9bbd9]
a_100c3f:
    mov r12d, eax
a_100c42:
    add rsp, 0x28
a_100c46:
    mov eax, r12d
a_100c49:
    pop rbx
a_100c4a:
    pop rbp
a_100c4b:
    pop r12
a_100c4d:
    pop r13
a_100c4f:
    pop r14
a_100c51:
    pop r15
a_100c53:
    ret
