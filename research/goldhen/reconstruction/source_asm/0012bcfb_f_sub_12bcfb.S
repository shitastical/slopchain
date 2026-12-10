/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_12bcfb, "ax"
    .globl f_sub_12bcfb
f_sub_12bcfb:
a_12bcfb:
    endbr64
a_12bcff:
    push r13
a_12bd01:
    push r12
a_12bd03:
    push rbp
a_12bd04:
    push rbx
a_12bd05:
    push r9
a_12bd07:
    mov rax, qword ptr [rdi + 0x68]
a_12bd0b:
    mov rbp, rdi
a_12bd0e:
    mov rbx, rsi
a_12bd11:
    mov r12, rdx
a_12bd14:
    mov r13, rcx
a_12bd17:
    mov rdi, qword ptr [rax + 0x70]
a_12bd1b:
    call qword ptr [rip + d_18a538]
a_12bd21:
    mov rdx, qword ptr [rbp + 0x68]
a_12bd25:
    add rbx, qword ptr [rdx + 0x78]
a_12bd29:
    .byte 0x78
    .byte (a_12bd64 - . - 1) & 0xff
a_12bd2b:
    cmp rbx, rax
a_12bd2e:
    mov rdi, qword ptr [rdx + 0x70]
a_12bd32:
    mov rsi, rbx
a_12bd35:
    .byte 0x74
    .byte (a_12bd43 - . - 1) & 0xff
a_12bd37:
    xor edx, edx
a_12bd39:
    call qword ptr [rip + d_18a528]
a_12bd3f:
    test eax, eax
a_12bd41:
    .byte 0x75
    .byte (a_12bd64 - . - 1) & 0xff
a_12bd43:
    mov rax, qword ptr [rbp + 0x68]
a_12bd47:
    mov rdx, r13
a_12bd4a:
    mov rdi, r12
a_12bd4d:
    mov esi, 1
a_12bd52:
    mov rcx, qword ptr [rax + 0x70]
a_12bd56:
    pop r8
a_12bd58:
    pop rbx
a_12bd59:
    pop rbp
a_12bd5a:
    pop r12
a_12bd5c:
    pop r13
a_12bd5e:
    jmp qword ptr [rip + d_18a530]
a_12bd64:
    mov dword ptr [rbp + 0x1c], 0x16
a_12bd6b:
    xor eax, eax
a_12bd6d:
    pop rdx
a_12bd6e:
    pop rbx
a_12bd6f:
    pop rbp
a_12bd70:
    pop r12
a_12bd72:
    pop r13
a_12bd74:
    ret
