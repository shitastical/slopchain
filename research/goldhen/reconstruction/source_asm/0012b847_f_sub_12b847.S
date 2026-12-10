/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_12b847, "ax"
    .globl f_sub_12b847
f_sub_12b847:
    .globl a_12b847
a_12b847:
    endbr64
a_12b84b:
    push r14
a_12b84d:
    push r13
a_12b84f:
    push r12
a_12b851:
    push rbp
a_12b852:
    push rbx
a_12b853:
    mov r13, qword ptr [rdx]
a_12b856:
    mov rbp, qword ptr [rdx + 8]
a_12b85a:
    movsxd r12, esi
a_12b85d:
    mov r14, rdi
a_12b860:
    mov rbx, rdx
a_12b863:
    add r13, r12
a_12b866:
    cmp rbp, r13
a_12b869:
    .byte 0x73
    .byte (a_12b8a3 - . - 1) & 0xff
a_12b86b:
    cmp dword ptr [rdx + 0x18], 0
a_12b86f:
    .byte 0x75
    .byte (a_12b875 - . - 1) & 0xff
a_12b871:
    xor eax, eax
a_12b873:
    .byte 0xeb
    .byte (a_12b8be - . - 1) & 0xff
a_12b875:
    add rbp, rbp
a_12b878:
    mov eax, 0x80
a_12b87d:
    cmp rbp, rax
a_12b880:
    cmovb rbp, rax
a_12b884:
    cmp r13, rbp
a_12b887:
    .byte 0x77
    .byte (a_12b875 - . - 1) & 0xff
a_12b889:
    mov rdi, qword ptr [rbx + 0x10]
a_12b88d:
    mov rsi, rbp
a_12b890:
    call qword ptr [rip + d_18a680]
a_12b896:
    test rax, rax
a_12b899:
    .byte 0x74
    .byte (a_12b871 - . - 1) & 0xff
a_12b89b:
    mov qword ptr [rbx + 0x10], rax
a_12b89f:
    mov qword ptr [rbx + 8], rbp
a_12b8a3:
    mov rdi, qword ptr [rbx]
a_12b8a6:
    mov rdx, r12
a_12b8a9:
    add rdi, qword ptr [rbx + 0x10]
a_12b8ad:
    mov rsi, r14
a_12b8b0:
    call qword ptr [rip + d_18a658]
a_12b8b6:
    mov qword ptr [rbx], r13
a_12b8b9:
    mov eax, 1
a_12b8be:
    pop rbx
a_12b8bf:
    pop rbp
a_12b8c0:
    pop r12
a_12b8c2:
    pop r13
a_12b8c4:
    pop r14
a_12b8c6:
    ret
