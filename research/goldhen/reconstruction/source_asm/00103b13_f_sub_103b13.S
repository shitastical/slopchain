/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_103b13, "ax"
    .globl f_sub_103b13
f_sub_103b13:
    .globl a_103b13
a_103b13:
    endbr64
a_103b17:
    push r15
a_103b19:
    push r14
a_103b1b:
    push r13
a_103b1d:
    push r12
a_103b1f:
    push rbp
a_103b20:
    push rbx
a_103b21:
    sub rsp, 0x28
a_103b25:
    test rsi, rsi
a_103b28:
    sete bpl
a_103b2c:
    test r8, r8
a_103b2f:
    mov rbx, rdx
a_103b32:
    sete dl
a_103b35:
    or bpl, dl
a_103b38:
    mov qword ptr [rsp + 8], rcx
a_103b3d:
    mov qword ptr [rsp + 0x18], 0
a_103b46:
    .byte 0x0f, 0x85
    .long a_103c1b - . - 4
a_103b4c:
    mov r12, qword ptr [rdi + 0x168]
a_103b53:
    mov r15, rsi
a_103b56:
    mov r13, r8
a_103b59:
    mov rdi, r12
a_103b5c:
    call qword ptr [rip + 0x98dbe]
a_103b62:
    mov r14d, dword ptr [r12 + 0x100]
a_103b6a:
    test r14d, r14d
a_103b6d:
    .byte 0x0f, 0x84
    .long a_103c0d - . - 4
a_103b73:
    xor esi, esi
a_103b75:
    lea rdx, [rsp + 0x18]
a_103b7a:
    mov rdi, r12
a_103b7d:
    call qword ptr [rip + 0x98d95]
a_103b83:
    test eax, eax
a_103b85:
    .byte 0x0f, 0x85
    .long a_103c0d - . - 4
a_103b8b:
    mov rdi, qword ptr [rsp + 0x18]
a_103b90:
    add rbx, 0x3fff
a_103b97:
    and rbx, 0xffffffffffffc000
a_103b9e:
    add rbx, r15
a_103ba1:
    cmp eax, r14d
a_103ba4:
    .byte 0x7d
    .byte (a_103c03 - . - 1) & 0xff
a_103ba6:
    cmp qword ptr [rdi + 0x20], r15
a_103baa:
    .byte 0x75
    .byte (a_103be8 - . - 1) & 0xff
a_103bac:
    cmp qword ptr [rdi + 0x28], rbx
a_103bb0:
    .byte 0x75
    .byte (a_103be8 - . - 1) & 0xff
a_103bb2:
    mov esi, dword ptr [rdi + 0x5c]
a_103bb5:
    mov edx, esi
a_103bb7:
    shr dx, 8
a_103bbb:
    and edx, esi
a_103bbd:
    movzx edx, dx
a_103bc0:
    cmp rdx, qword ptr [rsp + 8]
a_103bc5:
    .byte 0x75
    .byte (a_103be8 - . - 1) & 0xff
a_103bc7:
    test bpl, bpl
a_103bca:
    .byte 0x74
    .byte (a_103bd1 - . - 1) & 0xff
a_103bcc:
    mov qword ptr [rsp + 0x18], rdi
a_103bd1:
    add rdi, 0x8d
a_103bd8:
    mov edx, 0x20
a_103bdd:
    mov rsi, r13
a_103be0:
    call qword ptr [rip + 0x98d8a]
a_103be6:
    .byte 0xeb
    .byte (a_103c0d - . - 1) & 0xff
a_103be8:
    mov rdi, qword ptr [rdi + 8]
a_103bec:
    test rdi, rdi
a_103bef:
    .byte 0x75
    .byte (a_103bfc - . - 1) & 0xff
a_103bf1:
    mov qword ptr [rsp + 0x18], 0
a_103bfa:
    .byte 0xeb
    .byte (a_103c0d - . - 1) & 0xff
a_103bfc:
    inc eax
a_103bfe:
    mov bpl, 1
a_103c01:
    .byte 0xeb
    .byte (a_103ba1 - . - 1) & 0xff
a_103c03:
    test bpl, bpl
a_103c06:
    .byte 0x74
    .byte (a_103c0d - . - 1) & 0xff
a_103c08:
    mov qword ptr [rsp + 0x18], rdi
a_103c0d:
    mov rdi, r12
a_103c10:
    call qword ptr [rip + 0x98cfa]
a_103c16:
    xor r8d, r8d
a_103c19:
    .byte 0xeb
    .byte (a_103c21 - . - 1) & 0xff
a_103c1b:
    mov r8d, 1
a_103c21:
    add rsp, 0x28
a_103c25:
    mov eax, r8d
a_103c28:
    pop rbx
a_103c29:
    pop rbp
a_103c2a:
    pop r12
a_103c2c:
    pop r13
a_103c2e:
    pop r14
a_103c30:
    pop r15
a_103c32:
    ret
