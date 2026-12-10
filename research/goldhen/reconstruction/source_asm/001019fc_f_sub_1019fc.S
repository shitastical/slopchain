/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1019fc, "ax"
    .globl f_sub_1019fc
f_sub_1019fc:
a_1019fc:
    endbr64
a_101a00:
    push r12
a_101a02:
    push rbp
a_101a03:
    push rbx
a_101a04:
    mov rbx, rsi
a_101a07:
    sub rsp, 0x20
a_101a0b:
    mov rcx, qword ptr [rsi + 0x10]
a_101a0f:
    mov rdx, qword ptr [rsi + 8]
a_101a13:
    lea rsi, [rsp + 0x18]
a_101a18:
    mov qword ptr [rsp + 0x18], 0
a_101a21:
    mov rbp, rdi
a_101a24:
    mov r12d, 1
a_101a2a:
    call a_103d45
a_101a2f:
    test eax, eax
a_101a31:
    .byte 0x75
    .byte (a_101a6e - . - 1) & 0xff
a_101a33:
    mov r12d, eax
a_101a36:
    mov rax, qword ptr [rsp + 0x18]
a_101a3b:
    lea r8, [rbx + 0x18]
a_101a3f:
    mov qword ptr [rsp + 8], r8
a_101a44:
    mov rdi, r8
a_101a47:
    mov qword ptr [rbx], rax
a_101a4a:
    call qword ptr [rip + 0x9af00]
a_101a50:
    mov r8, qword ptr [rsp + 8]
a_101a55:
    test rax, rax
a_101a58:
    .byte 0x74
    .byte (a_101a6e - . - 1) & 0xff
a_101a5a:
    mov rdx, qword ptr [rbx + 8]
a_101a5e:
    mov ecx, 7
a_101a63:
    mov rsi, qword ptr [rbx]
a_101a66:
    mov rdi, rbp
a_101a69:
    call a_103b13
a_101a6e:
    add rsp, 0x20
a_101a72:
    mov eax, r12d
a_101a75:
    pop rbx
a_101a76:
    pop rbp
a_101a77:
    pop r12
a_101a79:
    ret
