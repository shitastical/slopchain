/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1288de, "ax"
    .globl f_overlay_sub_1288de
f_overlay_sub_1288de:
    .globl a_1288de
a_1288de:
    endbr64
a_1288e2:
    push r12
a_1288e4:
    push rbx
a_1288e5:
    sub rsp, 0x28
a_1288e9:
    mov r12, rdi
a_1288ec:
    mov edi, 0x18
a_1288f1:
    mov qword ptr [rsp + 8], rsi
a_1288f6:
    call a_11c085
a_1288fb:
    mov rdi, rax
a_1288fe:
    mov rbx, rax
a_128901:
    call a_1288ac
a_128906:
    mov rdi, qword ptr [r12 + 8]
a_12890b:
    lea rdx, [rsp + 0x18]
a_128910:
    mov rsi, qword ptr [rsp + 8]
a_128915:
    mov qword ptr [rsp + 0x18], rbx
a_12891a:
    call a_11be38
a_12891f:
    mov r8d, eax
a_128922:
    xor eax, eax
a_128924:
    test r8d, r8d
a_128927:
    .byte 0x75
    .byte (a_128936 - . - 1) & 0xff
a_128929:
    mov rdi, qword ptr [rsp + 0x18]
a_12892e:
    call qword ptr [rip + d_18a690]
a_128934:
    mov al, 1
a_128936:
    add rsp, 0x28
a_12893a:
    pop rbx
a_12893b:
    pop r12
a_12893d:
    ret
