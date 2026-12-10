/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1147fa, "ax"
    .globl f_eboot_bin
f_eboot_bin:
    .globl a_1147fa
a_1147fa:
    endbr64
a_1147fe:
    push rbp
a_1147ff:
    mov rbp, rdi
a_114802:
    mov rdi, qword ptr [rip + d_189d78]
a_114809:
    lea rsi, [rip + d_184fb3]
a_114810:
    call qword ptr [rip + d_18a638]
a_114816:
    mov r8, qword ptr [rip + d_189d50]
a_11481d:
    test eax, eax
a_11481f:
    mov r10, qword ptr [rip + d_18a668]
a_114826:
    .byte 0x75
    .byte (a_114842 - . - 1) & 0xff
a_114828:
    mov rdi, rbp
a_11482b:
    mov rcx, qword ptr [rip + d_189d48]
a_114832:
    pop rbp
a_114833:
    lea rdx, [rip + d_184fc0]
a_11483a:
    mov esi, 0x100
a_11483f:
    jmp r10
a_114842:
    mov rdi, rbp
a_114845:
    mov r9, qword ptr [rip + d_189d78]
a_11484c:
    mov rcx, qword ptr [rip + d_189d48]
a_114853:
    lea rdx, [rip + d_184fbd]
a_11485a:
    pop rbp
a_11485b:
    mov esi, 0x100
a_114860:
    xor eax, eax
a_114862:
    jmp r10
