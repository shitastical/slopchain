/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1389a4, "ax"
    .globl f_sysinfo_soc
f_sysinfo_soc:
    .globl a_1389a4
a_1389a4:
    endbr64
a_1389a8:
    cmp byte ptr [rip + d_18a2eb], 0
a_1389af:
    .byte 0x74
    .byte (a_138a12 - . - 1) & 0xff
a_1389b1:
    sub rsp, 0x18
a_1389b5:
    movzx esi, byte ptr [rip + d_18aa67]
a_1389bc:
    test sil, sil
a_1389bf:
    .byte 0x74
    .byte (a_1389c8 - . - 1) & 0xff
a_1389c1:
    movzx esi, byte ptr [rip + d_18aa6d]
a_1389c8:
    mov byte ptr [rip + d_18a2e5], sil
a_1389cf:
    call a_119118
a_1389d4:
    mov esi, dword ptr [rip + 0xac33e]
a_1389da:
    lea rdi, [rip + d_1855f3]
a_1389e1:
    xor eax, eax
a_1389e3:
    vmovss dword ptr [rsp + 0xc], xmm0
a_1389e9:
    call a_11e5a2
a_1389ee:
    vxorps xmm1, xmm1, xmm1
a_1389f2:
    vmovss xmm0, dword ptr [rsp + 0xc]
a_1389f8:
    lea rdi, [rip + d_185548]
a_1389ff:
    movzx edx, byte ptr [rip + d_18a2e5]
a_138a06:
    mov rsi, rax
a_138a09:
    add rsp, 0x18
a_138a0d:
    jmp a_119392
a_138a12:
    ret
