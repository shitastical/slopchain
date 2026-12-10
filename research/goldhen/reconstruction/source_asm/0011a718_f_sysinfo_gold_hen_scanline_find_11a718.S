/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11a718, "ax"
    .globl f_sysinfo_gold_hen_scanline_find_11a718
f_sysinfo_gold_hen_scanline_find_11a718:
    .globl a_11a718
a_11a718:
    endbr64
a_11a71c:
    cmp byte ptr [rip + d_18a308], 0
a_11a723:
    .byte 0x75
    .byte (a_11a72a - . - 1) & 0xff
a_11a725:
    jmp a_11a3fa
a_11a72a:
    cmp qword ptr [rip + d_18a2f8], 0
a_11a732:
    .byte 0x74
    .byte (a_11a795 - . - 1) & 0xff
a_11a734:
    mov rsi, qword ptr [rip + d_18a958]
a_11a73b:
    push rbp
a_11a73c:
    mov rdi, qword ptr [rip + d_18a9b0]
a_11a743:
    lea rdx, [rip + d_18884a]
a_11a74a:
    call a_11e562
a_11a74f:
    lea rdi, [rip + d_18586b]
a_11a756:
    mov rbp, rax
a_11a759:
    xor eax, eax
a_11a75b:
    call a_11e5a2
a_11a760:
    mov rdx, qword ptr [rip + d_18a2f8]
a_11a767:
    mov rsi, rbp
a_11a76a:
    mov rdi, qword ptr [rip + d_18a9c0]
a_11a771:
    mov r8, rax
a_11a774:
    lea rcx, [rip + d_185371]
a_11a77b:
    call a_138cbb
a_11a780:
    pop rbp
a_11a781:
    mov edx, 1
a_11a786:
    mov rdi, rax
a_11a789:
    lea rsi, [rip + d_187e3f]
a_11a790:
    jmp a_1386e0
a_11a795:
    ret
