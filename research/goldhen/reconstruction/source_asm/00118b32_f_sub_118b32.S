/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_118b32, "ax"
    .globl f_sub_118b32
f_sub_118b32:
    .globl a_118b32
a_118b32:
    endbr64
a_118b36:
    sub edx, 5
a_118b39:
    push rbp
a_118b3a:
    sub edx, esi
a_118b3c:
    push rbx
a_118b3d:
    mov rbp, rsi
a_118b40:
    mov rbx, rdi
a_118b43:
    push rax
a_118b44:
    mov dword ptr [rdi + 0x37], edx
a_118b47:
    mov esi, 5
a_118b4c:
    mov rdi, rbp
a_118b4f:
    mov edx, 7
a_118b54:
    call qword ptr [rip + d_18a900]
a_118b5a:
    pop rcx
a_118b5b:
    lea rsi, [rbx + 0x36]
a_118b5f:
    mov rdi, rbp
a_118b62:
    pop rbx
a_118b63:
    pop rbp
a_118b64:
    mov edx, 5
a_118b69:
    jmp qword ptr [rip + d_18a658]
