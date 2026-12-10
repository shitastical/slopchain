/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_119832, "ax"
    .globl f_sub_119832
f_sub_119832:
a_119832:
    endbr64
a_119836:
    push rcx
a_119837:
    call a_126794
a_11983c:
    test rax, rax
a_11983f:
    .byte 0x74
    .byte (a_11985c - . - 1) & 0xff
a_119841:
    cmp byte ptr [rip + d_18a2c1], 0
a_119848:
    .byte 0x75
    .byte (a_11985c - . - 1) & 0xff
a_11984a:
    mov rdi, rax
a_11984d:
    call qword ptr [rip + d_18a3f8]
a_119853:
    pop rdx
a_119854:
    mov rdi, rax
a_119857:
    jmp a_119646
a_11985c:
    pop rax
a_11985d:
    ret
