/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11f562, "ax"
    .globl f_sub_11f562
f_sub_11f562:
    .globl a_11f562
a_11f562:
    endbr64
a_11f566:
    push r13
a_11f568:
    push r12
a_11f56a:
    push rbp
a_11f56b:
    mov rbp, rdi
a_11f56e:
    push rbx
a_11f56f:
    mov rdi, rsi
a_11f572:
    push r10
a_11f574:
    mov rsi, rdx
a_11f577:
    mov rdx, rcx
a_11f57a:
    mov rcx, r8
a_11f57d:
    mov r8d, r9d
a_11f580:
    mov rbx, qword ptr [rsp + 0x30]
a_11f585:
    mov r12, qword ptr [rsp + 0x38]
a_11f58a:
    mov r13, qword ptr [rsp + 0x40]
a_11f58f:
    call a_11e806
a_11f594:
    test rax, rax
a_11f597:
    .byte 0x74
    .byte (a_11f5b3 - . - 1) & 0xff
a_11f599:
    pop r8
a_11f59b:
    lea rsi, [rax + rbx]
a_11f59f:
    mov rcx, r13
a_11f5a2:
    pop rbx
a_11f5a3:
    mov rdx, r12
a_11f5a6:
    mov rdi, rbp
a_11f5a9:
    pop rbp
a_11f5aa:
    pop r12
a_11f5ac:
    pop r13
a_11f5ae:
    jmp a_11f4d8
a_11f5b3:
    pop rax
a_11f5b4:
    pop rbx
a_11f5b5:
    pop rbp
a_11f5b6:
    pop r12
a_11f5b8:
    pop r13
a_11f5ba:
    ret
