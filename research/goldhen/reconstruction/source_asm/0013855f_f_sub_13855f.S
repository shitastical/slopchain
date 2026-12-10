/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_13855f, "ax"
    .globl f_sub_13855f
f_sub_13855f:
    .globl a_13855f
a_13855f:
    endbr64
a_138563:
    push rbp
a_138564:
    sub rsp, 0x10
a_138568:
    test rdi, rdi
a_13856b:
    vmovss dword ptr [rsp + 0xc], xmm0
a_138571:
    .byte 0x74
    .byte (a_1385c3 - . - 1) & 0xff
a_138573:
    mov rbp, rsi
a_138576:
    mov rsi, rdx
a_138579:
    call qword ptr [rip + d_18a4a0]
a_13857f:
    test rax, rax
a_138582:
    mov rdi, rax
a_138585:
    .byte 0x74
    .byte (a_1385c3 - . - 1) & 0xff
a_138587:
    call qword ptr [rip + d_18a488]
a_13858d:
    test rax, rax
a_138590:
    mov rsi, rax
a_138593:
    .byte 0x74
    .byte (a_1385c3 - . - 1) & 0xff
a_138595:
    mov rdi, qword ptr [rip + d_18a9d0]
a_13859c:
    call qword ptr [rip + d_18a4c8]
a_1385a2:
    test rax, rax
a_1385a5:
    .byte 0x74
    .byte (a_1385c3 - . - 1) & 0xff
a_1385a7:
    test rbp, rbp
a_1385aa:
    vmovss xmm0, dword ptr [rsp + 0xc]
a_1385b0:
    .byte 0x74
    .byte (a_1385bc - . - 1) & 0xff
a_1385b2:
    add rsp, 0x10
a_1385b6:
    mov rdi, rbp
a_1385b9:
    pop rbp
a_1385ba:
    jmp rax
a_1385bc:
    add rsp, 0x10
a_1385c0:
    pop rbp
a_1385c1:
    jmp rax
a_1385c3:
    add rsp, 0x10
a_1385c7:
    pop rbp
a_1385c8:
    ret
