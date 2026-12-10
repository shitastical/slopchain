/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1039ef, "ax"
    .globl f_sub_1039ef
f_sub_1039ef:
    .globl a_1039ef
a_1039ef:
    endbr64
a_1039f3:
    push r15
a_1039f5:
    push r14
a_1039f7:
    push r13
a_1039f9:
    push r12
a_1039fb:
    push rbp
a_1039fc:
    push rbx
a_1039fd:
    sub rsp, 0x28
a_103a01:
    mov r15, qword ptr [rdi + 0x168]
a_103a08:
    mov qword ptr [rsp + 0x18], 0
a_103a11:
    mov r14, rsi
a_103a14:
    mov r13, rdx
a_103a17:
    mov rdi, r15
a_103a1a:
    call qword ptr [rip + 0x98f00]
a_103a20:
    movsxd rbp, dword ptr [r15 + 0x100]
a_103a27:
    test ebp, ebp
a_103a29:
    .byte 0x0f, 0x84
    .long a_103ada - . - 4
a_103a2f:
    xor esi, esi
a_103a31:
    lea rdx, [rsp + 0x18]
a_103a36:
    mov rdi, r15
a_103a39:
    xor ebx, ebx
a_103a3b:
    call qword ptr [rip + 0x98ed7]
a_103a41:
    test eax, eax
a_103a43:
    mov r12d, eax
a_103a46:
    .byte 0x0f, 0x85
    .long a_103ae7 - . - 4
a_103a4c:
    imul edi, ebp, 0x3a
a_103a4f:
    call a_113e99
a_103a54:
    test rax, rax
a_103a57:
    mov rbx, rax
a_103a5a:
    .byte 0x0f, 0x84
    .long a_103ae1 - . - 4
a_103a60:
    mov rcx, rax
a_103a63:
    xor r8d, r8d
a_103a66:
    cmp r8d, ebp
a_103a69:
    .byte 0x7d
    .byte (a_103ae7 - . - 1) & 0xff
a_103a6b:
    mov rsi, qword ptr [rsp + 0x18]
a_103a70:
    mov qword ptr [rsp], rcx
a_103a74:
    mov rdi, rcx
a_103a77:
    mov dword ptr [rsp + 0xc], r8d
a_103a7c:
    mov rax, qword ptr [rsi + 0x20]
a_103a80:
    add rsi, 0x8d
a_103a87:
    mov qword ptr [rcx + 0x20], rax
a_103a8b:
    mov rax, qword ptr [rsi - 0x65]
a_103a8f:
    mov qword ptr [rcx + 0x28], rax
a_103a93:
    mov rax, qword ptr [rsi - 0x3d]
a_103a97:
    mov qword ptr [rcx + 0x30], rax
a_103a9b:
    mov edx, dword ptr [rsi - 0x31]
a_103a9e:
    mov eax, edx
a_103aa0:
    shr ax, 8
a_103aa4:
    and eax, edx
a_103aa6:
    mov edx, 0x20
a_103aab:
    mov word ptr [rcx + 0x38], ax
a_103aaf:
    call qword ptr [rip + 0x98ebb]
a_103ab5:
    mov rax, qword ptr [rsp + 0x18]
a_103aba:
    mov rcx, qword ptr [rsp]
a_103abe:
    mov rax, qword ptr [rax + 8]
a_103ac2:
    add rcx, 0x3a
a_103ac6:
    test rax, rax
a_103ac9:
    mov qword ptr [rsp + 0x18], rax
a_103ace:
    .byte 0x74
    .byte (a_103ae7 - . - 1) & 0xff
a_103ad0:
    mov r8d, dword ptr [rsp + 0xc]
a_103ad5:
    inc r8d
a_103ad8:
    .byte 0xeb
    .byte (a_103a66 - . - 1) & 0xff
a_103ada:
    xor r12d, r12d
a_103add:
    xor ebx, ebx
a_103adf:
    .byte 0xeb
    .byte (a_103ae7 - . - 1) & 0xff
a_103ae1:
    mov r12d, 1
a_103ae7:
    mov rdi, r15
a_103aea:
    call qword ptr [rip + 0x98e20]
a_103af0:
    test r14, r14
a_103af3:
    .byte 0x74
    .byte (a_103af8 - . - 1) & 0xff
a_103af5:
    mov qword ptr [r14], rbx
a_103af8:
    test r13, r13
a_103afb:
    .byte 0x74
    .byte (a_103b01 - . - 1) & 0xff
a_103afd:
    mov qword ptr [r13], rbp
a_103b01:
    add rsp, 0x28
a_103b05:
    mov eax, r12d
a_103b08:
    pop rbx
a_103b09:
    pop rbp
a_103b0a:
    pop r12
a_103b0c:
    pop r13
a_103b0e:
    pop r14
a_103b10:
    pop r15
a_103b12:
    ret
