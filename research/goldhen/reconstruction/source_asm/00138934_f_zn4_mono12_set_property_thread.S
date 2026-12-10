/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_138934, "ax"
    .globl f_zn4_mono12_set_property_thread
f_zn4_mono12_set_property_thread:
    .globl a_138934
a_138934:
    endbr64
a_138938:
    cmp byte ptr [rip + d_18a2eb], 0
a_13893f:
    .byte 0x74
    .byte (a_1389a2 - . - 1) & 0xff
a_138941:
    sub rsp, 0x18
a_138945:
    movzx esi, byte ptr [rip + d_18aa67]
a_13894c:
    test sil, sil
a_13894f:
    .byte 0x74
    .byte (a_138958 - . - 1) & 0xff
a_138951:
    movzx esi, byte ptr [rip + d_18aa6e]
a_138958:
    mov byte ptr [rip + d_18a2e4], sil
a_13895f:
    call a_119118
a_138964:
    mov esi, dword ptr [rip + 0xac3de]
a_13896a:
    lea rdi, [rip + d_1855e2]
a_138971:
    xor eax, eax
a_138973:
    vmovss dword ptr [rsp + 0xc], xmm0
a_138979:
    call a_11e5a2
a_13897e:
    vxorps xmm1, xmm1, xmm1
a_138982:
    vmovss xmm0, dword ptr [rsp + 0xc]
a_138988:
    lea rdi, [rip + d_185551]
a_13898f:
    movzx edx, byte ptr [rip + d_18a2e4]
a_138996:
    mov rsi, rax
a_138999:
    add rsp, 0x18
a_13899d:
    jmp a_119392
a_1389a2:
    ret
