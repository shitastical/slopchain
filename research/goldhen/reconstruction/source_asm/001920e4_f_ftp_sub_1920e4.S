/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1920e4, "ax"
    .globl f_ftp_sub_1920e4
f_ftp_sub_1920e4:
    .globl a_1920e4
a_1920e4:
    endbr64
a_1920e8:
    push rbp
a_1920e9:
    mov r10, rdi
a_1920ec:
    sub rsp, 0x2d0
a_1920f3:
    test al, al
a_1920f5:
    mov qword ptr [rsp + 0x228], rsi
a_1920fd:
    mov qword ptr [rsp + 0x230], rdx
a_192105:
    mov qword ptr [rsp + 0x238], rcx
a_19210d:
    mov qword ptr [rsp + 0x240], r8
a_192115:
    mov qword ptr [rsp + 0x248], r9
a_19211d:
    .byte 0x74
    .byte (a_192167 - . - 1) & 0xff
a_19211f:
    vmovaps xmmword ptr [rsp + 0x250], xmm0
a_192128:
    vmovaps xmmword ptr [rsp + 0x260], xmm1
a_192131:
    vmovaps xmmword ptr [rsp + 0x270], xmm2
a_19213a:
    vmovaps xmmword ptr [rsp + 0x280], xmm3
a_192143:
    vmovaps xmmword ptr [rsp + 0x290], xmm4
a_19214c:
    vmovaps xmmword ptr [rsp + 0x2a0], xmm5
a_192155:
    vmovaps xmmword ptr [rsp + 0x2b0], xmm6
a_19215e:
    vmovaps xmmword ptr [rsp + 0x2c0], xmm7
a_192167:
    lea rax, [rsp + 0x2e0]
a_19216f:
    lea rbp, [rsp + 0x20]
a_192174:
    mov qword ptr [rsp + 0x10], rax
a_192179:
    lea rax, [rsp + 0x220]
a_192181:
    mov qword ptr [rsp + 0x18], rax
a_192186:
    lea rax, [rip + 0x1d07]
a_19218d:
    mov dword ptr [rsp + 8], 8
a_192195:
    mov dword ptr [rsp + 0xc], 0x30
a_19219d:
    lea rdx, [rsp + 8]
a_1921a2:
    mov rsi, r10
a_1921a5:
    mov rdi, rbp
a_1921a8:
    call qword ptr [rax]
a_1921aa:
    mov rsi, rbp
a_1921ad:
    mov edi, 4
a_1921b2:
    call a_191fe4
a_1921b7:
    add rsp, 0x2d0
a_1921be:
    pop rbp
a_1921bf:
    ret
