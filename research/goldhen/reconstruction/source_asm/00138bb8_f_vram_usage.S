/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_138bb8, "ax"
    .globl f_vram_usage
f_vram_usage:
    .globl a_138bb8
a_138bb8:
    endbr64
a_138bbc:
    cmp byte ptr [rip + d_18a2eb], 0
a_138bc3:
    .byte 0x74
    .byte (a_138c38 - . - 1) & 0xff
a_138bc5:
    sub rsp, 0x18
a_138bc9:
    movzx esi, byte ptr [rip + d_18aa67]
a_138bd0:
    test sil, sil
a_138bd3:
    .byte 0x74
    .byte (a_138bdc - . - 1) & 0xff
a_138bd5:
    movzx esi, byte ptr [rip + d_18aa69]
a_138bdc:
    mov byte ptr [rip + d_18a2e9], sil
a_138be3:
    call a_119118
a_138be8:
    mov edx, dword ptr [rip + 0xac112]
a_138bee:
    lea rdi, [rip + d_1856a8]
a_138bf5:
    mov esi, dword ptr [rip + 0xac0fd]
a_138bfb:
    mov al, 1
a_138bfd:
    vmovss dword ptr [rsp + 0xc], xmm0
a_138c03:
    vcvtss2sd xmm0, xmm0, dword ptr [rip + 0xac0f9]
a_138c0b:
    call a_11e5a2
a_138c10:
    vxorps xmm1, xmm1, xmm1
a_138c14:
    vmovss xmm2, dword ptr [rsp + 0xc]
a_138c1a:
    lea rdi, [rip + d_18551c]
a_138c21:
    movzx edx, byte ptr [rip + d_18a2e9]
a_138c28:
    mov rsi, rax
a_138c2b:
    add rsp, 0x18
a_138c2f:
    vmovss xmm0, xmm2, xmm2
a_138c33:
    jmp a_119392
a_138c38:
    ret
