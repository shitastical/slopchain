/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_138c3a, "ax"
    .globl f_sub_138c3a
f_sub_138c3a:
    .globl a_138c3a
a_138c3a:
    endbr64
a_138c3e:
    cmp byte ptr [rip + d_18a2eb], 0
a_138c45:
    .byte 0x74
    .byte (a_138cba - . - 1) & 0xff
a_138c47:
    sub rsp, 0x18
a_138c4b:
    movzx esi, byte ptr [rip + d_18aa67]
a_138c52:
    test sil, sil
a_138c55:
    .byte 0x74
    .byte (a_138c5e - . - 1) & 0xff
a_138c57:
    movzx esi, byte ptr [rip + d_18aa68]
a_138c5e:
    mov byte ptr [rip + d_18a2ea], sil
a_138c65:
    call a_119118
a_138c6a:
    mov edx, dword ptr [rip + 0xac0a0]
a_138c70:
    lea rdi, [rip + d_1856a9]
a_138c77:
    mov esi, dword ptr [rip + 0xac08b]
a_138c7d:
    mov al, 1
a_138c7f:
    vmovss dword ptr [rsp + 0xc], xmm0
a_138c85:
    vcvtss2sd xmm0, xmm0, dword ptr [rip + 0xac087]
a_138c8d:
    call a_11e5a2
a_138c92:
    vxorps xmm1, xmm1, xmm1
a_138c96:
    vmovss xmm2, dword ptr [rsp + 0xc]
a_138c9c:
    lea rdi, [rip + d_18551d]
a_138ca3:
    movzx edx, byte ptr [rip + d_18a2ea]
a_138caa:
    mov rsi, rax
a_138cad:
    add rsp, 0x18
a_138cb1:
    vmovss xmm0, xmm2, xmm2
a_138cb5:
    jmp a_119392
a_138cba:
    ret
