/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_12b8c7, "ax"
    .globl f_sub_12b8c7
f_sub_12b8c7:
    .globl a_12b8c7
a_12b8c7:
    push rbp
a_12b8c8:
    push rbx
a_12b8c9:
    mov rbp, rsi
a_12b8cc:
    push r8
a_12b8ce:
    mov rsi, qword ptr [rsi + 0x10]
a_12b8d2:
    mov r8d, 1
a_12b8d8:
    cmp rsi, rdx
a_12b8db:
    .byte 0x73
    .byte (a_12b924 - . - 1) & 0xff
a_12b8dd:
    test ecx, ecx
a_12b8df:
    mov rax, rdi
a_12b8e2:
    mov rbx, rdx
a_12b8e5:
    .byte 0x74
    .byte (a_12b8fd - . - 1) & 0xff
a_12b8e7:
    test rsi, rsi
a_12b8ea:
    mov ebx, 1
a_12b8ef:
    cmovne rbx, rsi
a_12b8f3:
    cmp rbx, rdx
a_12b8f6:
    .byte 0x73
    .byte (a_12b8fd - . - 1) & 0xff
a_12b8f8:
    add rbx, rbx
a_12b8fb:
    .byte 0xeb
    .byte (a_12b8f3 - . - 1) & 0xff
a_12b8fd:
    mov edx, dword ptr [rbp + 0x18]
a_12b900:
    mov rcx, rbx
a_12b903:
    mov rdi, qword ptr [rax + 0x40]
a_12b907:
    mov rsi, qword ptr [rbp]
a_12b90b:
    call qword ptr [rax + 0x38]
a_12b90e:
    xor r8d, r8d
a_12b911:
    test rax, rax
a_12b914:
    .byte 0x74
    .byte (a_12b924 - . - 1) & 0xff
a_12b916:
    mov qword ptr [rbp], rax
a_12b91a:
    mov r8d, 1
a_12b920:
    mov qword ptr [rbp + 0x10], rbx
a_12b924:
    pop rdx
a_12b925:
    mov eax, r8d
a_12b928:
    pop rbx
a_12b929:
    pop rbp
a_12b92a:
    ret
