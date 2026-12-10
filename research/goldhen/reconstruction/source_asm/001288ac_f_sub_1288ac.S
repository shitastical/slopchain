/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1288ac, "ax"
    .globl f_sub_1288ac
f_sub_1288ac:
    .globl a_1288ac
a_1288ac:
    endbr64
a_1288b0:
    push rbx
a_1288b1:
    mov rsi, qword ptr [rip + d_18a958]
a_1288b8:
    mov rbx, rdi
a_1288bb:
    mov rdi, qword ptr [rip + d_18a9b0]
a_1288c2:
    lea rdx, [rip + d_18884a]
a_1288c9:
    call a_11e562
a_1288ce:
    mov qword ptr [rbx + 0x10], rax
a_1288d2:
    call a_11bfa7
a_1288d7:
    mov qword ptr [rbx + 8], rax
a_1288db:
    pop rbx
a_1288dc:
    ret
