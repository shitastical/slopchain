/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_103e16, "ax"
    .globl f_sub_103e16
f_sub_103e16:
    .globl a_103e16
a_103e16:
    endbr64
a_103e1a:
    push r13
a_103e1c:
    push rbx
a_103e1d:
    sub rsp, 0x18
a_103e21:
    mov r13, qword ptr [rdi + 0x168]
a_103e28:
    mov qword ptr [rsp + 8], rsi
a_103e2d:
    mov rbx, rdx
a_103e30:
    mov rdi, r13
a_103e33:
    call qword ptr [rip + 0x98aaf]
a_103e39:
    mov rsi, qword ptr [rsp + 8]
a_103e3e:
    lea rdx, [rbx + 0x3fff]
a_103e45:
    mov rbx, rdx
a_103e48:
    and rbx, 0xffffffffffffc000
a_103e4f:
    mov rdi, r13
a_103e52:
    lea rdx, [rbx + rsi]
a_103e56:
    call qword ptr [rip + 0x98aac]
a_103e5c:
    mov rdi, r13
a_103e5f:
    mov dword ptr [rsp + 8], eax
a_103e63:
    call qword ptr [rip + 0x98a77]
a_103e69:
    mov eax, dword ptr [rsp + 8]
a_103e6d:
    add rsp, 0x18
a_103e71:
    pop rbx
a_103e72:
    pop r13
a_103e74:
    ret
