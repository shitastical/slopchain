/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_113c51, "ax"
    .globl f_sub_113c51
f_sub_113c51:
    .globl a_113c51
a_113c51:
    endbr64
a_113c55:
    push r13
a_113c57:
    push r12
a_113c59:
    push rbp
a_113c5a:
    mov r12, rsi
a_113c5d:
    sub rsp, 0xc30
a_113c64:
    lea rbp, [rip + d_19af46]
a_113c6b:
    mov rdx, rdi
a_113c6e:
    xor eax, eax
a_113c70:
    lea rdi, [rsp + 0x2d]
a_113c75:
    mov rsi, rbp
a_113c78:
    call qword ptr [rip + 0x88c02]
a_113c7e:
    test r12, r12
a_113c81:
    mov dword ptr [rsp], 0
a_113c88:
    mov dword ptr [rsp + 0x28], 0
a_113c90:
    mov rcx, qword ptr [rip + 0x88be9]
a_113c97:
    mov byte ptr [rsp + 0x2c], 1
a_113c9c:
    mov dword ptr [rsp + 0x10], 0xffffffff
a_113ca4:
    .byte 0x75
    .byte (a_113cad - . - 1) & 0xff
a_113ca6:
    lea r12, [rip + d_19afd4]
a_113cad:
    mov r13, rsp
a_113cb0:
    lea rdi, [rsp + 0x42d]
a_113cb8:
    mov rdx, r12
a_113cbb:
    mov rsi, rbp
a_113cbe:
    xor eax, eax
a_113cc0:
    call rcx
a_113cc2:
    mov rsi, r13
a_113cc5:
    xor ecx, ecx
a_113cc7:
    mov edx, 0xc30
a_113ccc:
    xor edi, edi
a_113cce:
    call qword ptr [rip + 0x88ba4]
a_113cd4:
    add rsp, 0xc30
a_113cdb:
    pop rbp
a_113cdc:
    pop r12
a_113cde:
    pop r13
a_113ce0:
    ret
