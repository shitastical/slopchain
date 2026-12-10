/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_127ddc, "ax"
    .globl f_sub_127ddc
f_sub_127ddc:
    .globl a_127ddc
a_127ddc:
    endbr64
a_127de0:
    push r13
a_127de2:
    push r12
a_127de4:
    mov r12, rdx
a_127de7:
    push rbp
a_127de8:
    mov rbp, rdi
a_127deb:
    push rbx
a_127dec:
    mov rdi, rsi
a_127def:
    push rcx
a_127df0:
    mov rbx, rsi
a_127df3:
    call qword ptr [rip + d_18a628]
a_127df9:
    sub r12, rax
a_127dfc:
    add r12, rbp
a_127dff:
    cmp r12, rbp
a_127e02:
    .byte 0x72
    .byte (a_127e29 - . - 1) & 0xff
a_127e04:
    mov r13, qword ptr [rip + d_18a630]
a_127e0b:
    mov rdi, rbx
a_127e0e:
    call qword ptr [rip + d_18a628]
a_127e14:
    mov rsi, rbx
a_127e17:
    mov rdi, r12
a_127e1a:
    mov rdx, rax
a_127e1d:
    call r13
a_127e20:
    test eax, eax
a_127e22:
    .byte 0x74
    .byte (a_127e2c - . - 1) & 0xff
a_127e24:
    dec r12
a_127e27:
    .byte 0xeb
    .byte (a_127dff - . - 1) & 0xff
a_127e29:
    xor r12d, r12d
a_127e2c:
    pop rdx
a_127e2d:
    mov rax, r12
a_127e30:
    pop rbx
a_127e31:
    pop rbp
a_127e32:
    pop r12
a_127e34:
    pop r13
a_127e36:
    ret
