/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_134b3c, "ax"
    .globl f_sub_134b3c
f_sub_134b3c:
a_134b3c:
    endbr64
a_134b40:
    push r15
a_134b42:
    push r14
a_134b44:
    push r13
a_134b46:
    push r12
a_134b48:
    push rbp
a_134b49:
    push rbx
a_134b4a:
    sub rsp, 0x98
a_134b51:
    test rcx, rcx
a_134b54:
    mov r15, rdi
a_134b57:
    mov r12, rsi
a_134b5a:
    mov r10, rdx
a_134b5d:
    mov r13, rcx
a_134b60:
    mov r14d, r8d
a_134b63:
    mov rbx, r9
a_134b66:
    .byte 0x74
    .byte (a_134b6f - . - 1) & 0xff
a_134b68:
    mov qword ptr [rcx], 0
a_134b6f:
    test r15, r15
a_134b72:
    .byte 0x74
    .byte (a_134b79 - . - 1) & 0xff
a_134b74:
    test r12, r12
a_134b77:
    .byte 0x75
    .byte (a_134b8c - . - 1) & 0xff
a_134b79:
    test rbx, rbx
a_134b7c:
    .byte 0x74
    .byte (a_134b84 - . - 1) & 0xff
a_134b7e:
    mov dword ptr [rbx], 0x18
a_134b84:
    xor r12d, r12d
a_134b87:
    .byte 0xe9
    .long a_134c18 - . - 4
a_134b8c:
    lea rbp, [rsp + 0x20]
a_134b91:
    mov qword ptr [rsp + 8], r10
a_134b96:
    mov rdi, rbp
a_134b99:
    call a_1309e2
a_134b9e:
    mov edx, r14d
a_134ba1:
    xor r8d, r8d
a_134ba4:
    or dh, 8
a_134ba7:
    xor ecx, ecx
a_134ba9:
    mov rsi, r15
a_134bac:
    mov rdi, rbp
a_134baf:
    call a_130b22
a_134bb4:
    mov r10, qword ptr [rsp + 8]
a_134bb9:
    test eax, eax
a_134bbb:
    .byte 0x75
    .byte (a_134bca - . - 1) & 0xff
a_134bbd:
    test rbx, rbx
a_134bc0:
    .byte 0x74
    .byte (a_134b84 - . - 1) & 0xff
a_134bc2:
    mov eax, dword ptr [rsp + 0x3c]
a_134bc6:
    mov dword ptr [rbx], eax
a_134bc8:
    .byte 0xeb
    .byte (a_134b84 - . - 1) & 0xff
a_134bca:
    mov rsi, r12
a_134bcd:
    lea r8, [rsp + 0x1c]
a_134bd2:
    mov ecx, r14d
a_134bd5:
    mov rdx, r10
a_134bd8:
    mov rdi, rbp
a_134bdb:
    xor r12d, r12d
a_134bde:
    call a_131239
a_134be3:
    test eax, eax
a_134be5:
    .byte 0x74
    .byte (a_134bfc - . - 1) & 0xff
a_134be7:
    mov esi, dword ptr [rsp + 0x1c]
a_134beb:
    mov ecx, r14d
a_134bee:
    mov rdx, r13
a_134bf1:
    mov rdi, rbp
a_134bf4:
    call a_134a12
a_134bf9:
    mov r12, rax
a_134bfc:
    xor esi, esi
a_134bfe:
    test r12, r12
a_134c01:
    setne sil
a_134c05:
    mov rdi, rbp
a_134c08:
    call a_12b92b
a_134c0d:
    test rbx, rbx
a_134c10:
    .byte 0x74
    .byte (a_134c18 - . - 1) & 0xff
a_134c12:
    mov eax, dword ptr [rsp + 0x3c]
a_134c16:
    mov dword ptr [rbx], eax
a_134c18:
    add rsp, 0x98
a_134c1f:
    mov rax, r12
a_134c22:
    pop rbx
a_134c23:
    pop rbp
a_134c24:
    pop r12
a_134c26:
    pop r13
a_134c28:
    pop r14
a_134c2a:
    pop r15
a_134c2c:
    ret
