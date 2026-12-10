/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_117b89, "ax"
    .globl f_sub_117b89
f_sub_117b89:
    .globl a_117b89
a_117b89:
    endbr64
a_117b8d:
    push r12
a_117b8f:
    mov edi, 0x10
a_117b94:
    call qword ptr [rip + d_18a698]
a_117b9a:
    mov edi, 0xf0
a_117b9f:
    mov dword ptr [rax + 8], 0
a_117ba6:
    mov r12, rax
a_117ba9:
    call qword ptr [rip + d_18a698]
a_117baf:
    mov qword ptr [r12], rax
a_117bb3:
    mov rax, r12
a_117bb6:
    pop r12
a_117bb8:
    ret
