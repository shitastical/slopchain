/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11e67e, "ax"
    .globl f_sub_11e67e
f_sub_11e67e:
    .globl a_11e67e
a_11e67e:
    endbr64
a_11e682:
    push r13
a_11e684:
    push r12
a_11e686:
    push rbp
a_11e687:
    mov r12, rdi
a_11e68a:
    sub rsp, 0x2d0
a_11e691:
    test al, al
a_11e693:
    mov qword ptr [rsp + 0x228], rsi
a_11e69b:
    mov qword ptr [rsp + 0x230], rdx
a_11e6a3:
    mov qword ptr [rsp + 0x238], rcx
a_11e6ab:
    mov qword ptr [rsp + 0x240], r8
a_11e6b3:
    mov qword ptr [rsp + 0x248], r9
a_11e6bb:
    .byte 0x74
    .byte (a_11e705 - . - 1) & 0xff
a_11e6bd:
    vmovaps xmmword ptr [rsp + 0x250], xmm0
a_11e6c6:
    vmovaps xmmword ptr [rsp + 0x260], xmm1
a_11e6cf:
    vmovaps xmmword ptr [rsp + 0x270], xmm2
a_11e6d8:
    vmovaps xmmword ptr [rsp + 0x280], xmm3
a_11e6e1:
    vmovaps xmmword ptr [rsp + 0x290], xmm4
a_11e6ea:
    vmovaps xmmword ptr [rsp + 0x2a0], xmm5
a_11e6f3:
    vmovaps xmmword ptr [rsp + 0x2b0], xmm6
a_11e6fc:
    vmovaps xmmword ptr [rsp + 0x2c0], xmm7
a_11e705:
    mov rdi, r12
a_11e708:
    xor ebp, ebp
a_11e70a:
    call qword ptr [rip + d_18a628]
a_11e710:
    test rax, rax
a_11e713:
    .byte 0x74
    .byte (a_11e73a - . - 1) & 0xff
a_11e715:
    mov edi, 0x300
a_11e71a:
    call qword ptr [rip + d_18a698]
a_11e720:
    mov rsi, r12
a_11e723:
    mov rbp, rax
a_11e726:
    mov rdi, rax
a_11e729:
    call qword ptr [rip + d_18a620]
a_11e72f:
    mov rdi, rbp
a_11e732:
    mov r12, rbp
a_11e735:
    call a_127fdc
a_11e73a:
    lea rax, [rsp + 0x2f0]
a_11e742:
    mov dword ptr [rsp + 8], 8
a_11e74a:
    mov qword ptr [rsp + 0x10], rax
a_11e74f:
    lea rax, [rsp + 0x220]
a_11e757:
    mov dword ptr [rsp + 0xc], 0x30
a_11e75f:
    lea r13, [rsp + 0x20]
a_11e764:
    mov qword ptr [rsp + 0x18], rax
a_11e769:
    lea rdx, [rsp + 8]
a_11e76e:
    mov rsi, r12
a_11e771:
    mov rdi, r13
a_11e774:
    call qword ptr [rip + d_18a660]
a_11e77a:
    test rbp, rbp
a_11e77d:
    .byte 0x74
    .byte (a_11e788 - . - 1) & 0xff
a_11e77f:
    mov rdi, rbp
a_11e782:
    call qword ptr [rip + d_18a690]
a_11e788:
    mov rdi, qword ptr [rip + d_18a9d0]
a_11e78f:
    mov rsi, r13
a_11e792:
    call qword ptr [rip + d_18a448]
a_11e798:
    add rsp, 0x2d0
a_11e79f:
    pop rbp
a_11e7a0:
    pop r12
a_11e7a2:
    pop r13
a_11e7a4:
    ret
