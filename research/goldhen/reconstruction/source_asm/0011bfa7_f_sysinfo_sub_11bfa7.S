/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11bfa7, "ax"
    .globl f_sysinfo_sub_11bfa7
f_sysinfo_sub_11bfa7:
    .globl a_11bfa7
a_11bfa7:
    endbr64
a_11bfab:
    push r12
a_11bfad:
    mov edi, 0x10
a_11bfb2:
    call qword ptr [rip + d_18a698]
a_11bfb8:
    test rax, rax
a_11bfbb:
    mov r12, rax
a_11bfbe:
    .byte 0x74
    .byte (a_11bfef - . - 1) & 0xff
a_11bfc0:
    mov esi, 0x18
a_11bfc5:
    mov edi, 0x100
a_11bfca:
    call qword ptr [rip + d_18a688]
a_11bfd0:
    test rax, rax
a_11bfd3:
    mov qword ptr [r12 + 8], rax
a_11bfd8:
    .byte 0x74
    .byte (a_11bfe4 - . - 1) & 0xff
a_11bfda:
    mov qword ptr [r12], 0x100
a_11bfe2:
    .byte 0xeb
    .byte (a_11bfef - . - 1) & 0xff
a_11bfe4:
    mov rdi, r12
a_11bfe7:
    xor r12d, r12d
a_11bfea:
    call a_11bf8b
a_11bfef:
    mov rax, r12
a_11bff2:
    pop r12
a_11bff4:
    ret
