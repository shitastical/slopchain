/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11af54, "ax"
    .globl f_sub_11af54
f_sub_11af54:
    .globl a_11af54
a_11af54:
    endbr64
a_11af58:
    push rbp
a_11af59:
    mov rbp, rdi
a_11af5c:
    sub rsp, 0x10
a_11af60:
    test sil, sil
a_11af63:
    mov qword ptr [rsp + 8], 0
a_11af6c:
    .byte 0x75
    .byte (a_11afb1 - . - 1) & 0xff
a_11af6e:
    mov edi, 6
a_11af73:
    call qword ptr [rip + d_18a698]
a_11af79:
    xor esi, esi
a_11af7b:
    mov edx, 6
a_11af80:
    mov qword ptr [rsp + 8], rax
a_11af85:
    mov rdi, rax
a_11af88:
    call qword ptr [rip + d_18a650]
a_11af8e:
    mov rdi, qword ptr [rip + d_18a370]
a_11af95:
    lea rdx, [rsp + 8]
a_11af9a:
    mov rsi, rbp
a_11af9d:
    call a_11be38
a_11afa2:
    test eax, eax
a_11afa4:
    .byte 0x74
    .byte (a_11afd0 - . - 1) & 0xff
a_11afa6:
    mov rdi, qword ptr [rsp + 8]
a_11afab:
    call qword ptr [rip + d_18a690]
a_11afb1:
    mov rdi, rbp
a_11afb4:
    call a_11aed8
a_11afb9:
    mov rdi, qword ptr [rip + d_18a370]
a_11afc0:
    mov rsi, rbp
a_11afc3:
    mov rdx, rax
a_11afc6:
    mov qword ptr [rsp + 8], rax
a_11afcb:
    call a_11bd1f
a_11afd0:
    mov rax, qword ptr [rsp + 8]
a_11afd5:
    add rsp, 0x10
a_11afd9:
    pop rbp
a_11afda:
    ret
