/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_138b06, "ax"
    .globl f_cpu_usage
f_cpu_usage:
    .globl a_138b06
a_138b06:
    endbr64
a_138b0a:
    cmp byte ptr [rip + d_18a2eb], 0
a_138b11:
    .byte 0x0f, 0x84
    .long a_138bb6 - . - 4
a_138b17:
    sub rsp, 0x18
a_138b1b:
    movzx esi, byte ptr [rip + d_18aa67]
a_138b22:
    test sil, sil
a_138b25:
    .byte 0x74
    .byte (a_138b2e - . - 1) & 0xff
a_138b27:
    movzx esi, byte ptr [rip + d_18aa6a]
a_138b2e:
    mov byte ptr [rip + d_18a2e8], sil
a_138b35:
    call a_119118
a_138b3a:
    vcvtss2sd xmm1, xmm1, dword ptr [rip + 0xac1ea]
a_138b42:
    lea rdi, [rip + d_185659]
a_138b49:
    mov al, 8
a_138b4b:
    vmovss dword ptr [rsp + 0xc], xmm0
a_138b51:
    vcvtss2sd xmm7, xmm7, dword ptr [rip + 0xac1eb]
a_138b59:
    vcvtss2sd xmm0, xmm0, dword ptr [rip + 0xac1c7]
a_138b61:
    vcvtss2sd xmm6, xmm6, dword ptr [rip + 0xac1d7]
a_138b69:
    vcvtss2sd xmm5, xmm5, dword ptr [rip + 0xac1cb]
a_138b71:
    vcvtss2sd xmm4, xmm4, dword ptr [rip + 0xac1bf]
a_138b79:
    vcvtss2sd xmm3, xmm3, dword ptr [rip + 0xac1b3]
a_138b81:
    vcvtss2sd xmm2, xmm2, dword ptr [rip + 0xac1a7]
a_138b89:
    call a_11e5a2
a_138b8e:
    vxorps xmm1, xmm1, xmm1
a_138b92:
    vmovss xmm8, dword ptr [rsp + 0xc]
a_138b98:
    lea rdi, [rip + d_185527]
a_138b9f:
    movzx edx, byte ptr [rip + d_18a2e8]
a_138ba6:
    mov rsi, rax
a_138ba9:
    add rsp, 0x18
a_138bad:
    vmovss xmm0, xmm8, xmm8
a_138bb1:
    jmp a_119392
a_138bb6:
    ret
