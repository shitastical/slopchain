/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11e478, "ax"
    .globl f_sub_11e478
f_sub_11e478:
    .globl a_11e478
a_11e478:
    endbr64
a_11e47c:
    push rbp
a_11e47d:
    mov r10, rdi
a_11e480:
    sub rsp, 0x2d0
a_11e487:
    test al, al
a_11e489:
    mov qword ptr [rsp + 0x228], rsi
a_11e491:
    mov qword ptr [rsp + 0x230], rdx
a_11e499:
    mov qword ptr [rsp + 0x238], rcx
a_11e4a1:
    mov qword ptr [rsp + 0x240], r8
a_11e4a9:
    mov qword ptr [rsp + 0x248], r9
a_11e4b1:
    .byte 0x74
    .byte (a_11e4fb - . - 1) & 0xff
a_11e4b3:
    vmovaps xmmword ptr [rsp + 0x250], xmm0
a_11e4bc:
    vmovaps xmmword ptr [rsp + 0x260], xmm1
a_11e4c5:
    vmovaps xmmword ptr [rsp + 0x270], xmm2
a_11e4ce:
    vmovaps xmmword ptr [rsp + 0x280], xmm3
a_11e4d7:
    vmovaps xmmword ptr [rsp + 0x290], xmm4
a_11e4e0:
    vmovaps xmmword ptr [rsp + 0x2a0], xmm5
a_11e4e9:
    vmovaps xmmword ptr [rsp + 0x2b0], xmm6
a_11e4f2:
    vmovaps xmmword ptr [rsp + 0x2c0], xmm7
a_11e4fb:
    lea rax, [rsp + 0x2e0]
a_11e503:
    lea rbp, [rsp + 0x20]
a_11e508:
    mov qword ptr [rsp + 0x10], rax
a_11e50d:
    lea rax, [rsp + 0x220]
a_11e515:
    mov dword ptr [rsp + 8], 8
a_11e51d:
    mov rsi, r10
a_11e520:
    mov dword ptr [rsp + 0xc], 0x30
a_11e528:
    lea rdx, [rsp + 8]
a_11e52d:
    mov qword ptr [rsp + 0x18], rax
a_11e532:
    mov rdi, rbp
a_11e535:
    call qword ptr [rip + d_18a660]
a_11e53b:
    mov rdi, qword ptr [rip + d_18a9d0]
a_11e542:
    mov rsi, rbp
a_11e545:
    call qword ptr [rip + d_18a460]
a_11e54b:
    test rax, rax
a_11e54e:
    .byte 0x74
    .byte (a_11e559 - . - 1) & 0xff
a_11e550:
    mov rdi, rax
a_11e553:
    call qword ptr [rip + d_18a4a8]
a_11e559:
    add rsp, 0x2d0
a_11e560:
    pop rbp
a_11e561:
    ret
