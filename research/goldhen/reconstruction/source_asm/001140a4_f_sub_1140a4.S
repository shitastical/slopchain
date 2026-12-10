/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1140a4, "ax"
    .globl f_sub_1140a4
f_sub_1140a4:
a_1140a4:
    endbr64
a_1140a8:
    cmp byte ptr [rip + d_189d10], 0
a_1140af:
    .byte 0x75
    .byte (a_1140f1 - . - 1) & 0xff
a_1140b1:
    sub rsp, 0x18
a_1140b5:
    mov rax, qword ptr [rip + d_18aa5c]
a_1140bc:
    mov byte ptr [rip + d_189d10], 1
a_1140c3:
    lea rdi, [rsp + 8]
a_1140c8:
    lea r8, [rip + d_184cc8]
a_1140cf:
    lea rcx, [rip + d_189d08]
a_1140d6:
    lea rdx, [rip + 0x47]
a_1140dd:
    mov qword ptr [rip + d_189d08], rax
a_1140e4:
    xor esi, esi
a_1140e6:
    call qword ptr [rip + d_18a7b8]
a_1140ec:
    add rsp, 0x18
a_1140f0:
    ret
a_1140f1:
    ret
