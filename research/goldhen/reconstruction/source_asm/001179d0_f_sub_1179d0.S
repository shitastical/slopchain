/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1179d0, "ax"
    .globl f_sub_1179d0
f_sub_1179d0:
    .globl a_1179d0
a_1179d0:
    push r12
a_1179d2:
    push rbp
a_1179d3:
    mov rbp, rsi
a_1179d6:
    push rbx
a_1179d7:
    mov esi, dword ptr [rdi + 8]
a_1179da:
    mov ecx, 0xa
a_1179df:
    mov rbx, rdi
a_1179e2:
    mov eax, esi
a_1179e4:
    cdq
a_1179e5:
    idiv ecx
a_1179e7:
    test edx, edx
a_1179e9:
    .byte 0x75
    .byte (a_117a01 - . - 1) & 0xff
a_1179eb:
    add esi, 0xa
a_1179ee:
    mov rdi, qword ptr [rdi]
a_1179f1:
    movsxd rsi, esi
a_1179f4:
    imul rsi, rsi, 0x18
a_1179f8:
    call qword ptr [rip + d_18a680]
a_1179fe:
    mov qword ptr [rbx], rax
a_117a01:
    movsxd r12, dword ptr [rbx + 8]
a_117a05:
    mov rdi, rbp
a_117a08:
    lea eax, [r12 + 1]
a_117a0d:
    imul r12, r12, 0x18
a_117a11:
    mov dword ptr [rbx + 8], eax
a_117a14:
    add r12, qword ptr [rbx]
a_117a17:
    mov rbx, qword ptr [rip + d_18a698]
a_117a1e:
    mov dword ptr [r12 + 0x10], 0
a_117a27:
    call qword ptr [rip + d_18a628]
a_117a2d:
    lea rdi, [rax + 1]
a_117a31:
    call rbx
a_117a33:
    mov rsi, rbp
a_117a36:
    mov qword ptr [r12], rax
a_117a3a:
    mov rdi, rax
a_117a3d:
    call qword ptr [rip + d_18a620]
a_117a43:
    mov edi, 0xa0
a_117a48:
    call qword ptr [rip + d_18a698]
a_117a4e:
    mov qword ptr [r12 + 8], rax
a_117a53:
    mov rax, r12
a_117a56:
    pop rbx
a_117a57:
    pop rbp
a_117a58:
    pop r12
a_117a5a:
    ret
