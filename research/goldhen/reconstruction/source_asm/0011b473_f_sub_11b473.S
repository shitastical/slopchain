/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11b473, "ax"
    .globl f_sub_11b473
f_sub_11b473:
    .globl a_11b473
a_11b473:
    endbr64
a_11b477:
    push r13
a_11b479:
    push r12
a_11b47b:
    push rbp
a_11b47c:
    push rbx
a_11b47d:
    sub rsp, 0x468
a_11b484:
    mov r13, rdi
a_11b487:
    mov r12, rsi
a_11b48a:
    lea rbp, [rsp + 0x18]
a_11b48f:
    xor esi, esi
a_11b491:
    mov rdi, rbp
a_11b494:
    mov rbx, rdx
a_11b497:
    mov edx, 0x448
a_11b49c:
    call qword ptr [rip + d_18a650]
a_11b4a2:
    mov edx, 0x400
a_11b4a7:
    mov rsi, r13
a_11b4aa:
    mov rdi, rbp
a_11b4ad:
    call qword ptr [rip + d_18a618]
a_11b4b3:
    test r12, r12
a_11b4b6:
    .byte 0x74
    .byte (a_11b4ce - . - 1) & 0xff
a_11b4b8:
    lea rdi, [rsp + 0x418]
a_11b4c0:
    mov edx, 0x40
a_11b4c5:
    mov rsi, r12
a_11b4c8:
    call qword ptr [rip + d_18a618]
a_11b4ce:
    mov edi, 0x114
a_11b4d3:
    call qword ptr [rip + d_18a698]
a_11b4d9:
    mov edi, 7
a_11b4de:
    mov rsi, rbp
a_11b4e1:
    mov qword ptr [rsp + 0x458], rax
a_11b4e9:
    call a_11b214
a_11b4ee:
    mov rdi, qword ptr [rsp + 0x458]
a_11b4f6:
    test eax, eax
a_11b4f8:
    .byte 0x75
    .byte (a_11b4ff - . - 1) & 0xff
a_11b4fa:
    mov qword ptr [rbx], rdi
a_11b4fd:
    .byte 0xeb
    .byte (a_11b514 - . - 1) & 0xff
a_11b4ff:
    mov qword ptr [rbx], 0
a_11b506:
    mov dword ptr [rsp + 0xc], eax
a_11b50a:
    call qword ptr [rip + d_18a690]
a_11b510:
    mov eax, dword ptr [rsp + 0xc]
a_11b514:
    add rsp, 0x468
a_11b51b:
    pop rbx
a_11b51c:
    pop rbp
a_11b51d:
    pop r12
a_11b51f:
    pop r13
a_11b521:
    ret
