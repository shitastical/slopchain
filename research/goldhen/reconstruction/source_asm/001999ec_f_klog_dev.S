/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1999ec, "ax"
    .globl f_klog_dev
f_klog_dev:
a_1999ec:
    endbr64
a_1999f0:
    push r13
a_1999f2:
    push r12
a_1999f4:
    push rbp
a_1999f5:
    push rbx
a_1999f6:
    sub rsp, 0x408
a_1999fd:
    xor eax, eax
a_1999ff:
    mov r13, rdi
a_199a02:
    mov ecx, 0x7f
a_199a07:
    lea rdi, [rsp + 8]
a_199a0c:
    mov qword ptr [rsp], 0
a_199a14:
    xor edx, edx
a_199a16:
    xor esi, esi
a_199a18:
    .byte 0xf3, 0x48, 0xab
a_199a1b:
    lea rdi, [rip + d_19a355]
a_199a22:
    call qword ptr [rip + d_19a574]
a_199a28:
    test eax, eax
a_199a2a:
    .byte 0x78
    .byte (a_199a8c - . - 1) & 0xff
a_199a2c:
    mov r12d, eax
a_199a2f:
    mov rbp, rsp
a_199a32:
    .byte 0xeb
    .byte (a_199a4b - . - 1) & 0xff
a_199a34:
    mov edi, dword ptr [r13]
a_199a38:
    xor ecx, ecx
a_199a3a:
    mov rdx, rax
a_199a3d:
    mov rsi, rbp
a_199a40:
    call qword ptr [rip + d_19a56c]
a_199a46:
    cmp rax, rbx
a_199a49:
    .byte 0x75
    .byte (a_199a64 - . - 1) & 0xff
a_199a4b:
    mov edx, 0x400
a_199a50:
    mov rsi, rbp
a_199a53:
    mov edi, r12d
a_199a56:
    call qword ptr [rip + d_19a64c]
a_199a5c:
    test rax, rax
a_199a5f:
    mov rbx, rax
a_199a62:
    .byte 0x79
    .byte (a_199a34 - . - 1) & 0xff
a_199a64:
    mov edi, r12d
a_199a67:
    call qword ptr [rip + d_19a5d4]
a_199a6d:
    mov qword ptr [r13 + 0x14], 1
a_199a75:
    add rsp, 0x408
a_199a7c:
    pop rbx
a_199a7d:
    xor eax, eax
a_199a7f:
    pop rbp
a_199a80:
    pop r12
a_199a82:
    pop r13
a_199a84:
    ret
    .byte 0x0f, 0x1f, 0x80, 0x00, 0x00, 0x00, 0x00
a_199a8c:
    mov edi, dword ptr [r13]
a_199a90:
    call qword ptr [rip + d_19a5d4]
a_199a96:
    add rsp, 0x408
a_199a9d:
    mov eax, 1
a_199aa2:
    pop rbx
a_199aa3:
    pop rbp
a_199aa4:
    pop r12
a_199aa6:
    pop r13
a_199aa8:
    ret
