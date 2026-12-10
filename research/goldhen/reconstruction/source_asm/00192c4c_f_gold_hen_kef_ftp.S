/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_192c4c, "ax"
    .globl f_gold_hen_kef_ftp
f_gold_hen_kef_ftp:
a_192c4c:
    endbr64
a_192c50:
    push r12
a_192c52:
    push rbp
a_192c53:
    lea rbp, [rip + 0x145a]
a_192c5a:
    push rbx
a_192c5b:
    lea rbx, [rip + 0x12a2]
a_192c62:
    lea r12, [rip + d_193cbb]
a_192c69:
    xor r8d, r8d
a_192c6c:
    xor ecx, ecx
a_192c6e:
    mov edx, 0x120
a_192c73:
    mov rsi, r12
a_192c76:
    mov rdi, rbp
a_192c79:
    call qword ptr [rbx]
a_192c7b:
    test eax, eax
a_192c7d:
    .byte 0x78
    .byte (a_192ccc - . - 1) & 0xff
a_192c7f:
    lea rbp, [rip + 0x1426]
a_192c86:
    lea r12, [rip + d_193cc7]
a_192c8d:
    xor r8d, r8d
a_192c90:
    xor ecx, ecx
a_192c92:
    mov edx, 0x120
a_192c97:
    mov rsi, r12
a_192c9a:
    mov rdi, rbp
a_192c9d:
    call qword ptr [rbx]
a_192c9f:
    test eax, eax
a_192ca1:
    .byte 0x78
    .byte (a_192ce4 - . - 1) & 0xff
a_192ca3:
    lea rax, [rip + 0x13a2]
a_192caa:
    lea r8, [rip + d_193cd7]
a_192cb1:
    pop rbx
a_192cb2:
    xor ecx, ecx
a_192cb4:
    pop rbp
a_192cb5:
    lea rdx, [rip + d_192b3c]
a_192cbc:
    lea rdi, [rip + 0x13f9]
a_192cc3:
    xor esi, esi
a_192cc5:
    mov rax, qword ptr [rax]
a_192cc8:
    pop r12
a_192cca:
    jmp rax
a_192ccc:
    lea rax, [rip + 0x13a1]
a_192cd3:
    mov rsi, r12
a_192cd6:
    mov rdi, rbp
a_192cd9:
    call qword ptr [rax]
a_192cdb:
    test eax, eax
a_192cdd:
    .byte 0x79
    .byte (a_192c7f - . - 1) & 0xff
a_192cdf:
    pop rbx
a_192ce0:
    pop rbp
a_192ce1:
    pop r12
a_192ce3:
    ret
a_192ce4:
    lea rax, [rip + 0x1389]
a_192ceb:
    mov rsi, r12
a_192cee:
    mov rdi, rbp
a_192cf1:
    call qword ptr [rax]
a_192cf3:
    test eax, eax
a_192cf5:
    .byte 0x79
    .byte (a_192ca3 - . - 1) & 0xff
a_192cf7:
    .byte 0xeb
    .byte (a_192cdf - . - 1) & 0xff
