/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_138cbb, "ax"
    .globl f_overlay_sub_138cbb
f_overlay_sub_138cbb:
    .globl a_138cbb
a_138cbb:
    endbr64
a_138cbf:
    push r12
a_138cc1:
    push rbp
a_138cc2:
    mov r12, rdx
a_138cc5:
    push r9
a_138cc7:
    mov rdx, rcx
a_138cca:
    mov ecx, 1
a_138ccf:
    mov rbp, r8
a_138cd2:
    call a_11e7be
a_138cd7:
    test rax, rax
a_138cda:
    .byte 0x74
    .byte (a_138cf7 - . - 1) & 0xff
a_138cdc:
    test r12, r12
a_138cdf:
    .byte 0x74
    .byte (a_138cee - . - 1) & 0xff
a_138ce1:
    pop r8
a_138ce3:
    mov rsi, rbp
a_138ce6:
    mov rdi, r12
a_138ce9:
    pop rbp
a_138cea:
    pop r12
a_138cec:
    jmp rax
a_138cee:
    pop rcx
a_138cef:
    mov rdi, rbp
a_138cf2:
    pop rbp
a_138cf3:
    pop r12
a_138cf5:
    jmp rax
a_138cf7:
    pop rdx
a_138cf8:
    xor eax, eax
a_138cfa:
    pop rbp
a_138cfb:
    pop r12
a_138cfd:
    ret
