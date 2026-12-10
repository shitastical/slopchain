/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_119140, "ax"
    .globl f_sub_119140
f_sub_119140:
    .globl a_119140
a_119140:
    endbr64
a_119144:
    mov eax, dword ptr [rip + d_18aa74]
a_11914a:
    dec eax
a_11914c:
    cmp eax, 4
a_11914f:
    .byte 0x77
    .byte (a_1191ca - . - 1) & 0xff
a_119151:
    lea rdx, [rip + d_182d8c]
a_119158:
    movsxd rax, dword ptr [rdx + rax*4]
a_11915c:
    add rax, rdx
a_11915f:
    notrack jmp rax
a_119162:
    vmovss xmm0, dword ptr [rip + d_1856d0]
a_11916a:
    vmovss xmm2, dword ptr [rip + d_1856d4]
a_119172:
    vmovss xmm1, dword ptr [rip + d_1856d8]
a_11917a:
    .byte 0xeb
    .byte (a_1191ec - . - 1) & 0xff
a_11917c:
    vmovss xmm0, dword ptr [rip + d_1856dc]
a_119184:
    vmovss xmm2, dword ptr [rip + d_1856e0]
a_11918c:
    vmovss xmm1, dword ptr [rip + d_1856e4]
a_119194:
    .byte 0xeb
    .byte (a_1191ec - . - 1) & 0xff
a_119196:
    vmovss xmm0, dword ptr [rip + d_1856d4]
a_11919e:
    vmovss xmm2, dword ptr [rip + d_1856e8]
a_1191a6:
    vmovss xmm1, dword ptr [rip + d_1856ec]
a_1191ae:
    .byte 0xeb
    .byte (a_1191ec - . - 1) & 0xff
a_1191b0:
    vmovss xmm0, dword ptr [rip + d_1856f0]
a_1191b8:
    vmovss xmm2, dword ptr [rip + d_1856f4]
a_1191c0:
    vmovss xmm1, dword ptr [rip + d_1854d4]
a_1191c8:
    .byte 0xeb
    .byte (a_1191ec - . - 1) & 0xff
a_1191ca:
    vmovss xmm0, dword ptr [rip + d_1854d4]
a_1191d2:
    vmovss xmm2, xmm0, xmm0
a_1191d6:
    vmovss xmm1, xmm0, xmm0
a_1191da:
    .byte 0xeb
    .byte (a_1191ec - . - 1) & 0xff
a_1191dc:
    vmovss xmm0, dword ptr [rip + d_1854d4]
a_1191e4:
    vxorps xmm2, xmm2, xmm2
a_1191e8:
    vmovss xmm1, xmm2, xmm2
a_1191ec:
    vmovss dword ptr [rip + d_189738], xmm0
a_1191f4:
    vmovss dword ptr [rip + d_18973c], xmm2
a_1191fc:
    vmovss dword ptr [rip + d_189740], xmm1
a_119204:
    ret
