/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1385f1, "ax"
    .globl f_sub_1385f1
f_sub_1385f1:
    .globl a_1385f1
a_1385f1:
    endbr64
a_1385f5:
    test rdi, rdi
a_1385f8:
    .byte 0x74
    .byte (a_138655 - . - 1) & 0xff
a_1385fa:
    push r12
a_1385fc:
    push rbp
a_1385fd:
    mov r12, rsi
a_138600:
    push r8
a_138602:
    mov rsi, rdx
a_138605:
    mov rbp, rcx
a_138608:
    call qword ptr [rip + d_18a4a0]
a_13860e:
    test rax, rax
a_138611:
    mov rdi, rax
a_138614:
    .byte 0x74
    .byte (a_138650 - . - 1) & 0xff
a_138616:
    call qword ptr [rip + d_18a488]
a_13861c:
    test rax, rax
a_13861f:
    mov rsi, rax
a_138622:
    .byte 0x74
    .byte (a_138650 - . - 1) & 0xff
a_138624:
    mov rdi, qword ptr [rip + d_18a9d0]
a_13862b:
    call qword ptr [rip + d_18a4c8]
a_138631:
    test rax, rax
a_138634:
    .byte 0x74
    .byte (a_138650 - . - 1) & 0xff
a_138636:
    test r12, r12
a_138639:
    .byte 0x74
    .byte (a_138647 - . - 1) & 0xff
a_13863b:
    pop rcx
a_13863c:
    mov rsi, rbp
a_13863f:
    mov rdi, r12
a_138642:
    pop rbp
a_138643:
    pop r12
a_138645:
    jmp rax
a_138647:
    pop rdx
a_138648:
    mov rdi, rbp
a_13864b:
    pop rbp
a_13864c:
    pop r12
a_13864e:
    jmp rax
a_138650:
    pop rax
a_138651:
    pop rbp
a_138652:
    pop r12
a_138654:
    ret
a_138655:
    ret
