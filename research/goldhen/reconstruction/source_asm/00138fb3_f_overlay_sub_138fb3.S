/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_138fb3, "ax"
    .globl f_overlay_sub_138fb3
f_overlay_sub_138fb3:
    .globl a_138fb3
a_138fb3:
    endbr64
a_138fb7:
    push r13
a_138fb9:
    mov r13, rdx
a_138fbc:
    push r12
a_138fbe:
    mov rdx, rcx
a_138fc1:
    push rbp
a_138fc2:
    mov ecx, 2
a_138fc7:
    mov rbp, r8
a_138fca:
    mov r12, r9
a_138fcd:
    call a_11e7be
a_138fd2:
    test rax, rax
a_138fd5:
    .byte 0x74
    .byte (a_138ff9 - . - 1) & 0xff
a_138fd7:
    test r13, r13
a_138fda:
    .byte 0x74
    .byte (a_138fec - . - 1) & 0xff
a_138fdc:
    mov rdx, r12
a_138fdf:
    mov rsi, rbp
a_138fe2:
    mov rdi, r13
a_138fe5:
    pop rbp
a_138fe6:
    pop r12
a_138fe8:
    pop r13
a_138fea:
    jmp rax
a_138fec:
    mov rsi, r12
a_138fef:
    mov rdi, rbp
a_138ff2:
    pop rbp
a_138ff3:
    pop r12
a_138ff5:
    pop r13
a_138ff7:
    jmp rax
a_138ff9:
    pop rbp
a_138ffa:
    pop r12
a_138ffc:
    pop r13
a_138ffe:
    ret
