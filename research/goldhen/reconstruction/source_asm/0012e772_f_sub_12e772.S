/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_12e772, "ax"
    .globl f_sub_12e772
f_sub_12e772:
a_12e772:
    endbr64
a_12e776:
    push r14
a_12e778:
    push r13
a_12e77a:
    push r12
a_12e77c:
    push rbp
a_12e77d:
    push rbx
a_12e77e:
    mov rbx, rdi
a_12e781:
    sub rsp, 0x30
a_12e785:
    mov r13, rsi
a_12e788:
    lea r14, [rsp + 0x10]
a_12e78d:
    mov dword ptr [rsp + 0xc], r8d
a_12e792:
    xor esi, esi
a_12e794:
    mov rbp, rdx
a_12e797:
    mov r12, rcx
a_12e79a:
    mov edx, 0x20
a_12e79f:
    mov rdi, r14
a_12e7a2:
    call qword ptr [rip + d_18a650]
a_12e7a8:
    test rbx, rbx
a_12e7ab:
    mov r8d, dword ptr [rsp + 0xc]
a_12e7b0:
    .byte 0x75
    .byte (a_12e7b6 - . - 1) & 0xff
a_12e7b2:
    xor eax, eax
a_12e7b4:
    .byte 0xeb
    .byte (a_12e7de - . - 1) & 0xff
a_12e7b6:
    mov rcx, r14
a_12e7b9:
    lea rdx, [rip - 0x2f79]
a_12e7c0:
    mov rsi, r12
a_12e7c3:
    mov rdi, rbp
a_12e7c6:
    mov qword ptr [rsp + 0x20], rbx
a_12e7cb:
    mov qword ptr [rsp + 0x18], r13
a_12e7d0:
    call a_12e654
a_12e7d5:
    test eax, eax
a_12e7d7:
    .byte 0x74
    .byte (a_12e7b2 - . - 1) & 0xff
a_12e7d9:
    mov rax, qword ptr [rsp + 0x10]
a_12e7de:
    add rsp, 0x30
a_12e7e2:
    pop rbx
a_12e7e3:
    pop rbp
a_12e7e4:
    pop r12
a_12e7e6:
    pop r13
a_12e7e8:
    pop r14
a_12e7ea:
    ret
