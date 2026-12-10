/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_139098, "ax"
    .globl f_overlay_sub_139098
f_overlay_sub_139098:
    .globl a_139098
a_139098:
    endbr64
a_13909c:
    push rbp
a_13909d:
    mov rbp, rdx
a_1390a0:
    mov rdx, rcx
a_1390a3:
    xor ecx, ecx
a_1390a5:
    call a_11e7be
a_1390aa:
    test rax, rax
a_1390ad:
    .byte 0x74
    .byte (a_1390bd - . - 1) & 0xff
a_1390af:
    test rbp, rbp
a_1390b2:
    .byte 0x74
    .byte (a_1390ba - . - 1) & 0xff
a_1390b4:
    mov rdi, rbp
a_1390b7:
    pop rbp
a_1390b8:
    jmp rax
a_1390ba:
    pop rbp
a_1390bb:
    jmp rax
a_1390bd:
    pop rbp
a_1390be:
    ret
