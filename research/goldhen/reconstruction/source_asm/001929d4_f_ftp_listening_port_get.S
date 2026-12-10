/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1929d4, "ax"
    .globl f_ftp_listening_port_get
f_ftp_listening_port_get:
a_1929d4:
    endbr64
a_1929d8:
    push r14
a_1929da:
    push r13
a_1929dc:
    push r12
a_1929de:
    push rbp
a_1929df:
    push rbx
a_1929e0:
    xor eax, eax
a_1929e2:
    sub rsp, 0x10
a_1929e6:
    lea r12, [rip + 0x148f]
a_1929ed:
    mov edx, dword ptr [r12]
a_1929f1:
    test edx, edx
a_1929f3:
    .byte 0x74
    .byte (a_192a04 - . - 1) & 0xff
a_1929f5:
    add rsp, 0x10
a_1929f9:
    pop rbx
a_1929fa:
    pop rbp
a_1929fb:
    pop r12
a_1929fd:
    pop r13
a_1929ff:
    pop r14
a_192a01:
    ret
    .byte 0x66, 0x90
a_192a04:
    mov rbp, rsp
a_192a07:
    mov dword ptr [r12], 1
a_192a0f:
    mov ebx, edi
a_192a11:
    mfence
a_192a14:
    mov rdi, rbp
a_192a17:
    call a_192944
a_192a1c:
    test eax, eax
a_192a1e:
    .byte 0x79
    .byte (a_192a51 - . - 1) & 0xff
a_192a20:
    lea r13, [rip + 0x1495]
a_192a27:
    mov r14d, 5
a_192a2d:
    .byte 0xeb
    .byte (a_192a39 - . - 1) & 0xff
    .byte 0x0f, 0x1f, 0x44, 0x00, 0x00
a_192a34:
    test r14d, r14d
a_192a37:
    .byte 0x7e
    .byte (a_192a94 - . - 1) & 0xff
a_192a39:
    mov edi, 1
a_192a3e:
    dec r14d
a_192a41:
    call qword ptr [r13]
a_192a45:
    mov rdi, rbp
a_192a48:
    call a_192944
a_192a4d:
    test eax, eax
a_192a4f:
    .byte 0x78
    .byte (a_192a34 - . - 1) & 0xff
a_192a51:
    lea rdx, [rip + d_19305a]
a_192a58:
    mov esi, 0x849
a_192a5d:
    mov rdi, rbp
a_192a60:
    call a_191e14
a_192a65:
    test ebx, ebx
a_192a67:
    .byte 0x74
    .byte (a_192ab4 - . - 1) & 0xff
a_192a69:
    lea rax, [rip + 0x1644]
a_192a70:
    mov esi, 0x100
a_192a75:
    mov rdi, qword ptr [rax]
a_192a78:
    lea rax, [rip + 0x14b5]
a_192a7f:
    call qword ptr [rax]
a_192a81:
    add rsp, 0x10
a_192a85:
    xor eax, eax
a_192a87:
    pop rbx
a_192a88:
    pop rbp
a_192a89:
    pop r12
a_192a8b:
    pop r13
a_192a8d:
    pop r14
a_192a8f:
    ret
    .byte 0x0f, 0x1f, 0x40, 0x00
a_192a94:
    test eax, eax
a_192a96:
    .byte 0x79
    .byte (a_192a51 - . - 1) & 0xff
a_192a98:
    test ebx, ebx
a_192a9a:
    .byte 0x74
    .byte (a_192acc - . - 1) & 0xff
a_192a9c:
    mov dword ptr [r12], 0
a_192aa4:
    mfence
a_192aa7:
    mov eax, 0xffffffff
a_192aac:
    .byte 0xe9
    .long a_1929f5 - . - 4
    .byte 0x0f, 0x1f, 0x00
a_192ab4:
    mov edx, 0x849
a_192ab9:
    mov rsi, rbp
a_192abc:
    lea rdi, [rip + d_193c64]
a_192ac3:
    xor eax, eax
a_192ac5:
    call a_1920e4
a_192aca:
    .byte 0xeb
    .byte (a_192a69 - . - 1) & 0xff
a_192acc:
    lea rdi, [rip + d_193c3c]
a_192ad3:
    xor eax, eax
a_192ad5:
    call a_1920e4
a_192ada:
    .byte 0xeb
    .byte (a_192a9c - . - 1) & 0xff
