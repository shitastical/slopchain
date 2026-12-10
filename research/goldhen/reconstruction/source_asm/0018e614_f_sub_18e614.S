/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_18e614, "ax"
    .globl f_sub_18e614
f_sub_18e614:
    .globl a_18e614
a_18e614:
    sub rsp, 8
a_18e618:
    lea rax, [rip + 0x588d]
a_18e61f:
    test rdx, rdx
a_18e622:
    mov r10, qword ptr [rax]
a_18e625:
    .byte 0x74
    .byte (a_18e69c - . - 1) & 0xff
a_18e627:
    cmp byte ptr [rdx], 0x2f
a_18e62a:
    mov r9, rdx
a_18e62d:
    .byte 0x74
    .byte (a_18e67c - . - 1) & 0xff
a_18e62f:
    cmp byte ptr [rsi + 0x541], 0
a_18e636:
    lea rax, [rip + d_19305a]
a_18e63d:
    lea r8, [rip + d_19320d]
a_18e644:
    lea rcx, [rsi + 0x540]
a_18e64b:
    lea rdx, [rip + d_1931f3]
a_18e652:
    mov esi, 0x400
a_18e657:
    cmovne r8, rax
a_18e65b:
    xor eax, eax
a_18e65d:
    call r10
a_18e660:
    test eax, eax
a_18e662:
    .byte 0x78
    .byte (a_18e694 - . - 1) & 0xff
a_18e664:
    inc eax
a_18e666:
    cmp eax, 0x400
a_18e66b:
    seta al
a_18e66e:
    add rsp, 8
a_18e672:
    movzx eax, al
a_18e675:
    neg eax
a_18e677:
    ret
    .byte 0x0f, 0x1f, 0x40, 0x00
a_18e67c:
    mov rcx, rdx
a_18e67f:
    xor eax, eax
a_18e681:
    lea rdx, [rip + d_193273]
a_18e688:
    mov esi, 0x400
a_18e68d:
    call r10
a_18e690:
    test eax, eax
a_18e692:
    .byte 0x79
    .byte (a_18e664 - . - 1) & 0xff
a_18e694:
    xor eax, eax
a_18e696:
    add rsp, 8
a_18e69a:
    ret
    .byte 0x90
a_18e69c:
    lea rcx, [rsi + 0x540]
a_18e6a3:
    lea rdx, [rip + d_193273]
a_18e6aa:
    mov esi, 0x400
a_18e6af:
    xor eax, eax
a_18e6b1:
    call r10
a_18e6b4:
    .byte 0xeb
    .byte (a_18e660 - . - 1) & 0xff
