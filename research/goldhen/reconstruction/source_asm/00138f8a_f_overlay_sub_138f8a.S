/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_138f8a, "ax"
    .globl f_overlay_sub_138f8a
f_overlay_sub_138f8a:
    .globl a_138f8a
a_138f8a:
    endbr64
a_138f8e:
    push rbp
a_138f8f:
    mov rbp, rdx
a_138f92:
    mov rdx, rcx
a_138f95:
    xor ecx, ecx
a_138f97:
    call a_11e7be
a_138f9c:
    test rax, rax
a_138f9f:
    .byte 0x74
    .byte (a_138faf - . - 1) & 0xff
a_138fa1:
    test rbp, rbp
a_138fa4:
    .byte 0x74
    .byte (a_138fac - . - 1) & 0xff
a_138fa6:
    mov rdi, rbp
a_138fa9:
    pop rbp
a_138faa:
    jmp rax
a_138fac:
    pop rbp
a_138fad:
    jmp rax
a_138faf:
    xor eax, eax
a_138fb1:
    pop rbp
a_138fb2:
    ret
