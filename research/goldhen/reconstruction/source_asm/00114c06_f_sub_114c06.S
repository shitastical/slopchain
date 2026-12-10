/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_114c06, "ax"
    .globl f_sub_114c06
f_sub_114c06:
    .globl a_114c06
a_114c06:
    endbr64
a_114c0a:
    test sil, sil
a_114c0d:
    push r14
a_114c0f:
    push r13
a_114c11:
    push r12
a_114c13:
    push rbp
a_114c14:
    push rbx
a_114c15:
    movsxd r12, dword ptr [rsp + 0x30]
a_114c1a:
    mov rbp, qword ptr [rsp + 0x38]
a_114c1f:
    mov rdx, qword ptr [rsp + 0x48]
a_114c24:
    mov rcx, qword ptr [rsp + 0x50]
a_114c29:
    mov rbx, qword ptr [rsp + 0x60]
a_114c2e:
    mov r13b, byte ptr [rsp + 0x40]
a_114c33:
    .byte 0x74
    .byte (a_114c8b - . - 1) & 0xff
a_114c35:
    test rdx, rdx
a_114c38:
    .byte 0x75
    .byte (a_114c83 - . - 1) & 0xff
a_114c3a:
    mov rdi, rbx
a_114c3d:
    call qword ptr [rip + d_18a698]
a_114c43:
    test r13b, r13b
a_114c46:
    movsxd rdi, dword ptr [rip + d_189d68]
a_114c4d:
    mov r14, rax
a_114c50:
    .byte 0x74
    .byte (a_114c60 - . - 1) & 0xff
a_114c52:
    xor r8d, r8d
a_114c55:
    mov rcx, rbx
a_114c58:
    mov rdx, rax
a_114c5b:
    mov rsi, rbp
a_114c5e:
    .byte 0xeb
    .byte (a_114c7a - . - 1) & 0xff
a_114c60:
    mov rdx, qword ptr [rip + d_189d90]
a_114c67:
    movsxd rax, r12d
a_114c6a:
    xor r8d, r8d
a_114c6d:
    mov rcx, rbx
a_114c70:
    mov rsi, qword ptr [rdx + rax*8]
a_114c74:
    mov rdx, r14
a_114c77:
    add rsi, rbp
a_114c7a:
    call a_11b1bb
a_114c7f:
    test eax, eax
a_114c81:
    .byte 0x75
    .byte (a_114cc3 - . - 1) & 0xff
a_114c83:
    mov rdx, qword ptr [rsp + 0x58]
a_114c88:
    mov rcx, rbx
a_114c8b:
    test r13b, r13b
a_114c8e:
    movsxd rdi, dword ptr [rip + d_189d68]
a_114c95:
    .byte 0x74
    .byte (a_114ca2 - . - 1) & 0xff
a_114c97:
    mov r8d, 1
a_114c9d:
    mov rsi, rbp
a_114ca0:
    .byte 0xeb
    .byte (a_114cb6 - . - 1) & 0xff
a_114ca2:
    mov rax, qword ptr [rip + d_189d90]
a_114ca9:
    mov r8d, 1
a_114caf:
    mov rsi, qword ptr [rax + r12*8]
a_114cb3:
    add rsi, rbp
a_114cb6:
    pop rbx
a_114cb7:
    pop rbp
a_114cb8:
    pop r12
a_114cba:
    pop r13
a_114cbc:
    pop r14
a_114cbe:
    jmp a_11b1bb
a_114cc3:
    mov rdi, r14
a_114cc6:
    call qword ptr [rip + d_18a690]
a_114ccc:
    pop rbx
a_114ccd:
    mov eax, 1
a_114cd2:
    pop rbp
a_114cd3:
    pop r12
a_114cd5:
    pop r13
a_114cd7:
    pop r14
a_114cd9:
    ret
