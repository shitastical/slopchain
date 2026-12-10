/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_102eee, "ax"
    .globl f_shellui_sce_shell_exe_sprx
f_shellui_sce_shell_exe_sprx:
    .globl a_102eee
a_102eee:
    endbr64
a_102ef2:
    push r14
a_102ef4:
    push r13
a_102ef6:
    push r12
a_102ef8:
    push rbp
a_102ef9:
    push rbx
a_102efa:
    xor eax, eax
a_102efc:
    sub rsp, 0x1e0
a_102f03:
    or r12d, 0xffffffff
a_102f07:
    call a_113620
a_102f0c:
    lea rdi, [rsp + 0x18]
a_102f11:
    movzx esi, ax
a_102f14:
    call a_105ffe
a_102f19:
    lea rdi, [rip + d_19ad94]
a_102f20:
    mov qword ptr [rsp + 8], 0
a_102f29:
    mov qword ptr [rsp + 0x10], 0
a_102f32:
    call a_103965
a_102f37:
    test rax, rax
a_102f3a:
    .byte 0x0f, 0x84
    .long a_103056 - . - 4
a_102f40:
    lea rdx, [rsp + 0x10]
a_102f45:
    lea rsi, [rsp + 8]
a_102f4a:
    mov rdi, rax
a_102f4d:
    mov rbp, rax
a_102f50:
    call a_1039ef
a_102f55:
    xor ebx, ebx
a_102f57:
    lea r13, [rip + d_19ad9f]
a_102f5e:
    test eax, eax
a_102f60:
    mov r12d, eax
a_102f63:
    .byte 0x0f, 0x85
    .long a_103056 - . - 4
a_102f69:
    cmp qword ptr [rsp + 0x10], rbx
a_102f6e:
    mov rdi, qword ptr [rsp + 8]
a_102f73:
    .byte 0x76
    .byte (a_102fa6 - . - 1) & 0xff
a_102f75:
    imul r12, rbx, 0x3a
a_102f79:
    mov edx, 0xa
a_102f7e:
    mov rsi, r13
a_102f81:
    add rdi, r12
a_102f84:
    call qword ptr [rip + 0x999d6]
a_102f8a:
    test eax, eax
a_102f8c:
    .byte 0x75
    .byte (a_102fb1 - . - 1) & 0xff
a_102f8e:
    add r12, qword ptr [rsp + 8]
a_102f93:
    cmp word ptr [r12 + 0x38], 4
a_102f9a:
    .byte 0x76
    .byte (a_102fb1 - . - 1) & 0xff
a_102f9c:
    mov rsi, qword ptr [r12 + 0x20]
a_102fa1:
    test rsi, rsi
a_102fa4:
    .byte 0x75
    .byte (a_102fb6 - . - 1) & 0xff
a_102fa6:
    mov r12d, 1
a_102fac:
    .byte 0xe9
    .long a_103056 - . - 4
a_102fb1:
    inc rbx
a_102fb4:
    .byte 0xeb
    .byte (a_102f69 - . - 1) & 0xff
a_102fb6:
    add rsi, qword ptr [rsp + 0x58]
a_102fbb:
    mov rbx, rsp
a_102fbe:
    mov r8, rbx
a_102fc1:
    lea rcx, [rip + d_19ad64]
a_102fc8:
    mov edx, 4
a_102fcd:
    mov rdi, rbp
a_102fd0:
    xor r13d, r13d
a_102fd3:
    call a_103d36
a_102fd8:
    lea r14, [rip + d_19adaa]
a_102fdf:
    test eax, eax
a_102fe1:
    mov r12d, eax
a_102fe4:
    .byte 0x75
    .byte (a_103056 - . - 1) & 0xff
a_102fe6:
    cmp qword ptr [rsp + 0x10], r13
a_102feb:
    mov rdi, qword ptr [rsp + 8]
a_102ff0:
    .byte 0x76
    .byte (a_102fa6 - . - 1) & 0xff
a_102ff2:
    imul r12, r13, 0x3a
a_102ff6:
    mov edx, 0xc
a_102ffb:
    mov rsi, r14
a_102ffe:
    add rdi, r12
a_103001:
    call qword ptr [rip + 0x99959]
a_103007:
    test eax, eax
a_103009:
    .byte 0x75
    .byte (a_103051 - . - 1) & 0xff
a_10300b:
    add r12, qword ptr [rsp + 8]
a_103010:
    cmp word ptr [r12 + 0x38], 4
a_103017:
    .byte 0x76
    .byte (a_103051 - . - 1) & 0xff
a_103019:
    mov rsi, qword ptr [r12 + 0x20]
a_10301e:
    test rsi, rsi
a_103021:
    .byte 0x74
    .byte (a_102fa6 - . - 1) & 0xff
a_103023:
    movzx edx, byte ptr [rsp + 0x78]
a_103028:
    mov rdi, rbp
a_10302b:
    add rsi, qword ptr [rsp + 0x60]
a_103030:
    lea rcx, [rsp + 0x68]
a_103035:
    mov r8, rbx
a_103038:
    call a_103d36
a_10303d:
    lea rdi, [rip + d_19adb7]
a_103044:
    mov r12d, eax
a_103047:
    xor eax, eax
a_103049:
    call qword ptr [rip + 0x99941]
a_10304f:
    .byte 0xeb
    .byte (a_103056 - . - 1) & 0xff
a_103051:
    inc r13
a_103054:
    .byte 0xeb
    .byte (a_102fe6 - . - 1) & 0xff
a_103056:
    mov rdi, qword ptr [rsp + 8]
a_10305b:
    test rdi, rdi
a_10305e:
    .byte 0x74
    .byte (a_103065 - . - 1) & 0xff
a_103060:
    call a_113eb1
a_103065:
    add rsp, 0x1e0
a_10306c:
    mov eax, r12d
a_10306f:
    pop rbx
a_103070:
    pop rbp
a_103071:
    pop r12
a_103073:
    pop r13
a_103075:
    pop r14
a_103077:
    ret
