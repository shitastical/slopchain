/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_129794, "ax"
    .globl f_sub_129794
f_sub_129794:
    .globl a_129794
a_129794:
    push r12
a_129796:
    push rbp
a_129797:
    push rbx
a_129798:
    mov rbp, qword ptr [rdi + 8]
a_12979c:
    mov rbx, rdi
a_12979f:
    mov r12, rsi
a_1297a2:
    cmp qword ptr [rbx + 0x10], rbp
a_1297a6:
    .byte 0x76
    .byte (a_1297ce - . - 1) & 0xff
a_1297a8:
    mov rax, qword ptr [rbx]
a_1297ab:
    movzx edi, byte ptr [rax + rbp]
a_1297af:
    call qword ptr [rip + d_18a4e0]
a_1297b5:
    test eax, eax
a_1297b7:
    .byte 0x75
    .byte (a_1297c9 - . - 1) & 0xff
a_1297b9:
    test r12, r12
a_1297bc:
    .byte 0x75
    .byte (a_1297c6 - . - 1) & 0xff
a_1297be:
    mov rax, qword ptr [rbx]
a_1297c1:
    mov al, byte ptr [rax + rbp]
a_1297c4:
    .byte 0xeb
    .byte (a_1297d0 - . - 1) & 0xff
a_1297c6:
    xor r12d, r12d
a_1297c9:
    inc rbp
a_1297cc:
    .byte 0xeb
    .byte (a_1297a2 - . - 1) & 0xff
a_1297ce:
    xor eax, eax
a_1297d0:
    pop rbx
a_1297d1:
    pop rbp
a_1297d2:
    pop r12
a_1297d4:
    ret
