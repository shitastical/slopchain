/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_114b9e, "ax"
    .globl f_sub_114b9e
f_sub_114b9e:
    .globl a_114b9e
a_114b9e:
    endbr64
a_114ba2:
    push r13
a_114ba4:
    push r12
a_114ba6:
    push rbp
a_114ba7:
    push rbx
a_114ba8:
    sub rsp, 0x48
a_114bac:
    mov rbx, rdi
a_114baf:
    lea r13, [rsp + 8]
a_114bb4:
    mov r12, rsi
a_114bb7:
    mov rbp, rdx
a_114bba:
    mov rdi, r13
a_114bbd:
    mov edx, 0x38
a_114bc2:
    xor esi, esi
a_114bc4:
    call qword ptr [rip + d_18a650]
a_114bca:
    mov qword ptr [rsp + 0x10], r12
a_114bcf:
    lea rdi, [rsp + 0x20]
a_114bd4:
    mov qword ptr [rsp + 0x18], rbx
a_114bd9:
    mov rsi, rbp
a_114bdc:
    call qword ptr [rip + d_18a620]
a_114be2:
    movsxd rdi, dword ptr [rip + d_189d68]
a_114be9:
    mov rdx, r13
a_114bec:
    mov esi, 1
a_114bf1:
    call a_11b1df
a_114bf6:
    mov rax, qword ptr [rsp + 8]
a_114bfb:
    add rsp, 0x48
a_114bff:
    pop rbx
a_114c00:
    pop rbp
a_114c01:
    pop r12
a_114c03:
    pop r13
a_114c05:
    ret
