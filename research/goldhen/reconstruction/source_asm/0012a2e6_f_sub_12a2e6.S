/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_12a2e6, "ax"
    .globl f_sub_12a2e6
f_sub_12a2e6:
    .globl a_12a2e6
a_12a2e6:
    endbr64
a_12a2ea:
    push r12
a_12a2ec:
    push rbx
a_12a2ed:
    push rax
a_12a2ee:
    mov rax, qword ptr [rdi + 8]
a_12a2f2:
    mov rbx, rdi
a_12a2f5:
    lea rdi, [rax + 1]
a_12a2f9:
    call qword ptr [rip + d_18a698]
a_12a2ff:
    mov rdx, qword ptr [rbx + 8]
a_12a303:
    mov rsi, qword ptr [rbx]
a_12a306:
    mov r12, rax
a_12a309:
    mov rdi, rax
a_12a30c:
    call qword ptr [rip + d_18a658]
a_12a312:
    mov rax, qword ptr [rbx + 8]
a_12a316:
    mov byte ptr [r12 + rax], 0
a_12a31b:
    mov rax, r12
a_12a31e:
    pop rdx
a_12a31f:
    pop rbx
a_12a320:
    pop r12
a_12a322:
    ret
