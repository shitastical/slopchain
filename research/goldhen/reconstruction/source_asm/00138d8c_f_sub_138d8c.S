/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_138d8c, "ax"
    .globl f_sub_138d8c
f_sub_138d8c:
    .globl a_138d8c
a_138d8c:
    endbr64
a_138d90:
    test rdi, rdi
a_138d93:
    .byte 0x74
    .byte (a_138ded - . - 1) & 0xff
a_138d95:
    push r12
a_138d97:
    push rbp
a_138d98:
    mov r12, rsi
a_138d9b:
    push r8
a_138d9d:
    mov rsi, rdx
a_138da0:
    mov ebp, ecx
a_138da2:
    call qword ptr [rip + d_18a4a0]
a_138da8:
    test rax, rax
a_138dab:
    mov rdi, rax
a_138dae:
    .byte 0x74
    .byte (a_138de8 - . - 1) & 0xff
a_138db0:
    call qword ptr [rip + d_18a488]
a_138db6:
    test rax, rax
a_138db9:
    mov rsi, rax
a_138dbc:
    .byte 0x74
    .byte (a_138de8 - . - 1) & 0xff
a_138dbe:
    mov rdi, qword ptr [rip + d_18a9d0]
a_138dc5:
    call qword ptr [rip + d_18a4c8]
a_138dcb:
    test rax, rax
a_138dce:
    .byte 0x74
    .byte (a_138de8 - . - 1) & 0xff
a_138dd0:
    test r12, r12
a_138dd3:
    .byte 0x74
    .byte (a_138de0 - . - 1) & 0xff
a_138dd5:
    pop rcx
a_138dd6:
    mov esi, ebp
a_138dd8:
    mov rdi, r12
a_138ddb:
    pop rbp
a_138ddc:
    pop r12
a_138dde:
    jmp rax
a_138de0:
    pop rdx
a_138de1:
    mov edi, ebp
a_138de3:
    pop rbp
a_138de4:
    pop r12
a_138de6:
    jmp rax
a_138de8:
    pop rax
a_138de9:
    pop rbp
a_138dea:
    pop r12
a_138dec:
    ret
a_138ded:
    ret
