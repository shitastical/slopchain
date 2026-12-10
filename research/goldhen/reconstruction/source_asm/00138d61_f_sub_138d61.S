/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_138d61, "ax"
    .globl f_sub_138d61
f_sub_138d61:
    .globl a_138d61
a_138d61:
    endbr64
a_138d65:
    push rbp
a_138d66:
    mov rbp, rdx
a_138d69:
    mov rdx, rcx
a_138d6c:
    xor ecx, ecx
a_138d6e:
    call a_11e7be
a_138d73:
    test rax, rax
a_138d76:
    .byte 0x74
    .byte (a_138d86 - . - 1) & 0xff
a_138d78:
    test rbp, rbp
a_138d7b:
    .byte 0x74
    .byte (a_138d83 - . - 1) & 0xff
a_138d7d:
    mov rdi, rbp
a_138d80:
    pop rbp
a_138d81:
    jmp rax
a_138d83:
    pop rbp
a_138d84:
    jmp rax
a_138d86:
    vxorps xmm0, xmm0, xmm0
a_138d8a:
    pop rbp
a_138d8b:
    ret
