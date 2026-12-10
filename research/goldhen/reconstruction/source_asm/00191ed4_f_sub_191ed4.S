/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_191ed4, "ax"
    .globl f_sub_191ed4
f_sub_191ed4:
    .globl a_191ed4
a_191ed4:
    push r14
a_191ed6:
    push r13
a_191ed8:
    push r12
a_191eda:
    push rbp
a_191edb:
    lea rbp, [rip + 0x21aa]
a_191ee2:
    push rbx
a_191ee3:
    xor esi, esi
a_191ee5:
    lea r12, [rip + d_193e4c]
a_191eec:
    mov rax, qword ptr [rbp]
a_191ef0:
    mov edi, dword ptr [rip + 0x1f66]
a_191ef6:
    call rax
a_191ef8:
    lea rax, [rip + 0x212d]
a_191eff:
    xor esi, esi
a_191f01:
    mov rdi, qword ptr [rip + 0x1f5c]
a_191f08:
    call qword ptr [rax]
a_191f0a:
    lea r14, [rip + 0x2143]
a_191f11:
    lea r13, [rip + 0x20bc]
a_191f18:
    .byte 0x0f, 0x1f, 0x40, 0x00
a_191f1c:
    mov rdi, r12
a_191f1f:
    call qword ptr [r14]
a_191f22:
    mov rbx, qword ptr [rip + 0x1f2b]
a_191f29:
    test rbx, rbx
a_191f2c:
    .byte 0x74
    .byte (a_191f94 - . - 1) & 0xff
a_191f2e:
    .byte 0x66, 0x0f, 0x1f, 0x44, 0x00, 0x00
a_191f34:
    mov edx, dword ptr [rbx + 0x34]
a_191f37:
    mov rax, qword ptr [rbp]
a_191f3b:
    test edx, edx
a_191f3d:
    .byte 0x74
    .byte (a_191f64 - . - 1) & 0xff
a_191f3f:
    mov edi, dword ptr [rbx + 0xc]
a_191f42:
    mov esi, 3
a_191f47:
    call rax
a_191f49:
    cmp dword ptr [rbx + 0x34], 2
a_191f4d:
    .byte 0x75
    .byte (a_191f64 - . - 1) & 0xff
a_191f4f:
    mov edi, dword ptr [rbx + 0x10]
a_191f52:
    mov esi, 3
a_191f57:
    call qword ptr [rbp]
a_191f5a:
    .byte 0x66, 0x2e, 0x0f, 0x1f, 0x84, 0x00, 0x00, 0x00, 0x00, 0x00
a_191f64:
    mov edi, dword ptr [rbx + 8]
a_191f67:
    mov esi, 1
a_191f6c:
    call qword ptr [rbp]
a_191f6f:
    mov rbx, qword ptr [rbx + 0xd70]
a_191f76:
    test rbx, rbx
a_191f79:
    .byte 0x75
    .byte (a_191f34 - . - 1) & 0xff
a_191f7b:
    mov rdi, r12
a_191f7e:
    call qword ptr [r13]
a_191f82:
    lea rax, [rip + 0x2093]
a_191f89:
    mov edi, 0x3e8
a_191f8e:
    call qword ptr [rax]
a_191f90:
    .byte 0xeb
    .byte (a_191f1c - . - 1) & 0xff
    .byte 0x66, 0x90
a_191f94:
    mov rdi, r12
a_191f97:
    call qword ptr [r13]
a_191f9b:
    lea rax, [rip + 0x1ee2]
a_191fa2:
    mov rdi, r12
a_191fa5:
    call qword ptr [rax]
a_191fa7:
    lea rax, [rip + 0x20ee]
a_191fae:
    mov rdi, qword ptr [rip + d_193e44]
a_191fb5:
    call qword ptr [rax]
a_191fb7:
    pop rbx
a_191fb8:
    mov dword ptr [rip + 0x1eb2], 0
a_191fc2:
    pop rbp
a_191fc3:
    pop r12
a_191fc5:
    pop r13
a_191fc7:
    pop r14
a_191fc9:
    ret
