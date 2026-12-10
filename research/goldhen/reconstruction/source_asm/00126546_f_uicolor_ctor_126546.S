/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_126546, "ax"
    .globl f_uicolor_ctor_126546
f_uicolor_ctor_126546:
    .globl a_126546
a_126546:
    endbr64
a_12654a:
    push r12
a_12654c:
    push rbp
a_12654d:
    sub rsp, 0x18
a_126551:
    mov rsi, qword ptr [rip + d_18a960]
a_126558:
    mov rdi, qword ptr [rip + d_18a9b0]
a_12655f:
    lea rdx, [rip + d_188a22]
a_126566:
    vmovss dword ptr [rsp + 0xc], xmm0
a_12656c:
    vmovss dword ptr [rsp + 8], xmm1
a_126572:
    vmovss dword ptr [rsp + 4], xmm2
a_126578:
    call a_11e562
a_12657d:
    mov rdi, rax
a_126580:
    mov rbp, rax
a_126583:
    call a_11e56c
a_126588:
    mov rdi, rax
a_12658b:
    call qword ptr [rip + d_18a478]
a_126591:
    mov rdi, qword ptr [rip + d_18a9b0]
a_126598:
    mov ecx, 3
a_12659d:
    lea rdx, [rip + d_1853f1]
a_1265a4:
    mov rsi, rbp
a_1265a7:
    mov r12, rax
a_1265aa:
    call a_11e7be
a_1265af:
    test rax, rax
a_1265b2:
    .byte 0x74
    .byte (a_1265d4 - . - 1) & 0xff
a_1265b4:
    test r12, r12
a_1265b7:
    vmovss xmm2, dword ptr [rsp + 4]
a_1265bd:
    vmovss xmm1, dword ptr [rsp + 8]
a_1265c3:
    vmovss xmm0, dword ptr [rsp + 0xc]
a_1265c9:
    .byte 0x74
    .byte (a_1265d2 - . - 1) & 0xff
a_1265cb:
    mov rdi, r12
a_1265ce:
    call rax
a_1265d0:
    .byte 0xeb
    .byte (a_1265d4 - . - 1) & 0xff
a_1265d2:
    call rax
a_1265d4:
    add rsp, 0x18
a_1265d8:
    mov rax, r12
a_1265db:
    pop rbp
a_1265dc:
    pop r12
a_1265de:
    ret
