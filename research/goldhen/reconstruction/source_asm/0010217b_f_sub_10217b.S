/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_10217b, "ax"
    .globl f_sub_10217b
f_sub_10217b:
a_10217b:
    endbr64
a_10217f:
    test rdi, rdi
a_102182:
    push r12
a_102184:
    push rbp
a_102185:
    push rbx
a_102186:
    .byte 0x75
    .byte (a_102190 - . - 1) & 0xff
a_102188:
    mov r12d, 1
a_10218e:
    .byte 0xeb
    .byte (a_1021ef - . - 1) & 0xff
a_102190:
    cmp qword ptr [rdi + 0x440], 0
a_102198:
    mov rbx, rdi
a_10219b:
    .byte 0x74
    .byte (a_102188 - . - 1) & 0xff
a_10219d:
    mov edi, 0x114
a_1021a2:
    call a_113e99
a_1021a7:
    test rax, rax
a_1021aa:
    mov rbp, rax
a_1021ad:
    .byte 0x74
    .byte (a_102188 - . - 1) & 0xff
a_1021af:
    xor ecx, ecx
a_1021b1:
    lea rsi, [rbx + 0x400]
a_1021b8:
    mov rdx, rax
a_1021bb:
    mov rdi, rbx
a_1021be:
    call a_103604
a_1021c3:
    test eax, eax
a_1021c5:
    mov r12d, eax
a_1021c8:
    .byte 0x75
    .byte (a_1021e1 - . - 1) & 0xff
a_1021ca:
    mov rdi, qword ptr [rbx + 0x440]
a_1021d1:
    mov edx, 0x114
a_1021d6:
    mov rsi, rbp
a_1021d9:
    call qword ptr [rip + 0x9a791]
a_1021df:
    .byte 0xeb
    .byte (a_1021e7 - . - 1) & 0xff
a_1021e1:
    mov r12d, 1
a_1021e7:
    mov rdi, rbp
a_1021ea:
    call a_113eb1
a_1021ef:
    pop rbx
a_1021f0:
    mov eax, r12d
a_1021f3:
    pop rbp
a_1021f4:
    pop r12
a_1021f6:
    ret
