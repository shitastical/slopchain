/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_127a03, "ax"
    .globl f_mount_sub_127a03
f_mount_sub_127a03:
    .globl a_127a03
a_127a03:
    endbr64
a_127a07:
    push r12
a_127a09:
    push rbp
a_127a0a:
    sub rsp, 0x4d8
a_127a11:
    test al, al
a_127a13:
    mov qword ptr [rsp + 0x428], rsi
a_127a1b:
    mov r10, rdi
a_127a1e:
    mov qword ptr [rsp + 0x430], rdx
a_127a26:
    mov qword ptr [rsp + 0x438], rcx
a_127a2e:
    mov qword ptr [rsp + 0x440], r8
a_127a36:
    mov qword ptr [rsp + 0x448], r9
a_127a3e:
    .byte 0x74
    .byte (a_127a88 - . - 1) & 0xff
a_127a40:
    vmovaps xmmword ptr [rsp + 0x450], xmm0
a_127a49:
    vmovaps xmmword ptr [rsp + 0x460], xmm1
a_127a52:
    vmovaps xmmword ptr [rsp + 0x470], xmm2
a_127a5b:
    vmovaps xmmword ptr [rsp + 0x480], xmm3
a_127a64:
    vmovaps xmmword ptr [rsp + 0x490], xmm4
a_127a6d:
    vmovaps xmmword ptr [rsp + 0x4a0], xmm5
a_127a76:
    vmovaps xmmword ptr [rsp + 0x4b0], xmm6
a_127a7f:
    vmovaps xmmword ptr [rsp + 0x4c0], xmm7
a_127a88:
    xor eax, eax
a_127a8a:
    lea rdi, [rsp + 0x28]
a_127a8f:
    mov ecx, 0xfe
a_127a94:
    lea rbp, [rsp + 0x20]
a_127a99:
    .byte 0xf3, 0xab
a_127a9b:
    lea rax, [rsp + 0x4f0]
a_127aa3:
    mov qword ptr [rsp + 0x20], 0
a_127aac:
    mov qword ptr [rsp + 0x10], rax
a_127ab1:
    lea rax, [rsp + 0x420]
a_127ab9:
    mov dword ptr [rsp + 8], 8
a_127ac1:
    mov rsi, r10
a_127ac4:
    mov dword ptr [rsp + 0xc], 0x30
a_127acc:
    lea rdx, [rsp + 8]
a_127ad1:
    mov qword ptr [rsp + 0x18], rax
a_127ad6:
    mov rdi, rbp
a_127ad9:
    call qword ptr [rip + d_18a660]
a_127adf:
    mov esi, 0x1ff
a_127ae4:
    mov rdi, rbp
a_127ae7:
    call qword ptr [rip + d_18a8d8]
a_127aed:
    cmp eax, 0x80020011
a_127af2:
    mov r12d, eax
a_127af5:
    .byte 0x75
    .byte (a_127b04 - . - 1) & 0xff
a_127af7:
    mov esi, 0x1ff
a_127afc:
    mov rdi, rbp
a_127aff:
    call a_11c06d
a_127b04:
    add rsp, 0x4d8
a_127b0b:
    mov eax, r12d
a_127b0e:
    pop rbp
a_127b0f:
    pop r12
a_127b11:
    ret
