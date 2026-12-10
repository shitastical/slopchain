/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11810b, "ax"
    .globl f_sub_11810b
f_sub_11810b:
    .globl a_11810b
a_11810b:
    endbr64
a_11810f:
    push rbp
a_118110:
    mov rbp, rdx
a_118113:
    call a_117a5b
a_118118:
    test rax, rax
a_11811b:
    .byte 0x75
    .byte (a_118121 - . - 1) & 0xff
a_11811d:
    xor eax, eax
a_11811f:
    .byte 0xeb
    .byte (a_118135 - . - 1) & 0xff
a_118121:
    mov rdi, rax
a_118124:
    mov rsi, rbp
a_118127:
    call a_117aa0
a_11812c:
    test rax, rax
a_11812f:
    .byte 0x74
    .byte (a_11811d - . - 1) & 0xff
a_118131:
    mov rax, qword ptr [rax + 8]
a_118135:
    pop rbp
a_118136:
    ret
