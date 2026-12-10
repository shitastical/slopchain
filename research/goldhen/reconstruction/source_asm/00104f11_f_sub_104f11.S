/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_104f11, "ax"
    .globl f_sub_104f11
f_sub_104f11:
    .globl a_104f11
a_104f11:
    endbr64
a_104f15:
    push r14
a_104f17:
    push r13
a_104f19:
    push r12
a_104f1b:
    push rbp
a_104f1c:
    push rbx
a_104f1d:
    mov rbx, rsi
a_104f20:
    sub rsp, 0x20
a_104f24:
    mov r13, rdi
a_104f27:
    lea rsi, [rsp + 0x18]
a_104f2c:
    mov rdi, rbx
a_104f2f:
    mov qword ptr [rsp + 8], r8
a_104f34:
    mov r12, rdx
a_104f37:
    mov qword ptr [rsp + 0x18], 0
a_104f40:
    mov rbp, rcx
a_104f43:
    call a_10021f
a_104f48:
    test eax, eax
a_104f4a:
    .byte 0x75
    .byte (a_104fb6 - . - 1) & 0xff
a_104f4c:
    mov rdx, qword ptr [rsp + 0x18]
a_104f51:
    xor ecx, ecx
a_104f53:
    lea rsi, [rsp + 8]
a_104f58:
    mov rdi, r13
a_104f5b:
    and rdx, 0xffffffffffffc000
a_104f62:
    add rdx, 0x4000
a_104f69:
    mov qword ptr [rsp + 0x18], rdx
a_104f6e:
    call a_103d45
a_104f73:
    test eax, eax
a_104f75:
    .byte 0x75
    .byte (a_104fb6 - . - 1) & 0xff
a_104f77:
    mov r14, qword ptr [rsp + 8]
a_104f7c:
    mov rsi, rbx
a_104f7f:
    mov rdi, r13
a_104f82:
    mov rdx, r14
a_104f85:
    call a_104d4b
a_104f8a:
    test eax, eax
a_104f8c:
    .byte 0x75
    .byte (a_104fb6 - . - 1) & 0xff
a_104f8e:
    mov rdx, r14
a_104f91:
    mov rsi, rbx
a_104f94:
    mov rdi, r13
a_104f97:
    call a_104e46
a_104f9c:
    test eax, eax
a_104f9e:
    .byte 0x75
    .byte (a_104fb6 - . - 1) & 0xff
a_104fa0:
    test r12, r12
a_104fa3:
    .byte 0x74
    .byte (a_104fa9 - . - 1) & 0xff
a_104fa5:
    mov qword ptr [r12], r14
a_104fa9:
    test rbp, rbp
a_104fac:
    .byte 0x74
    .byte (a_104fb6 - . - 1) & 0xff
a_104fae:
    add r14, qword ptr [rbx + 0x18]
a_104fb2:
    mov qword ptr [rbp], r14
a_104fb6:
    add rsp, 0x20
a_104fba:
    pop rbx
a_104fbb:
    pop rbp
a_104fbc:
    pop r12
a_104fbe:
    pop r13
a_104fc0:
    pop r14
a_104fc2:
    ret
