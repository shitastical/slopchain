/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_138a14, "ax"
    .globl f_sysinfo_cpu
f_sysinfo_cpu:
    .globl a_138a14
a_138a14:
    endbr64
a_138a18:
    cmp byte ptr [rip + d_18a2eb], 0
a_138a1f:
    .byte 0x74
    .byte (a_138a82 - . - 1) & 0xff
a_138a21:
    sub rsp, 0x18
a_138a25:
    movzx esi, byte ptr [rip + d_18aa67]
a_138a2c:
    test sil, sil
a_138a2f:
    .byte 0x74
    .byte (a_138a38 - . - 1) & 0xff
a_138a31:
    movzx esi, byte ptr [rip + d_18aa6c]
a_138a38:
    mov byte ptr [rip + d_18a2e6], sil
a_138a3f:
    call a_119118
a_138a44:
    mov esi, dword ptr [rip + 0xac2d2]
a_138a4a:
    lea rdi, [rip + d_185604]
a_138a51:
    xor eax, eax
a_138a53:
    vmovss dword ptr [rsp + 0xc], xmm0
a_138a59:
    call a_11e5a2
a_138a5e:
    vxorps xmm1, xmm1, xmm1
a_138a62:
    vmovss xmm0, dword ptr [rsp + 0xc]
a_138a68:
    lea rdi, [rip + d_18553f]
a_138a6f:
    movzx edx, byte ptr [rip + d_18a2e6]
a_138a76:
    mov rsi, rax
a_138a79:
    add rsp, 0x18
a_138a7d:
    jmp a_119392
a_138a82:
    ret
