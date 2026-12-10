/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11f08d, "ax"
    .globl f_gold_hen_update_date
f_gold_hen_update_date:
a_11f08d:
    endbr64
a_11f091:
    cmp byte ptr [rip + d_18a9d8], 0
a_11f098:
    .byte 0x75
    .byte (a_11f0d9 - . - 1) & 0xff
a_11f09a:
    push rbx
a_11f09b:
    mov ebx, edi
a_11f09d:
    sub rsp, 0x10
a_11f0a1:
    mov byte ptr [rip + d_18a9d8], 1
a_11f0a8:
    mov edi, 1
a_11f0ad:
    call qword ptr [rip + d_18a698]
a_11f0b3:
    lea rdi, [rsp + 8]
a_11f0b8:
    lea r8, [rip + d_187392]
a_11f0bf:
    mov byte ptr [rax], bl
a_11f0c1:
    mov rcx, rax
a_11f0c4:
    lea rdx, [rip + d_11ef88]
a_11f0cb:
    xor esi, esi
a_11f0cd:
    call qword ptr [rip + d_18a7b8]
a_11f0d3:
    add rsp, 0x10
a_11f0d7:
    pop rbx
a_11f0d8:
    ret
a_11f0d9:
    ret
