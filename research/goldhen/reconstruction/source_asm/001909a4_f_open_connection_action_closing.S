/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1909a4, "ax"
    .globl f_open_connection_action_closing
f_open_connection_action_closing:
    .globl a_1909a4
a_1909a4:
    push r15
a_1909a6:
    push r14
a_1909a8:
    push r13
a_1909aa:
    push r12
a_1909ac:
    push rbp
a_1909ad:
    push rbx
a_1909ae:
    sub rsp, 0x18
a_1909b2:
    xor edx, edx
a_1909b4:
    mov rbx, rdi
a_1909b7:
    mov rdi, rsi
a_1909ba:
    xor esi, esi
a_1909bc:
    call a_18c83c
a_1909c1:
    test eax, eax
a_1909c3:
    .byte 0x0f, 0x88
    .long a_190b3c - . - 4
a_1909c9:
    mov rsi, qword ptr [rbx + 0xd40]
a_1909d0:
    mov r12d, eax
a_1909d3:
    test rsi, rsi
a_1909d6:
    .byte 0x0f, 0x8f
    .long a_190b14 - . - 4
a_1909dc:
    lea r13, [rip + 0x3559]
a_1909e3:
    lea rbp, [rip + d_1936ec]
a_1909ea:
    lea rax, [rip + 0x366b]
a_1909f1:
    mov rdi, rbp
a_1909f4:
    mov r14, qword ptr [r13]
a_1909f8:
    call qword ptr [rax]
a_1909fa:
    mov edi, dword ptr [rbx + 8]
a_1909fd:
    mov ecx, 0x20000
a_190a02:
    mov rdx, rax
a_190a05:
    mov rsi, rbp
a_190a08:
    call r14
a_190a0b:
    mov rdi, rbx
a_190a0e:
    call a_18eca4
a_190a13:
    test eax, eax
a_190a15:
    .byte 0x0f, 0x88
    .long a_190bf4 - . - 4
a_190a1b:
    lea rax, [rip + 0x34b2]
a_190a22:
    mov edi, 0x20000
a_190a27:
    mov r14d, dword ptr [rbx + 0x10]
a_190a2b:
    cmp dword ptr [rbx + 0x34], 1
a_190a2f:
    cmove r14d, dword ptr [rbx + 0xc]
a_190a34:
    call qword ptr [rax]
a_190a36:
    mov rbp, rax
a_190a39:
    .byte 0xeb
    .byte (a_190a57 - . - 1) & 0xff
    .byte 0x90
a_190a3c:
    movsxd rdx, r15d
a_190a3f:
    mov ecx, 0x20000
a_190a44:
    mov rsi, rbp
a_190a47:
    mov edi, r14d
a_190a4a:
    call qword ptr [r13]
a_190a4e:
    cmp eax, r15d
a_190a51:
    .byte 0x0f, 0x85
    .long a_190b7c - . - 4
a_190a57:
    lea rax, [rip + 0x356e]
a_190a5e:
    xor esi, esi
a_190a60:
    mov edx, 0x20000
a_190a65:
    mov rdi, rbp
a_190a68:
    call qword ptr [rax]
a_190a6a:
    mov edx, 0x20000
a_190a6f:
    mov rsi, rbp
a_190a72:
    mov edi, r12d
a_190a75:
    call a_18c824
a_190a7a:
    test eax, eax
a_190a7c:
    mov r15, rax
a_190a7f:
    .byte 0x7f
    .byte (a_190a3c - . - 1) & 0xff
a_190a81:
    mov dword ptr [rsp + 0xc], eax
a_190a85:
    lea rax, [rip + 0x3610]
a_190a8c:
    mov rdi, rbp
a_190a8f:
    call qword ptr [rax]
a_190a91:
    mov edi, r12d
a_190a94:
    call a_18c848
a_190a99:
    mov eax, dword ptr [rbx + 0x34]
a_190a9c:
    mov edx, dword ptr [rsp + 0xc]
a_190aa0:
    test eax, eax
a_190aa2:
    .byte 0x74
    .byte (a_190acc - . - 1) & 0xff
a_190aa4:
    lea rbp, [rip + 0x3519]
a_190aab:
    mov edi, dword ptr [rbx + 0xc]
a_190aae:
    call qword ptr [rbp]
a_190ab1:
    cmp dword ptr [rbx + 0x34], 2
a_190ab5:
    mov edx, dword ptr [rsp + 0xc]
a_190ab9:
    .byte 0x75
    .byte (a_190ac5 - . - 1) & 0xff
a_190abb:
    mov edi, dword ptr [rbx + 0x10]
a_190abe:
    call qword ptr [rbp]
a_190ac1:
    mov edx, dword ptr [rsp + 0xc]
a_190ac5:
    mov dword ptr [rbx + 0x34], 0
a_190acc:
    lea rax, [rip + 0x3589]
a_190ad3:
    test edx, edx
a_190ad5:
    mov rbp, qword ptr [r13]
a_190ad9:
    lea r12, [rip + d_1934e4]
a_190ae0:
    mov rax, qword ptr [rax]
a_190ae3:
    .byte 0x75
    .byte (a_190aec - . - 1) & 0xff
a_190ae5:
    lea r12, [rip + d_1936a4]
a_190aec:
    mov rdi, r12
a_190aef:
    call rax
a_190af1:
    mov edi, dword ptr [rbx + 8]
a_190af4:
    add rsp, 0x18
a_190af8:
    pop rbx
a_190af9:
    mov rdx, rax
a_190afc:
    mov rsi, r12
a_190aff:
    mov rax, rbp
a_190b02:
    pop rbp
a_190b03:
    pop r12
a_190b05:
    mov ecx, 0x20000
a_190b0a:
    pop r13
a_190b0c:
    pop r14
a_190b0e:
    pop r15
a_190b10:
    jmp rax
    .byte 0x66, 0x90
a_190b14:
    xor edx, edx
a_190b16:
    mov edi, eax
a_190b18:
    call a_18c8f0
a_190b1d:
    test rax, rax
a_190b20:
    .byte 0x0f, 0x89
    .long a_1909dc - . - 4
a_190b26:
    lea rax, [rip + 0x340f]
a_190b2d:
    lea rbp, [rip + d_1933e4]
a_190b34:
    mov r13, qword ptr [rax]
a_190b37:
    .byte 0xe9
    .long a_190bff - . - 4
a_190b3c:
    lea rax, [rip + 0x33f9]
a_190b43:
    lea rbp, [rip + d_1933e4]
a_190b4a:
    mov rdi, rbp
a_190b4d:
    mov r12, qword ptr [rax]
a_190b50:
    lea rax, [rip + 0x3505]
a_190b57:
    call qword ptr [rax]
a_190b59:
    mov edi, dword ptr [rbx + 8]
a_190b5c:
    add rsp, 0x18
a_190b60:
    pop rbx
a_190b61:
    mov rdx, rax
a_190b64:
    mov rsi, rbp
a_190b67:
    pop rbp
a_190b68:
    mov rax, r12
a_190b6b:
    pop r12
a_190b6d:
    pop r13
a_190b6f:
    mov ecx, 0x20000
a_190b74:
    pop r14
a_190b76:
    pop r15
a_190b78:
    jmp rax
    .byte 0x66, 0x90
a_190b7c:
    mov edi, r12d
a_190b7f:
    call a_18c848
a_190b84:
    mov edx, dword ptr [rbx + 0x34]
a_190b87:
    test edx, edx
a_190b89:
    .byte 0x74
    .byte (a_190bad - . - 1) & 0xff
a_190b8b:
    lea r12, [rip + 0x3432]
a_190b92:
    mov edi, dword ptr [rbx + 0xc]
a_190b95:
    call qword ptr [r12]
a_190b99:
    cmp dword ptr [rbx + 0x34], 2
a_190b9d:
    .byte 0x75
    .byte (a_190ba6 - . - 1) & 0xff
a_190b9f:
    mov edi, dword ptr [rbx + 0x10]
a_190ba2:
    call qword ptr [r12]
a_190ba6:
    mov dword ptr [rbx + 0x34], 0
a_190bad:
    lea rax, [rip + 0x34a8]
a_190bb4:
    lea r12, [rip + d_193764]
a_190bbb:
    mov r13, qword ptr [r13]
a_190bbf:
    mov rdi, r12
a_190bc2:
    call qword ptr [rax]
a_190bc4:
    mov edi, dword ptr [rbx + 8]
a_190bc7:
    mov rsi, r12
a_190bca:
    mov rdx, rax
a_190bcd:
    mov ecx, 0x20000
a_190bd2:
    call r13
a_190bd5:
    lea rax, [rip + 0x34c0]
a_190bdc:
    mov rdi, rbp
a_190bdf:
    mov rax, qword ptr [rax]
a_190be2:
    add rsp, 0x18
a_190be6:
    pop rbx
a_190be7:
    pop rbp
a_190be8:
    pop r12
a_190bea:
    pop r13
a_190bec:
    pop r14
a_190bee:
    pop r15
a_190bf0:
    jmp rax
    .byte 0x66, 0x90
a_190bf4:
    mov r13, qword ptr [r13]
a_190bf8:
    lea rbp, [rip + d_19367c]
a_190bff:
    lea rax, [rip + 0x3456]
a_190c06:
    mov rdi, rbp
a_190c09:
    call qword ptr [rax]
a_190c0b:
    mov edi, dword ptr [rbx + 8]
a_190c0e:
    mov rsi, rbp
a_190c11:
    mov rdx, rax
a_190c14:
    mov ecx, 0x20000
a_190c19:
    call r13
a_190c1c:
    add rsp, 0x18
a_190c20:
    mov edi, r12d
a_190c23:
    pop rbx
a_190c24:
    pop rbp
a_190c25:
    pop r12
a_190c27:
    pop r13
a_190c29:
    pop r14
a_190c2b:
    pop r15
a_190c2d:
    jmp a_18c848
