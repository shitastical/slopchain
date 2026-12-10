/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11a958, "ax"
    .globl f_sub_11a958
f_sub_11a958:
    .globl a_11a958
a_11a958:
    endbr64
a_11a95c:
    push rbp
a_11a95d:
    mov rbp, rdi
a_11a960:
    call a_11a93a
a_11a965:
    test al, al
a_11a967:
    .byte 0x74
    .byte (a_11a9d1 - . - 1) & 0xff
a_11a969:
    cmp dword ptr [rip + d_18a338], 0
a_11a970:
    .byte 0x74
    .byte (a_11a9d1 - . - 1) & 0xff
a_11a972:
    mov rdi, qword ptr [rip + d_18a340]
a_11a979:
    mov rsi, rbp
a_11a97c:
    call qword ptr [rip + d_18a638]
a_11a982:
    test eax, eax
a_11a984:
    .byte 0x75
    .byte (a_11a9d1 - . - 1) & 0xff
a_11a986:
    call qword ptr [rip + d_18a7d0]
a_11a98c:
    sub rax, qword ptr [rip + d_18a330]
a_11a993:
    mov ecx, 0xf4240
a_11a998:
    xor edx, edx
a_11a99a:
    lea rdi, [rip + d_18a328]
a_11a9a1:
    mov dword ptr [rip + d_18a338], 0
a_11a9ab:
    div rcx
a_11a9ae:
    add dword ptr [rip + d_18a328], eax
a_11a9b4:
    call a_11a870
a_11a9b9:
    mov rdi, qword ptr [rip + d_18a340]
a_11a9c0:
    call qword ptr [rip + d_18a690]
a_11a9c6:
    mov qword ptr [rip + d_18a340], 0
a_11a9d1:
    pop rbp
a_11a9d2:
    ret
