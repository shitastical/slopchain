/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_131a4a, "ax"
    .globl f_sub_131a4a
f_sub_131a4a:
    .globl a_131a4a
a_131a4a:
    endbr64
a_131a4e:
    lea rax, [rip + d_12baf6]
a_131a55:
    bt ecx, 0xf
a_131a59:
    push r13
a_131a5b:
    push r12
a_131a5d:
    mov r13, rdx
a_131a60:
    push rbp
a_131a61:
    mov edx, ecx
a_131a63:
    push rbx
a_131a64:
    mov rbp, rsi
a_131a67:
    push r8
a_131a69:
    mov rbx, rdi
a_131a6c:
    mov qword ptr [rdi + 0x50], rax
a_131a70:
    mov qword ptr [rdi + 0x58], 0
a_131a78:
    .byte 0x73
    .byte (a_131a85 - . - 1) & 0xff
a_131a7a:
    lea rax, [rip + d_12ba2a]
a_131a81:
    mov qword ptr [rdi + 0x48], rax
a_131a85:
    mov qword ptr [rbx + 0x60], rbx
a_131a89:
    mov rsi, rbp
a_131a8c:
    mov rdi, rbx
a_131a8f:
    call a_131933
a_131a94:
    test eax, eax
a_131a96:
    mov r12d, eax
a_131a99:
    .byte 0x74
    .byte (a_131af4 - . - 1) & 0xff
a_131a9b:
    cmp rbp, r13
a_131a9e:
    mov dword ptr [rbx + 0x18], 3
a_131aa5:
    cmovb rbp, r13
a_131aa9:
    mov r12d, 1
a_131aaf:
    test rbp, rbp
a_131ab2:
    .byte 0x74
    .byte (a_131af4 - . - 1) & 0xff
a_131ab4:
    mov r13, qword ptr [rbx + 0x68]
a_131ab8:
    mov rdx, rbp
a_131abb:
    mov rdi, qword ptr [rbx + 0x40]
a_131abf:
    mov esi, 1
a_131ac4:
    call qword ptr [rbx + 0x28]
a_131ac7:
    test rax, rax
a_131aca:
    mov qword ptr [r13 + 0x80], rax
a_131ad1:
    .byte 0x75
    .byte (a_131ae9 - . - 1) & 0xff
a_131ad3:
    xor esi, esi
a_131ad5:
    mov rdi, rbx
a_131ad8:
    call a_12bbc5
a_131add:
    xor r12d, r12d
a_131ae0:
    mov dword ptr [rbx + 0x1c], 0x10
a_131ae7:
    .byte 0xeb
    .byte (a_131af4 - . - 1) & 0xff
a_131ae9:
    mov rax, qword ptr [rbx + 0x68]
a_131aed:
    mov qword ptr [rax + 0x90], rbp
a_131af4:
    pop rdx
a_131af5:
    mov eax, r12d
a_131af8:
    pop rbx
a_131af9:
    pop rbp
a_131afa:
    pop r12
a_131afc:
    pop r13
a_131afe:
    ret
