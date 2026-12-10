/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_12a19c, "ax"
    .globl f_cheat_sub_12a19c
f_cheat_sub_12a19c:
    .globl a_12a19c
a_12a19c:
    endbr64
a_12a1a0:
    push r12
a_12a1a2:
    push rbp
a_12a1a3:
    push rbx
a_12a1a4:
    mov rbp, rsi
a_12a1a7:
    sub rsp, 0x20
a_12a1ab:
    cmp rsi, 2
a_12a1af:
    mov qword ptr [rsp + 0x10], 0
a_12a1b8:
    mov rbx, rdi
a_12a1bb:
    mov qword ptr [rsp + 8], rdi
a_12a1c0:
    mov qword ptr [rsp + 0x18], rsi
a_12a1c5:
    .byte 0x76
    .byte (a_12a1e1 - . - 1) & 0xff
a_12a1c7:
    cmp byte ptr [rdi], 0xef
a_12a1ca:
    .byte 0x75
    .byte (a_12a1e1 - . - 1) & 0xff
a_12a1cc:
    cmp byte ptr [rdi + 1], 0xbb
a_12a1d0:
    .byte 0x75
    .byte (a_12a1e1 - . - 1) & 0xff
a_12a1d2:
    cmp byte ptr [rdi + 2], 0xbf
a_12a1d6:
    .byte 0x75
    .byte (a_12a1e1 - . - 1) & 0xff
a_12a1d8:
    mov qword ptr [rsp + 0x10], 3
a_12a1e1:
    mov rax, qword ptr [rsp + 0x10]
a_12a1e6:
    cmp rax, rbp
a_12a1e9:
    .byte 0x73
    .byte (a_12a1f9 - . - 1) & 0xff
a_12a1eb:
    cmp byte ptr [rbx + rax], 0x3f
a_12a1ef:
    .byte 0x75
    .byte (a_12a1f9 - . - 1) & 0xff
a_12a1f1:
    inc rax
a_12a1f4:
    mov qword ptr [rsp + 0x10], rax
a_12a1f9:
    lea r12, [rsp + 8]
a_12a1fe:
    mov rdi, r12
a_12a201:
    call a_12981c
a_12a206:
    mov rax, qword ptr [rsp + 0x18]
a_12a20b:
    cmp qword ptr [rsp + 0x10], rax
a_12a210:
    .byte 0x72
    .byte (a_12a216 - . - 1) & 0xff
a_12a212:
    xor eax, eax
a_12a214:
    .byte 0xeb
    .byte (a_12a23c - . - 1) & 0xff
a_12a216:
    mov rdi, r12
a_12a219:
    call a_129c76
a_12a21e:
    test rax, rax
a_12a221:
    mov r12, rax
a_12a224:
    .byte 0x74
    .byte (a_12a212 - . - 1) & 0xff
a_12a226:
    mov edi, 0x18
a_12a22b:
    call qword ptr [rip + d_18a698]
a_12a231:
    mov qword ptr [rax], rbx
a_12a234:
    mov qword ptr [rax + 8], rbp
a_12a238:
    mov qword ptr [rax + 0x10], r12
a_12a23c:
    add rsp, 0x20
a_12a240:
    pop rbx
a_12a241:
    pop rbp
a_12a242:
    pop r12
a_12a244:
    ret
