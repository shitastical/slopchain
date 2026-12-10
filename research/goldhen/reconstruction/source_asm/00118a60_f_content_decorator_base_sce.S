/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_118a60, "ax"
    .globl f_content_decorator_base_sce
f_content_decorator_base_sce:
a_118a60:
    endbr64
a_118a64:
    push rbp
a_118a65:
    mov edi, 0x40
a_118a6a:
    call a_11c085
a_118a6f:
    mov rdi, rax
a_118a72:
    mov rbp, rax
a_118a75:
    call a_118ea8
a_118a7a:
    mov rsi, qword ptr [rip + d_18a9c0]
a_118a81:
    lea rcx, [rip + d_18549e]
a_118a88:
    push rax
a_118a89:
    lea rax, [rip + d_1188ea]
a_118a90:
    lea rdx, [rip + d_1854b3]
a_118a97:
    push rax
a_118a98:
    mov r9d, 1
a_118a9e:
    lea r8, [rip + d_1853f1]
a_118aa5:
    mov rdi, rbp
a_118aa8:
    mov qword ptr [rip + d_18a2b0], rbp
a_118aaf:
    call a_118dec
a_118ab4:
    mov eax, dword ptr [rip + d_18aa4c]
a_118aba:
    pop rdx
a_118abb:
    pop rcx
a_118abc:
    test eax, eax
a_118abe:
    mov dword ptr [rip + d_18a2a8], eax
a_118ac4:
    .byte 0x7e
    .byte (a_118acc - . - 1) & 0xff
a_118ac6:
    pop rbp
a_118ac7:
    jmp a_1189c8
a_118acc:
    pop rbp
a_118acd:
    ret
