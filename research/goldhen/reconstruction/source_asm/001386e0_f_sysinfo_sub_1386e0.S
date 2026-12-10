/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1386e0, "ax"
    .globl f_sysinfo_sub_1386e0
f_sysinfo_sub_1386e0:
    .globl a_1386e0
a_1386e0:
    endbr64
a_1386e4:
    test rdi, rdi
a_1386e7:
    mov r8, rdi
a_1386ea:
    .byte 0x74
    .byte (a_13870a - . - 1) & 0xff
a_1386ec:
    mov rax, qword ptr [rdi]
a_1386ef:
    test rax, rax
a_1386f2:
    .byte 0x74
    .byte (a_13870a - . - 1) & 0xff
a_1386f4:
    mov rdi, qword ptr [rax]
a_1386f7:
    test rdi, rdi
a_1386fa:
    .byte 0x74
    .byte (a_13870a - . - 1) & 0xff
a_1386fc:
    movzx ecx, dl
a_1386ff:
    mov rdx, rsi
a_138702:
    mov rsi, r8
a_138705:
    jmp a_138681
a_13870a:
    ret
