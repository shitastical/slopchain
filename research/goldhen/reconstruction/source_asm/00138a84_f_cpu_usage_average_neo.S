/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_138a84, "ax"
    .globl f_cpu_usage_average_neo
f_cpu_usage_average_neo:
    .globl a_138a84
a_138a84:
    endbr64
a_138a88:
    cmp byte ptr [rip + d_18a2eb], 0
a_138a8f:
    .byte 0x74
    .byte (a_138b04 - . - 1) & 0xff
a_138a91:
    sub rsp, 0x18
a_138a95:
    movzx esi, byte ptr [rip + d_18aa67]
a_138a9c:
    test sil, sil
a_138a9f:
    .byte 0x74
    .byte (a_138aa8 - . - 1) & 0xff
a_138aa1:
    movzx esi, byte ptr [rip + d_18aa6b]
a_138aa8:
    mov byte ptr [rip + d_18a2e7], sil
a_138aaf:
    call a_119118
a_138ab4:
    cmp dword ptr [rip + 0xac231], 0
a_138abb:
    lea rdi, [rip + d_185615]
a_138ac2:
    vmovss dword ptr [rsp + 0xc], xmm0
a_138ac8:
    vcvtss2sd xmm0, xmm0, dword ptr [rip + 0xac250]
a_138ad0:
    .byte 0x75
    .byte (a_138ad9 - . - 1) & 0xff
a_138ad2:
    lea rdi, [rip + d_18563e]
a_138ad9:
    mov al, 1
a_138adb:
    call a_11e5a2
a_138ae0:
    vxorps xmm1, xmm1, xmm1
a_138ae4:
    vmovss xmm0, dword ptr [rsp + 0xc]
a_138aea:
    lea rdi, [rip + d_185531]
a_138af1:
    movzx edx, byte ptr [rip + d_18a2e7]
a_138af8:
    mov rsi, rax
a_138afb:
    add rsp, 0x18
a_138aff:
    jmp a_119392
a_138b04:
    ret
