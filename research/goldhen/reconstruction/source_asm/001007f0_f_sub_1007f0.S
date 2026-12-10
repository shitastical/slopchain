/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1007f0, "ax"
    .globl f_sub_1007f0
f_sub_1007f0:
    .globl a_1007f0
a_1007f0:
    push r12
a_1007f2:
    push rbp
a_1007f3:
    sub rsp, 0x18
a_1007f7:
    xor edx, edx
a_1007f9:
    mov qword ptr [rsp + 8], rdi
a_1007fe:
    mov r12d, 0x800f0a25
a_100804:
    mov rbp, qword ptr gs:[0]
a_10080d:
    mov rsi, qword ptr [rip + 0x9bf64]
a_100814:
    mov rdi, rbp
a_100817:
    call qword ptr [rip + 0x9c0b3]
a_10081d:
    mov r9, qword ptr [rsp + 8]
a_100822:
    mov r8d, 0x80
a_100828:
    lea rcx, [rip + d_19a7a0]
a_10082f:
    mov edx, 0x90
a_100834:
    lea rdi, [r9 + 0x10]
a_100838:
    mov rsi, rdi
a_10083b:
    call qword ptr [rip + 0x9c00f]
a_100841:
    test eax, eax
a_100843:
    .byte 0x75
    .byte (a_100848 - . - 1) & 0xff
a_100845:
    mov r12d, eax
a_100848:
    mov rsi, qword ptr [rip + 0x9bf29]
a_10084f:
    mov rdi, rbp
a_100852:
    call qword ptr [rip + 0x9c070]
a_100858:
    add rsp, 0x18
a_10085c:
    mov eax, r12d
a_10085f:
    pop rbp
a_100860:
    pop r12
a_100862:
    ret
