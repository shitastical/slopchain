/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1264a2, "ax"
    .globl f_uicolor_ctor
f_uicolor_ctor:
    .globl a_1264a2
a_1264a2:
    endbr64
a_1264a6:
    push r12
a_1264a8:
    push rbp
a_1264a9:
    sub rsp, 0x18
a_1264ad:
    mov rsi, qword ptr [rip + d_18a960]
a_1264b4:
    mov rdi, qword ptr [rip + d_18a9b0]
a_1264bb:
    lea rdx, [rip + d_188a22]
a_1264c2:
    vmovss dword ptr [rsp + 0xc], xmm0
a_1264c8:
    vmovss dword ptr [rsp + 8], xmm1
a_1264ce:
    vmovss dword ptr [rsp + 4], xmm2
a_1264d4:
    vmovss dword ptr [rsp], xmm3
a_1264d9:
    call a_11e562
a_1264de:
    mov rdi, rax
a_1264e1:
    mov rbp, rax
a_1264e4:
    call a_11e56c
a_1264e9:
    mov rdi, rax
a_1264ec:
    call qword ptr [rip + d_18a478]
a_1264f2:
    mov rdi, qword ptr [rip + d_18a9b0]
a_1264f9:
    mov ecx, 4
a_1264fe:
    lea rdx, [rip + d_1853f1]
a_126505:
    mov rsi, rbp
a_126508:
    mov r12, rax
a_12650b:
    call a_11e7be
a_126510:
    test rax, rax
a_126513:
    .byte 0x74
    .byte (a_12653a - . - 1) & 0xff
a_126515:
    test r12, r12
a_126518:
    vmovss xmm3, dword ptr [rsp]
a_12651d:
    vmovss xmm2, dword ptr [rsp + 4]
a_126523:
    vmovss xmm1, dword ptr [rsp + 8]
a_126529:
    vmovss xmm0, dword ptr [rsp + 0xc]
a_12652f:
    .byte 0x74
    .byte (a_126538 - . - 1) & 0xff
a_126531:
    mov rdi, r12
a_126534:
    call rax
a_126536:
    .byte 0xeb
    .byte (a_12653a - . - 1) & 0xff
a_126538:
    call rax
a_12653a:
    add rsp, 0x18
a_12653e:
    mov rax, r12
a_126541:
    pop rbp
a_126542:
    pop r12
a_126544:
    ret
