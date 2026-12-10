/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_105f2a, "ax"
    .globl f_sub_105f2a
f_sub_105f2a:
    .globl a_105f2a
a_105f2a:
    endbr64
a_105f2e:
    vmovsd xmm2, qword ptr [rip + d_19afc8]
a_105f36:
    xor edx, edx
a_105f38:
    xor ecx, ecx
a_105f3a:
    mov esi, 7
a_105f3f:
    vxorps xmm0, xmm0, xmm0
a_105f43:
    movsx eax, byte ptr [rdi + rdx]
a_105f47:
    cmp al, 0x2e
a_105f49:
    .byte 0x75
    .byte (a_105f51 - . - 1) & 0xff
a_105f4b:
    mov ecx, esi
a_105f4d:
    sub ecx, edx
a_105f4f:
    .byte 0xeb
    .byte (a_105f68 - . - 1) & 0xff
a_105f51:
    vcvtss2sd xmm0, xmm0, xmm0
a_105f55:
    vmulsd xmm0, xmm0, xmm2
a_105f59:
    sub eax, 0x30
a_105f5c:
    vcvtsi2sd xmm1, xmm1, eax
a_105f60:
    vaddsd xmm1, xmm1, xmm0
a_105f64:
    vcvtsd2ss xmm0, xmm1, xmm1
a_105f68:
    inc rdx
a_105f6b:
    cmp rdx, 8
a_105f6f:
    .byte 0x75
    .byte (a_105f43 - . - 1) & 0xff
a_105f71:
    vmovss xmm1, dword ptr [rip + d_19afd0]
a_105f79:
    sub ecx, 1
a_105f7c:
    .byte 0x72
    .byte (a_105f84 - . - 1) & 0xff
a_105f7e:
    vdivss xmm0, xmm0, xmm1
a_105f82:
    .byte 0xeb
    .byte (a_105f79 - . - 1) & 0xff
a_105f84:
    ret
