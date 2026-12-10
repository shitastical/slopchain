/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1022b5, "ax"
    .globl f_sub_1022b5
f_sub_1022b5:
a_1022b5:
    endbr64
a_1022b9:
    test rdi, rdi
a_1022bc:
    .byte 0x74
    .byte (a_1022d5 - . - 1) & 0xff
a_1022be:
    mov rcx, qword ptr [rsi + 8]
a_1022c2:
    xor r8d, r8d
a_1022c5:
    mov rdx, qword ptr [rsi + 0x10]
a_1022c9:
    mov r9d, dword ptr [rsi + 0x18]
a_1022cd:
    mov rsi, qword ptr [rsi]
a_1022d0:
    jmp a_103c33
a_1022d5:
    xor eax, eax
a_1022d7:
    ret
