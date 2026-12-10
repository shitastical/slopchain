/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1384c3, "ax"
    .globl f_sub_1384c3
f_sub_1384c3:
    .globl a_1384c3
a_1384c3:
    endbr64
a_1384c7:
    test rdi, rdi
a_1384ca:
    .byte 0x74
    .byte (a_138507 - . - 1) & 0xff
a_1384cc:
    push rbp
a_1384cd:
    mov rbp, rsi
a_1384d0:
    sub rsp, 0x10
a_1384d4:
    test rsi, rsi
a_1384d7:
    .byte 0x75
    .byte (a_1384dd - . - 1) & 0xff
a_1384d9:
    xor eax, eax
a_1384db:
    .byte 0xeb
    .byte (a_138501 - . - 1) & 0xff
a_1384dd:
    mov rsi, rdx
a_1384e0:
    call qword ptr [rip + d_18a498]
a_1384e6:
    test rax, rax
a_1384e9:
    mov rsi, rax
a_1384ec:
    .byte 0x74
    .byte (a_1384d9 - . - 1) & 0xff
a_1384ee:
    lea rdx, [rsp + 8]
a_1384f3:
    mov rdi, rbp
a_1384f6:
    call qword ptr [rip + d_18a408]
a_1384fc:
    mov rax, qword ptr [rsp + 8]
a_138501:
    add rsp, 0x10
a_138505:
    pop rbp
a_138506:
    ret
a_138507:
    xor eax, eax
a_138509:
    ret
