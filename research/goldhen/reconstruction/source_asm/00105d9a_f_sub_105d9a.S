/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_105d9a, "ax"
    .globl f_sub_105d9a
f_sub_105d9a:
    .globl a_105d9a
a_105d9a:
    endbr64
a_105d9e:
    push r15
a_105da0:
    push r14
a_105da2:
    push r13
a_105da4:
    push r12
a_105da6:
    push rbp
a_105da7:
    push rbx
a_105da8:
    sub rsp, 0x58
a_105dac:
    test rsi, rsi
a_105daf:
    mov r14, rdi
a_105db2:
    .byte 0x0f, 0x84
    .long a_105e5d - . - 4
a_105db8:
    test rdx, rdx
a_105dbb:
    mov r12, rdx
a_105dbe:
    .byte 0x0f, 0x84
    .long a_105e5d - . - 4
a_105dc4:
    mov rbp, rsi
a_105dc7:
    xor ebx, ebx
a_105dc9:
    lea rdx, [rsp + 0x2b]
a_105dce:
    mov edi, ebx
a_105dd0:
    mov rsi, rdx
a_105dd3:
    add rdi, rbp
a_105dd6:
    mov qword ptr [rsp + 0x18], rcx
a_105ddb:
    mov qword ptr [rsp + 0x10], r8
a_105de0:
    mov qword ptr [rsp + 8], rdx
a_105de5:
    call a_10114b
a_105dea:
    test byte ptr [rsp + 0x4d], 0x10
a_105def:
    mov r8, qword ptr [rsp + 0x10]
a_105df4:
    mov rcx, qword ptr [rsp + 0x18]
a_105df9:
    .byte 0x75
    .byte (a_105e68 - . - 1) & 0xff
a_105dfb:
    add ebx, eax
a_105dfd:
    mov rdx, qword ptr [rsp + 8]
a_105e02:
    cmp ebx, 0xd
a_105e05:
    .byte 0x76
    .byte (a_105dce - . - 1) & 0xff
a_105e07:
    lea r13d, [rbx + 0xe]
a_105e0b:
    mov rdi, r13
a_105e0e:
    call a_113e77
a_105e13:
    test rax, rax
a_105e16:
    mov r15, rax
a_105e19:
    .byte 0x74
    .byte (a_105e62 - . - 1) & 0xff
a_105e1b:
    mov rax, cr0
a_105e1e:
    and rax, 0xfffffffffffeffff
a_105e24:
    mov cr0, rax
a_105e27:
    mov rsi, rbp
a_105e2a:
    mov rdi, r15
a_105e2d:
    mov rdx, rbx
a_105e30:
    call qword ptr [rip + 0x96b3a]
a_105e36:
    lea rsi, [rbp + rbx]
a_105e3b:
    lea rdi, [r15 + rbx]
a_105e3f:
    call a_105d7a
a_105e44:
    mov rsi, r12
a_105e47:
    mov rdi, rbp
a_105e4a:
    call a_105d7a
a_105e4f:
    mov rax, cr0
a_105e52:
    or rax, 0x10000
a_105e58:
    mov cr0, rax
a_105e5b:
    .byte 0xeb
    .byte (a_105e62 - . - 1) & 0xff
a_105e5d:
    xor r15d, r15d
a_105e60:
    .byte 0xeb
    .byte (a_105e68 - . - 1) & 0xff
a_105e62:
    mov rcx, r12
a_105e65:
    mov r8, rbp
a_105e68:
    mov qword ptr [r14 + 0x10], r15
a_105e6c:
    mov rax, r14
a_105e6f:
    mov qword ptr [r14 + 0x18], r13
a_105e73:
    mov qword ptr [r14], r8
a_105e76:
    mov qword ptr [r14 + 8], rcx
a_105e7a:
    add rsp, 0x58
a_105e7e:
    pop rbx
a_105e7f:
    pop rbp
a_105e80:
    pop r12
a_105e82:
    pop r13
a_105e84:
    pop r14
a_105e86:
    pop r15
a_105e88:
    ret
