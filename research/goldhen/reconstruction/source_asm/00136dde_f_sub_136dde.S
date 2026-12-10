/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_136dde, "ax"
    .globl f_sub_136dde
f_sub_136dde:
a_136dde:
    push r15
a_136de0:
    push r14
a_136de2:
    push r13
a_136de4:
    push r12
a_136de6:
    push rbp
a_136de7:
    push rbx
a_136de8:
    sub rsp, 0x488
a_136def:
    test rsi, rsi
a_136df2:
    sete al
a_136df5:
    test rcx, rcx
a_136df8:
    mov qword ptr [rsp], rdx
a_136dfc:
    sete dl
a_136dff:
    or al, dl
a_136e01:
    mov qword ptr [rsp + 8], r8
a_136e06:
    .byte 0x0f, 0x85
    .long a_136ea9 - . - 4
a_136e0c:
    test rdi, rdi
a_136e0f:
    mov rbp, rdi
a_136e12:
    .byte 0x0f, 0x84
    .long a_136ea9 - . - 4
a_136e18:
    lea rax, [rsp + 0x28]
a_136e1d:
    mov rbx, rsi
a_136e20:
    mov qword ptr [rsp + 0x10], rax
a_136e25:
    mov r14, rcx
a_136e28:
    mov r15, rsi
a_136e2b:
    or r13, 0xffffffffffffffff
a_136e2f:
    xor r12d, r12d
a_136e32:
    cmp r12, qword ptr [rsp]
a_136e36:
    .byte 0x74
    .byte (a_136e7f - . - 1) & 0xff
a_136e38:
    mov rsi, r12
a_136e3b:
    mov rdi, rbp
a_136e3e:
    call a_136940
a_136e43:
    cdqe
a_136e45:
    test rax, rax
a_136e48:
    .byte 0x0f, 0x85
    .long a_136f18 - . - 4
a_136e4e:
    xor edx, edx
a_136e50:
    cmp rdx, qword ptr [rsp + 8]
a_136e55:
    .byte 0x0f, 0x84
    .long a_136f0e - . - 4
a_136e5b:
    mov rsi, qword ptr [r14 + rdx*8]
a_136e5f:
    mov qword ptr [rsp + 0x18], rdx
a_136e64:
    mov rdi, qword ptr [rbp + 0x80]
a_136e6b:
    call qword ptr [rip + d_18a638]
a_136e71:
    test eax, eax
a_136e73:
    .byte 0x74
    .byte (a_136eaf - . - 1) & 0xff
a_136e75:
    mov rdx, qword ptr [rsp + 0x18]
a_136e7a:
    inc rdx
a_136e7d:
    .byte 0xeb
    .byte (a_136e50 - . - 1) & 0xff
a_136e7f:
    add rbx, 8
a_136e83:
    xor eax, eax
a_136e85:
    cmp qword ptr [rsp], rax
a_136e89:
    .byte 0x74
    .byte (a_136ea5 - . - 1) & 0xff
a_136e8b:
    cmp r13, qword ptr [rbx + 8]
a_136e8f:
    .byte 0x73
    .byte (a_136e9c - . - 1) & 0xff
a_136e91:
    cmp dword ptr [rbx], 1
a_136e94:
    .byte 0x74
    .byte (a_136e9c - . - 1) & 0xff
a_136e96:
    mov dword ptr [rbx], 2
a_136e9c:
    inc rax
a_136e9f:
    add rbx, 0x20
a_136ea3:
    .byte 0xeb
    .byte (a_136e85 - . - 1) & 0xff
a_136ea5:
    xor eax, eax
a_136ea7:
    .byte 0xeb
    .byte (a_136f18 - . - 1) & 0xff
a_136ea9:
    or rax, 0xffffffffffffffff
a_136ead:
    .byte 0xeb
    .byte (a_136f18 - . - 1) & 0xff
a_136eaf:
    mov dword ptr [r15 + 8], 1
a_136eb7:
    mov rdx, qword ptr [rsp + 0x10]
a_136ebc:
    mov esi, r12d
a_136ebf:
    mov rdi, rbp
a_136ec2:
    call a_134588
a_136ec7:
    test eax, eax
a_136ec9:
    .byte 0x74
    .byte (a_136f05 - . - 1) & 0xff
a_136ecb:
    mov rdi, rbp
a_136ece:
    call a_136a77
a_136ed3:
    mov rax, qword ptr [rsp + 0x60]
a_136ed8:
    mov qword ptr [r15], 0xffffffffffffffff
a_136edf:
    cmp dword ptr [r15 + 8], 1
a_136ee4:
    mov qword ptr [r15 + 0x18], 0
a_136eec:
    mov qword ptr [r15 + 0x10], rax
a_136ef0:
    .byte 0x75
    .byte (a_136ef9 - . - 1) & 0xff
a_136ef2:
    cmp r13, rax
a_136ef5:
    cmova r13, rax
a_136ef9:
    inc r12
a_136efc:
    add r15, 0x20
a_136f00:
    .byte 0xe9
    .long a_136e32 - . - 4
a_136f05:
    mov rax, 0xfffffffffffffffd
a_136f0c:
    .byte 0xeb
    .byte (a_136f18 - . - 1) & 0xff
a_136f0e:
    mov dword ptr [r15 + 8], 0
a_136f16:
    .byte 0xeb
    .byte (a_136eb7 - . - 1) & 0xff
a_136f18:
    add rsp, 0x488
a_136f1f:
    pop rbx
a_136f20:
    pop rbp
a_136f21:
    pop r12
a_136f23:
    pop r13
a_136f25:
    pop r14
a_136f27:
    pop r15
a_136f29:
    ret
