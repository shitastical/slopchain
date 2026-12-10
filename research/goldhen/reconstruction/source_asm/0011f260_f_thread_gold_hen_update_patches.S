/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11f260, "ax"
    .globl f_thread_gold_hen_update_patches
f_thread_gold_hen_update_patches:
a_11f260:
    endbr64
a_11f264:
    cmp byte ptr [rip + d_18a9e8], 0
a_11f26b:
    .byte 0x75
    .byte (a_11f2ad - . - 1) & 0xff
a_11f26d:
    sub rsp, 0x18
a_11f271:
    mov rax, qword ptr [rip + d_18aa84]
a_11f278:
    mov byte ptr [rip + d_18a9e8], 1
a_11f27f:
    lea rdi, [rsp + 8]
a_11f284:
    lea r8, [rip + d_18743f]
a_11f28b:
    lea rcx, [rip + d_18a9e0]
a_11f292:
    lea rdx, [rip + 0x47]
a_11f299:
    mov qword ptr [rip + d_18a9e0], rax
a_11f2a0:
    xor esi, esi
a_11f2a2:
    call qword ptr [rip + d_18a7b8]
a_11f2a8:
    add rsp, 0x18
a_11f2ac:
    ret
a_11f2ad:
    ret
