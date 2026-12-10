/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_103e75, "ax"
    .globl f_sub_103e75
f_sub_103e75:
    .globl a_103e75
a_103e75:
    endbr64
a_103e79:
    push r14
a_103e7b:
    push r12
a_103e7d:
    sub rsp, 0x18
a_103e81:
    mov r14, qword ptr [rdi + 0x168]
a_103e88:
    add rdx, 0x3fff
a_103e8f:
    and rdx, 0xffffffffffffc000
a_103e96:
    mov dword ptr [rsp + 0xc], ecx
a_103e9a:
    lea r12, [rdx + rsi]
a_103e9e:
    mov qword ptr [rsp], rsi
a_103ea2:
    mov r8d, 1
a_103ea8:
    mov rdx, r12
a_103eab:
    mov rdi, r14
a_103eae:
    call qword ptr [rip + 0x98a4c]
a_103eb4:
    test eax, eax
a_103eb6:
    .byte 0x75
    .byte (a_103ed7 - . - 1) & 0xff
a_103eb8:
    mov ecx, dword ptr [rsp + 0xc]
a_103ebc:
    mov rdx, r12
a_103ebf:
    mov rsi, qword ptr [rsp]
a_103ec3:
    add rsp, 0x18
a_103ec7:
    pop r12
a_103ec9:
    mov rdi, r14
a_103ecc:
    pop r14
a_103ece:
    xor r8d, r8d
a_103ed1:
    jmp qword ptr [rip + 0x98a29]
a_103ed7:
    add rsp, 0x18
a_103edb:
    pop r12
a_103edd:
    pop r14
a_103edf:
    ret
