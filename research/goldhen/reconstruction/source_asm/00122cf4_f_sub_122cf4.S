/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_122cf4, "ax"
    .globl f_sub_122cf4
f_sub_122cf4:
a_122cf4:
    endbr64
a_122cf8:
    push rbp
a_122cf9:
    mov rbp, rsp
a_122cfc:
    push r12
a_122cfe:
    push rbx
a_122cff:
    sub rsp, 0x10
a_122d03:
    call qword ptr [rip + d_18a3f8]
a_122d09:
    lea rsi, [rip + d_186748]
a_122d10:
    mov r12, rax
a_122d13:
    mov rdi, rax
a_122d16:
    call qword ptr [rip + d_18a638]
a_122d1c:
    test eax, eax
a_122d1e:
    .byte 0x75
    .byte (a_122d94 - . - 1) & 0xff
a_122d20:
    movsxd r8, dword ptr [rip + d_16a150]
a_122d27:
    mov rcx, rsp
a_122d2a:
    mov rbx, rsp
a_122d2d:
    lea rdx, [r8 + 0xf]
a_122d31:
    mov rax, rdx
a_122d34:
    and rdx, 0xfffffffffffff000
a_122d3b:
    and rax, 0xfffffffffffffff0
a_122d3f:
    sub rcx, rdx
a_122d42:
    cmp rsp, rcx
a_122d45:
    .byte 0x74
    .byte (a_122d59 - . - 1) & 0xff
a_122d47:
    sub rsp, 0x1000
a_122d4e:
    or qword ptr [rsp + 0xff8], 0
a_122d57:
    .byte 0xeb
    .byte (a_122d42 - . - 1) & 0xff
a_122d59:
    and eax, 0xfff
a_122d5e:
    sub rsp, rax
a_122d61:
    test rax, rax
a_122d64:
    .byte 0x74
    .byte (a_122d6c - . - 1) & 0xff
a_122d66:
    or qword ptr [rsp + rax - 8], 0
a_122d6c:
    mov rdi, rsp
a_122d6f:
    mov rdx, r8
a_122d72:
    lea rsi, [rip + d_145ea0]
a_122d79:
    call qword ptr [rip + d_18a658]
a_122d7f:
    mov rdi, qword ptr [rip + d_18a9d0]
a_122d86:
    mov rsi, rsp
a_122d89:
    call qword ptr [rip + d_18a448]
a_122d8f:
    mov rsp, rbx
a_122d92:
    .byte 0xeb
    .byte (a_122da8 - . - 1) & 0xff
a_122d94:
    mov rdi, qword ptr [rip + d_18a9d0]
a_122d9b:
    lea rsi, [rip + d_188e82]
a_122da2:
    call qword ptr [rip + d_18a448]
a_122da8:
    mov qword ptr [rbp - 0x18], rax
a_122dac:
    mov rdi, r12
a_122daf:
    call qword ptr [rip + d_18a3c8]
a_122db5:
    mov rax, qword ptr [rbp - 0x18]
a_122db9:
    lea rsp, [rbp - 0x10]
a_122dbd:
    pop rbx
a_122dbe:
    pop r12
a_122dc0:
    pop rbp
a_122dc1:
    ret
