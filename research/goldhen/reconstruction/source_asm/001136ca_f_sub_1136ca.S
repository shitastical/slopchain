/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1136ca, "ax"
    .globl f_sub_1136ca
f_sub_1136ca:
    .globl a_1136ca
a_1136ca:
    endbr64
a_1136ce:
    sub rsp, 0x28
a_1136d2:
    xor eax, eax
a_1136d4:
    mov qword ptr [rsp + 0x18], rsi
a_1136d9:
    mov r10, r8
a_1136dc:
    mov qword ptr [rsp + 0x10], rdx
a_1136e1:
    mov qword ptr [rsp + 8], rcx
a_1136e6:
    call a_113620
a_1136eb:
    mov rcx, qword ptr [rsp + 8]
a_1136f0:
    and eax, 0xfffffffd
a_1136f3:
    mov rdx, qword ptr [rsp + 0x10]
a_1136f8:
    cmp ax, 0x1f9
a_1136fc:
    mov rsi, qword ptr [rsp + 0x18]
a_113701:
    .byte 0x75
    .byte (a_113713 - . - 1) & 0xff
a_113703:
    mov r8d, r9d
a_113706:
    mov rcx, r10
a_113709:
    add rsp, 0x28
a_11370d:
    jmp qword ptr [rip + 0x891ad]
a_113713:
    mov r8, r10
a_113716:
    add rsp, 0x28
a_11371a:
    jmp qword ptr [rip + 0x89198]
