/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_101d67, "ax"
    .globl f_sub_101d67
f_sub_101d67:
a_101d67:
    endbr64
a_101d6b:
    push r13
a_101d6d:
    xor eax, eax
a_101d6f:
    push r12
a_101d71:
    push rbp
a_101d72:
    push rbx
a_101d73:
    push rcx
a_101d74:
    mov rbx, rsi
a_101d77:
    mov rbp, rdi
a_101d7a:
    call a_113620
a_101d7f:
    movzx edi, ax
a_101d82:
    call a_1067b7
a_101d87:
    xor esi, esi
a_101d89:
    mov rdi, rbx
a_101d8c:
    mov r12, rax
a_101d8f:
    mov r13, rdx
a_101d92:
    mov edx, 0xca
a_101d97:
    call qword ptr [rip + 0x9abcb]
a_101d9d:
    mov eax, dword ptr [rbp + 0xb0]
a_101da3:
    mov esi, r13d
a_101da6:
    shr r13, 0x20
a_101daa:
    add rsi, rbp
a_101dad:
    lea rdi, [rbx + 4]
a_101db1:
    mov edx, 0x28
a_101db6:
    mov dword ptr [rbx], eax
a_101db8:
    call qword ptr [rip + 0x9abb2]
a_101dbe:
    lea rsi, [rbp + r13]
a_101dc3:
    lea rdi, [rbx + 0x2c]
a_101dc7:
    mov edx, 0x40
a_101dcc:
    call qword ptr [rip + 0x9ab9e]
a_101dd2:
    mov esi, r12d
a_101dd5:
    shr r12, 0x20
a_101dd9:
    add rsi, rbp
a_101ddc:
    lea rdi, [rbx + 0x6c]
a_101de0:
    mov edx, 0x10
a_101de5:
    call qword ptr [rip + 0x9ab85]
a_101deb:
    lea rsi, [rbp + r12]
a_101df0:
    lea rdi, [rbx + 0x7c]
a_101df4:
    mov edx, 0x40
a_101df9:
    call qword ptr [rip + 0x9ab71]
a_101dff:
    xor esi, esi
a_101e01:
    lea rdi, [rbp + 0x390]
a_101e08:
    call a_105512
a_101e0d:
    test rax, rax
a_101e10:
    .byte 0x74
    .byte (a_101e27 - . - 1) & 0xff
a_101e12:
    mov rsi, rax
a_101e15:
    lea rdi, [rbx + 0xbc]
a_101e1c:
    mov edx, 6
a_101e21:
    call qword ptr [rip + 0x9ab49]
a_101e27:
    mov rax, qword ptr [rbp + 0x340]
a_101e2e:
    mov rax, qword ptr [rax]
a_101e31:
    test rax, rax
a_101e34:
    .byte 0x74
    .byte (a_101e41 - . - 1) & 0xff
a_101e36:
    mov rax, qword ptr [rax + 0x30]
a_101e3a:
    mov qword ptr [rbx + 0xc2], rax
a_101e41:
    pop rdx
a_101e42:
    xor eax, eax
a_101e44:
    pop rbx
a_101e45:
    pop rbp
a_101e46:
    pop r12
a_101e48:
    pop r13
a_101e4a:
    ret
