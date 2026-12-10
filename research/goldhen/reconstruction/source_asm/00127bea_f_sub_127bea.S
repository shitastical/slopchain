/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_127bea, "ax"
    .globl f_sub_127bea
f_sub_127bea:
    .globl a_127bea
a_127bea:
    endbr64
a_127bee:
    push r13
a_127bf0:
    mov r13, rdx
a_127bf3:
    push r12
a_127bf5:
    mov edx, 0x1ff
a_127bfa:
    push rbp
a_127bfb:
    mov r12, rsi
a_127bfe:
    mov esi, 0x202
a_127c03:
    call qword ptr [rip + d_18a8b8]
a_127c09:
    mov ebp, eax
a_127c0b:
    xor eax, eax
a_127c0d:
    test ebp, ebp
a_127c0f:
    .byte 0x78
    .byte (a_127c2c - . - 1) & 0xff
a_127c11:
    mov rdx, r13
a_127c14:
    mov rsi, r12
a_127c17:
    mov edi, ebp
a_127c19:
    call qword ptr [rip + d_18a8a8]
a_127c1f:
    mov edi, ebp
a_127c21:
    call qword ptr [rip + d_18a8a0]
a_127c27:
    mov eax, 1
a_127c2c:
    pop rbp
a_127c2d:
    pop r12
a_127c2f:
    pop r13
a_127c31:
    ret
