/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_137eda, "ax"
    .globl f_cheat_sub_137eda
f_cheat_sub_137eda:
    .globl a_137eda
a_137eda:
    endbr64
a_137ede:
    push rbp
a_137edf:
    push rbx
a_137ee0:
    push rdx
a_137ee1:
    mov rax, qword ptr [rdi]
a_137ee4:
    mov rbx, rdi
a_137ee7:
    mov rbp, rsi
a_137eea:
    mov edi, 0x18
a_137eef:
    test rax, rax
a_137ef2:
    .byte 0x75
    .byte (a_137f11 - . - 1) & 0xff
a_137ef4:
    call a_11c085
a_137ef9:
    mov qword ptr [rbx], rax
a_137efc:
    mov qword ptr [rax + 0x10], rbp
a_137f00:
    mov qword ptr [rax], 0
a_137f07:
    mov qword ptr [rax + 8], 0
a_137f0f:
    .byte 0xeb
    .byte (a_137f52 - . - 1) & 0xff
a_137f11:
    cmp rax, qword ptr [rbx + 8]
a_137f15:
    .byte 0x75
    .byte (a_137f37 - . - 1) & 0xff
a_137f17:
    call a_11c085
a_137f1c:
    mov rdx, qword ptr [rbx]
a_137f1f:
    mov qword ptr [rbx + 8], rax
a_137f23:
    mov qword ptr [rax + 0x10], rbp
a_137f27:
    mov qword ptr [rax], 0
a_137f2e:
    mov qword ptr [rax + 8], rdx
a_137f32:
    mov qword ptr [rdx], rax
a_137f35:
    .byte 0xeb
    .byte (a_137f56 - . - 1) & 0xff
a_137f37:
    call a_11c085
a_137f3c:
    mov rdx, qword ptr [rbx + 8]
a_137f40:
    mov qword ptr [rax + 0x10], rbp
a_137f44:
    mov qword ptr [rax], 0
a_137f4b:
    mov qword ptr [rax + 8], rdx
a_137f4f:
    mov qword ptr [rdx], rax
a_137f52:
    mov qword ptr [rbx + 8], rax
a_137f56:
    pop rax
a_137f57:
    pop rbx
a_137f58:
    pop rbp
a_137f59:
    ret
