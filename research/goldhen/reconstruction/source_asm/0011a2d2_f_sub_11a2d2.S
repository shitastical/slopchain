/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11a2d2, "ax"
    .globl f_sub_11a2d2
f_sub_11a2d2:
    .globl a_11a2d2
a_11a2d2:
    endbr64
a_11a2d6:
    mov eax, dword ptr [rip + d_18aa7c]
a_11a2dc:
    mov rsi, rdi
a_11a2df:
    vmovss xmm0, dword ptr [rip + d_1858cc]
a_11a2e7:
    sub eax, 2
a_11a2ea:
    cmp eax, 3
a_11a2ed:
    .byte 0x77
    .byte (a_11a2fb - . - 1) & 0xff
a_11a2ef:
    lea rdx, [rip + d_182da8]
a_11a2f6:
    vmovss xmm0, dword ptr [rdx + rax*4]
a_11a2fb:
    test rsi, rsi
a_11a2fe:
    .byte 0x74
    .byte (a_11a31c - . - 1) & 0xff
a_11a300:
    mov rax, qword ptr [rsi]
a_11a303:
    test rax, rax
a_11a306:
    .byte 0x74
    .byte (a_11a31c - . - 1) & 0xff
a_11a308:
    mov rdi, qword ptr [rax]
a_11a30b:
    test rdi, rdi
a_11a30e:
    .byte 0x74
    .byte (a_11a31c - . - 1) & 0xff
a_11a310:
    lea rdx, [rip + d_187eef]
a_11a317:
    jmp a_13855f
a_11a31c:
    ret
