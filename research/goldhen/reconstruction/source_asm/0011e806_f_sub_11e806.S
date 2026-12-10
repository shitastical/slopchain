/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11e806, "ax"
    .globl f_sub_11e806
f_sub_11e806:
    .globl a_11e806
a_11e806:
    endbr64
a_11e80a:
    push r13
a_11e80c:
    push r12
a_11e80e:
    sub rsp, 0x18
a_11e812:
    mov r12, rcx
a_11e815:
    mov qword ptr [rsp + 8], rdi
a_11e81a:
    mov r13d, r8d
a_11e81d:
    call a_11e562
a_11e822:
    test rax, rax
a_11e825:
    .byte 0x74
    .byte (a_11e842 - . - 1) & 0xff
a_11e827:
    mov rdi, qword ptr [rsp + 8]
a_11e82c:
    add rsp, 0x18
a_11e830:
    mov ecx, r13d
a_11e833:
    mov rdx, r12
a_11e836:
    pop r12
a_11e838:
    pop r13
a_11e83a:
    mov rsi, rax
a_11e83d:
    jmp a_11e7be
a_11e842:
    add rsp, 0x18
a_11e846:
    xor eax, eax
a_11e848:
    pop r12
a_11e84a:
    pop r13
a_11e84c:
    ret
