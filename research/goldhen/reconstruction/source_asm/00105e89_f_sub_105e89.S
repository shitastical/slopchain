/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_105e89, "ax"
    .globl f_sub_105e89
f_sub_105e89:
    .globl a_105e89
a_105e89:
    endbr64
a_105e8d:
    push rdx
a_105e8e:
    mov rdi, qword ptr [rsp + 0x10]
a_105e93:
    mov rsi, qword ptr [rsp + 0x20]
a_105e98:
    mov rdx, qword ptr [rsp + 0x28]
a_105e9d:
    test rdi, rdi
a_105ea0:
    sete al
a_105ea3:
    test rsi, rsi
a_105ea6:
    sete cl
a_105ea9:
    or al, cl
a_105eab:
    .byte 0x75
    .byte (a_105ed5 - . - 1) & 0xff
a_105ead:
    cmp rdx, 0xe
a_105eb1:
    .byte 0x76
    .byte (a_105ed5 - . - 1) & 0xff
a_105eb3:
    mov rax, cr0
a_105eb6:
    and rax, 0xfffffffffffeffff
a_105ebc:
    mov cr0, rax
a_105ebf:
    sub rdx, 0xe
a_105ec3:
    call qword ptr [rip + 0x96aa7]
a_105ec9:
    mov rax, cr0
a_105ecc:
    or rax, 0x10000
a_105ed2:
    mov cr0, rax
a_105ed5:
    pop rax
a_105ed6:
    ret
