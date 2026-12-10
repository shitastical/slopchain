/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_12d740, "ax"
    .globl f_sub_12d740
f_sub_12d740:
    .globl a_12d740
a_12d740:
    endbr64
a_12d744:
    test rdi, rdi
a_12d747:
    mov eax, 0xfffffffe
a_12d74c:
    .byte 0x74
    .byte (a_12d770 - . - 1) & 0xff
a_12d74e:
    push rbx
a_12d74f:
    mov rsi, qword ptr [rdi + 0x38]
a_12d753:
    xor eax, eax
a_12d755:
    mov rbx, rdi
a_12d758:
    test rsi, rsi
a_12d75b:
    .byte 0x74
    .byte (a_12d76e - . - 1) & 0xff
a_12d75d:
    mov rdi, qword ptr [rdi + 0x50]
a_12d761:
    call qword ptr [rbx + 0x48]
a_12d764:
    mov qword ptr [rbx + 0x38], 0
a_12d76c:
    xor eax, eax
a_12d76e:
    pop rbx
a_12d76f:
    ret
a_12d770:
    ret
