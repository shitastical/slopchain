/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_138f0a, "ax"
    .globl f_config_sub_138f0a
f_config_sub_138f0a:
    .globl a_138f0a
a_138f0a:
    endbr64
a_138f0e:
    push rbp
a_138f0f:
    push rbx
a_138f10:
    push rdx
a_138f11:
    mov rax, qword ptr [rdi]
a_138f14:
    mov rbx, rdi
a_138f17:
    mov rbp, rsi
a_138f1a:
    mov edi, 0x18
a_138f1f:
    test rax, rax
a_138f22:
    .byte 0x75
    .byte (a_138f41 - . - 1) & 0xff
a_138f24:
    call a_11c085
a_138f29:
    mov qword ptr [rbx], rax
a_138f2c:
    mov qword ptr [rax + 0x10], rbp
a_138f30:
    mov qword ptr [rax], 0
a_138f37:
    mov qword ptr [rax + 8], 0
a_138f3f:
    .byte 0xeb
    .byte (a_138f82 - . - 1) & 0xff
a_138f41:
    cmp rax, qword ptr [rbx + 8]
a_138f45:
    .byte 0x75
    .byte (a_138f67 - . - 1) & 0xff
a_138f47:
    call a_11c085
a_138f4c:
    mov rdx, qword ptr [rbx]
a_138f4f:
    mov qword ptr [rbx + 8], rax
a_138f53:
    mov qword ptr [rax + 0x10], rbp
a_138f57:
    mov qword ptr [rax], 0
a_138f5e:
    mov qword ptr [rax + 8], rdx
a_138f62:
    mov qword ptr [rdx], rax
a_138f65:
    .byte 0xeb
    .byte (a_138f86 - . - 1) & 0xff
a_138f67:
    call a_11c085
a_138f6c:
    mov rdx, qword ptr [rbx + 8]
a_138f70:
    mov qword ptr [rax + 0x10], rbp
a_138f74:
    mov qword ptr [rax], 0
a_138f7b:
    mov qword ptr [rax + 8], rdx
a_138f7f:
    mov qword ptr [rdx], rax
a_138f82:
    mov qword ptr [rbx + 8], rax
a_138f86:
    pop rax
a_138f87:
    pop rbx
a_138f88:
    pop rbp
a_138f89:
    ret
