/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_12e969, "ax"
    .globl f_sub_12e969
f_sub_12e969:
a_12e969:
    endbr64
a_12e96d:
    push r15
a_12e96f:
    push r14
a_12e971:
    push r13
a_12e973:
    push r12
a_12e975:
    push rbp
a_12e976:
    push rbx
a_12e977:
    sub rsp, 0x88
a_12e97e:
    mov rbx, rsi
a_12e981:
    lea rbp, [rsp + 0x10]
a_12e986:
    mov r13, rcx
a_12e989:
    xor esi, esi
a_12e98b:
    mov qword ptr [rsp + 8], rdx
a_12e990:
    mov r15, rdi
a_12e993:
    mov edx, 0x70
a_12e998:
    mov r14d, r8d
a_12e99b:
    mov rdi, rbp
a_12e99e:
    call qword ptr [rip + d_18a650]
a_12e9a4:
    mov rdx, qword ptr [rbx]
a_12e9a7:
    mov ecx, 0xffffffff
a_12e9ac:
    mov r12d, 0xffffd8f0
a_12e9b2:
    mov rsi, rdx
a_12e9b5:
    or rsi, r13
a_12e9b8:
    cmp rsi, rcx
a_12e9bb:
    .byte 0x77
    .byte (a_12ea24 - . - 1) & 0xff
a_12e9bd:
    mov rax, qword ptr [rsp + 8]
a_12e9c2:
    mov esi, r14d
a_12e9c5:
    mov rdi, rbp
a_12e9c8:
    mov dword ptr [rsp + 0x18], r13d
a_12e9cd:
    mov qword ptr [rsp + 0x28], r15
a_12e9d2:
    mov qword ptr [rsp + 0x10], rax
a_12e9d7:
    mov dword ptr [rsp + 0x30], edx
a_12e9db:
    call a_12e94d
a_12e9e0:
    test eax, eax
a_12e9e2:
    mov r12d, eax
a_12e9e5:
    .byte 0x75
    .byte (a_12ea24 - . - 1) & 0xff
a_12e9e7:
    mov esi, 4
a_12e9ec:
    mov rdi, rbp
a_12e9ef:
    call a_12e31c
a_12e9f4:
    cmp eax, 1
a_12e9f7:
    mov r12d, eax
a_12e9fa:
    .byte 0x74
    .byte (a_12ea11 - . - 1) & 0xff
a_12e9fc:
    mov rdi, rbp
a_12e9ff:
    call a_12d740
a_12ea04:
    test r12d, r12d
a_12ea07:
    .byte 0x75
    .byte (a_12ea24 - . - 1) & 0xff
a_12ea09:
    mov r12d, 0xfffffffb
a_12ea0f:
    .byte 0xeb
    .byte (a_12ea24 - . - 1) & 0xff
a_12ea11:
    mov rax, qword ptr [rsp + 0x38]
a_12ea16:
    mov rdi, rbp
a_12ea19:
    mov qword ptr [rbx], rax
a_12ea1c:
    call a_12d740
a_12ea21:
    mov r12d, eax
a_12ea24:
    add rsp, 0x88
a_12ea2b:
    mov eax, r12d
a_12ea2e:
    pop rbx
a_12ea2f:
    pop rbp
a_12ea30:
    pop r12
a_12ea32:
    pop r13
a_12ea34:
    pop r14
a_12ea36:
    pop r15
a_12ea38:
    ret
