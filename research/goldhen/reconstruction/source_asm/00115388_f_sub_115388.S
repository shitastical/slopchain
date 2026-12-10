/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_115388, "ax"
    .globl f_sub_115388
f_sub_115388:
    .globl a_115388
a_115388:
    endbr64
a_11538c:
    test rdi, rdi
a_11538f:
    .byte 0x74
    .byte (a_1153bd - . - 1) & 0xff
a_115391:
    push rbx
a_115392:
    mov rbx, rdi
a_115395:
    mov edx, 0x100
a_11539a:
    xor esi, esi
a_11539c:
    call qword ptr [rip + d_18a650]
a_1153a2:
    mov byte ptr [rbx + 0x110], 0
a_1153a9:
    mov qword ptr [rbx + 0x108], 0
a_1153b4:
    mov byte ptr [rbx + 0x100], 0xff
a_1153bb:
    pop rbx
a_1153bc:
    ret
a_1153bd:
    ret
