/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11e5a2, "ax"
    .globl f_overlay_sub_11e5a2
f_overlay_sub_11e5a2:
    .globl a_11e5a2
a_11e5a2:
    endbr64
a_11e5a6:
    push rbp
a_11e5a7:
    mov r10, rdi
a_11e5aa:
    sub rsp, 0x2d0
a_11e5b1:
    test al, al
a_11e5b3:
    mov qword ptr [rsp + 0x228], rsi
a_11e5bb:
    mov qword ptr [rsp + 0x230], rdx
a_11e5c3:
    mov qword ptr [rsp + 0x238], rcx
a_11e5cb:
    mov qword ptr [rsp + 0x240], r8
a_11e5d3:
    mov qword ptr [rsp + 0x248], r9
a_11e5db:
    .byte 0x74
    .byte (a_11e625 - . - 1) & 0xff
a_11e5dd:
    vmovaps xmmword ptr [rsp + 0x250], xmm0
a_11e5e6:
    vmovaps xmmword ptr [rsp + 0x260], xmm1
a_11e5ef:
    vmovaps xmmword ptr [rsp + 0x270], xmm2
a_11e5f8:
    vmovaps xmmword ptr [rsp + 0x280], xmm3
a_11e601:
    vmovaps xmmword ptr [rsp + 0x290], xmm4
a_11e60a:
    vmovaps xmmword ptr [rsp + 0x2a0], xmm5
a_11e613:
    vmovaps xmmword ptr [rsp + 0x2b0], xmm6
a_11e61c:
    vmovaps xmmword ptr [rsp + 0x2c0], xmm7
a_11e625:
    lea rax, [rsp + 0x2e0]
a_11e62d:
    lea rbp, [rsp + 0x20]
a_11e632:
    mov qword ptr [rsp + 0x10], rax
a_11e637:
    lea rax, [rsp + 0x220]
a_11e63f:
    mov dword ptr [rsp + 8], 8
a_11e647:
    lea rdx, [rsp + 8]
a_11e64c:
    mov dword ptr [rsp + 0xc], 0x30
a_11e654:
    mov rsi, r10
a_11e657:
    mov qword ptr [rsp + 0x18], rax
a_11e65c:
    mov rdi, rbp
a_11e65f:
    call qword ptr [rip + d_18a660]
a_11e665:
    mov rdi, qword ptr [rip + d_18a9d0]
a_11e66c:
    mov rsi, rbp
a_11e66f:
    call qword ptr [rip + d_18a448]
a_11e675:
    add rsp, 0x2d0
a_11e67c:
    pop rbp
a_11e67d:
    ret
