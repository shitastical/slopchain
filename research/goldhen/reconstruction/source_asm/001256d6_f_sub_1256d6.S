/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1256d6, "ax"
    .globl f_sub_1256d6
f_sub_1256d6:
    .globl a_1256d6
a_1256d6:
    endbr64
a_1256da:
    push rbp
a_1256db:
    mov rbp, rsp
a_1256de:
    push r12
a_1256e0:
    push rbx
a_1256e1:
    and rsp, 0xfffffffffffffff0
a_1256e5:
    sub rsp, 8
a_1256e9:
    mov ebx, dword ptr [rsi + 0x10]
a_1256ec:
    test ebx, ebx
a_1256ee:
    .byte 0x0f, 0x8e
    .long a_12585d - . - 4
a_1256f4:
    mov r11d, dword ptr [rdx + 0x10]
a_1256f8:
    test r11d, r11d
a_1256fb:
    .byte 0x0f, 0x8e
    .long a_12585d - . - 4
a_125701:
    vmovss xmm2, dword ptr [rip + d_1887b4]
a_125709:
    vcvtsi2ss xmm1, xmm1, qword ptr [rdx + 8]
a_12570f:
    vcvtsi2ss xmm0, xmm0, qword ptr [rdx]
a_125714:
    mov r8, rcx
a_125717:
    add rsi, 0x18
a_12571b:
    xor r10d, r10d
a_12571e:
    vdivss xmm1, xmm1, xmm2
a_125722:
    vaddss xmm1, xmm1, xmm0
a_125726:
    vcvtsi2ss xmm0, xmm0, qword ptr [rsi - 0x10]
a_12572c:
    vdivss xmm0, xmm0, xmm2
a_125730:
    vcvtsi2ss xmm2, xmm2, qword ptr [rsi - 0x18]
a_125736:
    vaddss xmm0, xmm0, xmm2
a_12573a:
    vsubss xmm1, xmm1, xmm0
a_12573e:
    mov r12d, dword ptr [rsi + 4]
a_125742:
    lea rax, [rsp - 0x78]
a_125747:
    mov r9, rax
a_12574a:
    xor ecx, ecx
a_12574c:
    cmp dword ptr [rdi + rcx*4], r12d
a_125750:
    .byte 0x75
    .byte (a_125755 - . - 1) & 0xff
a_125752:
    mov qword ptr [r9], rsi
a_125755:
    inc rcx
a_125758:
    add r9, 0x10
a_12575c:
    cmp rcx, 8
a_125760:
    .byte 0x75
    .byte (a_12574c - . - 1) & 0xff
a_125762:
    inc r10d
a_125765:
    add rsi, 0x28
a_125769:
    cmp ebx, r10d
a_12576c:
    .byte 0x75
    .byte (a_12573e - . - 1) & 0xff
a_12576e:
    add rdx, 0x18
a_125772:
    xor r9d, r9d
a_125775:
    mov r10d, dword ptr [rdx + 4]
a_125779:
    mov rsi, rax
a_12577c:
    xor ecx, ecx
a_12577e:
    cmp dword ptr [rdi + rcx*4], r10d
a_125782:
    .byte 0x75
    .byte (a_125788 - . - 1) & 0xff
a_125784:
    mov qword ptr [rsi + 8], rdx
a_125788:
    inc rcx
a_12578b:
    add rsi, 0x10
a_12578f:
    cmp rcx, 8
a_125793:
    .byte 0x75
    .byte (a_12577e - . - 1) & 0xff
a_125795:
    inc r9d
a_125798:
    add rdx, 0x28
a_12579c:
    cmp r11d, r9d
a_12579f:
    .byte 0x75
    .byte (a_125775 - . - 1) & 0xff
a_1257a1:
    vmovss xmm3, dword ptr [rip + d_1887b8]
a_1257a9:
    xor edx, edx
a_1257ab:
    vmovss xmm4, dword ptr [rip + d_1854d4]
a_1257b3:
    vxorps xmm6, xmm6, xmm6
a_1257b7:
    vmovss xmm5, dword ptr [rip + d_1887bc]
a_1257bf:
    mov rsi, qword ptr [rax + 8]
a_1257c3:
    mov rcx, qword ptr [rax]
a_1257c6:
    vcvtsi2ss xmm2, xmm2, qword ptr [rsi + 0x20]
a_1257cc:
    vdivss xmm2, xmm2, xmm3
a_1257d0:
    vcvtsi2ss xmm7, xmm7, qword ptr [rcx + 0x20]
a_1257d6:
    vcvtsi2ss xmm0, xmm0, qword ptr [rsi + 0x18]
a_1257dc:
    vcvtsi2ss xmm8, xmm8, qword ptr [rsi + 8]
a_1257e2:
    vdivss xmm7, xmm7, xmm3
a_1257e6:
    vaddss xmm2, xmm2, xmm0
a_1257ea:
    vcvtsi2ss xmm0, xmm0, qword ptr [rcx + 0x18]
a_1257f0:
    vaddss xmm7, xmm7, xmm0
a_1257f4:
    vcvtsi2ss xmm0, xmm0, qword ptr [rsi + 0x10]
a_1257fa:
    vdivss xmm0, xmm0, xmm3
a_1257fe:
    vaddss xmm0, xmm0, xmm8
a_125803:
    vcvtsi2ss xmm8, xmm8, qword ptr [rcx + 8]
a_125809:
    vaddss xmm0, xmm0, xmm2
a_12580d:
    vcvtsi2ss xmm2, xmm2, qword ptr [rcx + 0x10]
a_125813:
    vdivss xmm2, xmm2, xmm3
a_125817:
    vaddss xmm2, xmm2, xmm8
a_12581c:
    vaddss xmm2, xmm2, xmm7
a_125820:
    vsubss xmm0, xmm0, xmm2
a_125824:
    vdivss xmm0, xmm0, xmm1
a_125828:
    vcomiss xmm0, xmm4
a_12582c:
    .byte 0x77
    .byte (a_12583a - . - 1) & 0xff
a_12582e:
    vcomiss xmm6, xmm0
a_125832:
    .byte 0x76
    .byte (a_12583e - . - 1) & 0xff
a_125834:
    vxorps xmm0, xmm0, xmm0
a_125838:
    .byte 0xeb
    .byte (a_12583e - . - 1) & 0xff
a_12583a:
    vmovss xmm0, xmm4, xmm4
a_12583e:
    vsubss xmm0, xmm4, xmm0
a_125842:
    add rax, 0x10
a_125846:
    vmulss xmm0, xmm0, xmm5
a_12584a:
    vmovss dword ptr [r8 + rdx*4], xmm0
a_125850:
    inc rdx
a_125853:
    cmp rdx, 8
a_125857:
    .byte 0x0f, 0x85
    .long a_1257bf - . - 4
a_12585d:
    lea rsp, [rbp - 0x10]
a_125861:
    pop rbx
a_125862:
    pop r12
a_125864:
    pop rbp
a_125865:
    ret
