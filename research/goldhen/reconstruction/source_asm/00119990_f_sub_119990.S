/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_119990, "ax"
    .globl f_sub_119990
f_sub_119990:
    .globl a_119990
a_119990:
    endbr64
a_119994:
    push r14
a_119996:
    push r13
a_119998:
    push r12
a_11999a:
    push rbp
a_11999b:
    push rbx
a_11999c:
    xor eax, eax
a_11999e:
    sub rsp, 0x110
a_1199a5:
    mov rbx, rcx
a_1199a8:
    mov r12, rdi
a_1199ab:
    mov ecx, 0x3e
a_1199b0:
    lea rdi, [rsp + 0x18]
a_1199b5:
    mov qword ptr [rsp + 0x10], 0
a_1199be:
    mov qword ptr [rsp + 8], rdx
a_1199c3:
    mov rbp, rsi
a_1199c6:
    mov r13, r8
a_1199c9:
    mov edx, 6
a_1199ce:
    .byte 0xf3, 0xab
a_1199d0:
    lea rsi, [rip + d_185706]
a_1199d7:
    mov rdi, rbx
a_1199da:
    call qword ptr [rip + d_18a630]
a_1199e0:
    mov r9, qword ptr [rsp + 8]
a_1199e5:
    test eax, eax
a_1199e7:
    .byte 0x75
    .byte (a_1199ed - . - 1) & 0xff
a_1199e9:
    add rbx, 5
a_1199ed:
    lea r14, [rsp + 0x10]
a_1199f2:
    mov r8, rbp
a_1199f5:
    push r13
a_1199f7:
    mov rcx, r12
a_1199fa:
    push rbx
a_1199fb:
    mov rdi, r14
a_1199fe:
    lea rdx, [rip + d_18570d]
a_119a05:
    mov esi, 0x100
a_119a0a:
    xor eax, eax
a_119a0c:
    call qword ptr [rip + d_18a668]
a_119a12:
    mov rdi, r14
a_119a15:
    call a_11bc08
a_119a1a:
    add rsp, 0x120
a_119a21:
    pop rbx
a_119a22:
    pop rbp
a_119a23:
    pop r12
a_119a25:
    pop r13
a_119a27:
    pop r14
a_119a29:
    ret
