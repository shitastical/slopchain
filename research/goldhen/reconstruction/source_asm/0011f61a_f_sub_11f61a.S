/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11f61a, "ax"
    .globl f_sub_11f61a
f_sub_11f61a:
    .globl a_11f61a
a_11f61a:
    endbr64
a_11f61e:
    push rbp
a_11f61f:
    push rbx
a_11f620:
    push rdx
a_11f621:
    mov rbp, qword ptr [rip + d_18aa08]
a_11f628:
    test rbp, rbp
a_11f62b:
    .byte 0x74
    .byte (a_11f663 - . - 1) & 0xff
a_11f62d:
    mov rax, qword ptr [rbp + 0x10]
a_11f631:
    mov rbx, qword ptr [rbp]
a_11f635:
    test rax, rax
a_11f638:
    .byte 0x74
    .byte (a_11f656 - . - 1) & 0xff
a_11f63a:
    mov rdi, qword ptr [rax]
a_11f63d:
    test rdi, rdi
a_11f640:
    .byte 0x74
    .byte (a_11f648 - . - 1) & 0xff
a_11f642:
    call qword ptr [rip + d_18a690]
a_11f648:
    mov rdi, qword ptr [rbp + 0x10]
a_11f64c:
    test rdi, rdi
a_11f64f:
    .byte 0x74
    .byte (a_11f656 - . - 1) & 0xff
a_11f651:
    call a_11c095
a_11f656:
    mov rdi, rbp
a_11f659:
    mov rbp, rbx
a_11f65c:
    call a_11c095
a_11f661:
    .byte 0xeb
    .byte (a_11f628 - . - 1) & 0xff
a_11f663:
    mov qword ptr [rip + d_18aa08], 0
a_11f66e:
    mov qword ptr [rip + d_18aa10], 0
a_11f679:
    pop rax
a_11f67a:
    pop rbx
a_11f67b:
    pop rbp
a_11f67c:
    ret
