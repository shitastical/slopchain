/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_119118, "ax"
    .globl f_sysinfo_sub_119118
f_sysinfo_sub_119118:
    .globl a_119118
a_119118:
    endbr64
a_11911c:
    test sil, sil
a_11911f:
    vxorps xmm0, xmm0, xmm0
a_119123:
    .byte 0x74
    .byte (a_11913f - . - 1) & 0xff
a_119125:
    mov eax, dword ptr [rdi]
a_119127:
    vcvtsi2ss xmm0, xmm0, eax
a_11912b:
    vmulss xmm0, xmm0, dword ptr [rip + d_1856cc]
a_119133:
    inc eax
a_119135:
    vaddss xmm0, xmm0, dword ptr [rip + d_189744]
a_11913d:
    mov dword ptr [rdi], eax
a_11913f:
    ret
