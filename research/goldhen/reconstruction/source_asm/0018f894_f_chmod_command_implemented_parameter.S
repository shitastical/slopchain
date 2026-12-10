/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_18f894, "ax"
    .globl f_chmod_command_implemented_parameter
f_chmod_command_implemented_parameter:
a_18f894:
    endbr64
a_18f898:
    push r13
a_18f89a:
    push r12
a_18f89c:
    push rbp
a_18f89d:
    push rbx
a_18f89e:
    sub rsp, 0x18
a_18f8a2:
    mov rbx, qword ptr [rdi + 0x538]
a_18f8a9:
    lea rax, [rip + 0x47bc]
a_18f8b0:
    mov rbp, rdi
a_18f8b3:
    mov esi, 0x20
a_18f8b8:
    mov rdi, rbx
a_18f8bb:
    call qword ptr [rax]
a_18f8bd:
    test rax, rax
a_18f8c0:
    .byte 0x0f, 0x84
    .long a_18f984 - . - 4
a_18f8c6:
    mov byte ptr [rax], 0
a_18f8c9:
    lea r12, [rax + 1]
a_18f8cd:
    mov rsi, rbx
a_18f8d0:
    lea rcx, [rip + d_193246]
a_18f8d7:
    .byte 0xeb
    .byte (a_18f8eb - . - 1) & 0xff
    .byte 0x0f, 0x1f, 0x00
a_18f8dc:
    inc rsi
a_18f8df:
    inc rcx
a_18f8e2:
    test dil, dil
a_18f8e5:
    .byte 0x0f, 0x84
    .long a_18f98c - . - 4
a_18f8eb:
    movsx eax, byte ptr [rsi]
a_18f8ee:
    lea edx, [rax - 0x41]
a_18f8f1:
    cmp edx, 0x19
a_18f8f4:
    .byte 0x77
    .byte (a_18f8f9 - . - 1) & 0xff
a_18f8f6:
    add eax, 0x20
a_18f8f9:
    movsx edx, byte ptr [rcx]
a_18f8fc:
    lea r8d, [rdx - 0x41]
a_18f900:
    mov edi, edx
a_18f902:
    cmp r8d, 0x19
a_18f906:
    .byte 0x77
    .byte (a_18f90b - . - 1) & 0xff
a_18f908:
    add edx, 0x20
a_18f90b:
    cmp edx, eax
a_18f90d:
    .byte 0x74
    .byte (a_18f8dc - . - 1) & 0xff
a_18f90f:
    lea rcx, [rip + d_19324c]
a_18f916:
    .byte 0xeb
    .byte (a_18f927 - . - 1) & 0xff
    .byte 0x0f, 0x1f, 0x40, 0x00
a_18f91c:
    inc rbx
a_18f91f:
    inc rcx
a_18f922:
    test sil, sil
a_18f925:
    .byte 0x74
    .byte (a_18f9a4 - . - 1) & 0xff
a_18f927:
    movsx eax, byte ptr [rbx]
a_18f92a:
    lea edx, [rax - 0x41]
a_18f92d:
    cmp edx, 0x19
a_18f930:
    .byte 0x77
    .byte (a_18f935 - . - 1) & 0xff
a_18f932:
    add eax, 0x20
a_18f935:
    movsx edx, byte ptr [rcx]
a_18f938:
    lea edi, [rdx - 0x41]
a_18f93b:
    mov esi, edx
a_18f93d:
    cmp edi, 0x19
a_18f940:
    .byte 0x77
    .byte (a_18f945 - . - 1) & 0xff
a_18f942:
    add edx, 0x20
a_18f945:
    cmp edx, eax
a_18f947:
    .byte 0x74
    .byte (a_18f91c - . - 1) & 0xff
a_18f949:
    lea rax, [rip + 0x45ec]
a_18f950:
    lea r12, [rip + d_19338c]
a_18f957:
    mov rdi, r12
a_18f95a:
    mov rbx, qword ptr [rax]
a_18f95d:
    lea rax, [rip + 0x46f8]
a_18f964:
    call qword ptr [rax]
a_18f966:
    mov edi, dword ptr [rbp + 8]
a_18f969:
    add rsp, 0x18
a_18f96d:
    mov rdx, rax
a_18f970:
    mov rsi, r12
a_18f973:
    mov rax, rbx
a_18f976:
    pop rbx
a_18f977:
    mov ecx, 0x20000
a_18f97c:
    pop rbp
a_18f97d:
    pop r12
a_18f97f:
    pop r13
a_18f981:
    jmp rax
    .byte 0x90
a_18f984:
    xor r12d, r12d
a_18f987:
    .byte 0xe9
    .long a_18f8cd - . - 4
a_18f98c:
    add rsp, 0x18
a_18f990:
    mov rsi, r12
a_18f993:
    pop rbx
a_18f994:
    mov rdi, rbp
a_18f997:
    pop rbp
a_18f998:
    pop r12
a_18f99a:
    pop r13
a_18f99c:
    jmp a_18f6f4
    .byte 0x0f, 0x1f, 0x00
a_18f9a4:
    lea rbx, [rip + 0x46b1]
a_18f9ab:
    test r12, r12
a_18f9ae:
    mov rax, qword ptr [rbx]
a_18f9b1:
    .byte 0x0f, 0x84
    .long a_18fa4e - . - 4
a_18f9b7:
    mov rdi, r12
a_18f9ba:
    call rax
a_18f9bc:
    cmp rax, 4
a_18f9c0:
    .byte 0x0f, 0x87
    .long a_18fa4e - . - 4
a_18f9c6:
    lea rax, [rip + 0x45d7]
a_18f9cd:
    lea r13, [rsp + 0xa]
a_18f9d2:
    mov dword ptr [rsp + 0xa], 0x30
a_18f9da:
    mov word ptr [rsp + 0xe], 0
a_18f9e1:
    mov edx, 4
a_18f9e6:
    mov rsi, r12
a_18f9e9:
    mov rdi, r13
a_18f9ec:
    call qword ptr [rax]
a_18f9ee:
    lea rax, [rip + 0x4507]
a_18f9f5:
    mov edx, 8
a_18f9fa:
    xor esi, esi
a_18f9fc:
    mov rdi, r13
a_18f9ff:
    call qword ptr [rax]
a_18fa01:
    movsxd rdx, eax
a_18fa04:
    cmp rdx, 0xfff
a_18fa0b:
    lea rdx, [rip + 0x452a]
a_18fa12:
    .byte 0x77
    .byte (a_18fa55 - . - 1) & 0xff
a_18fa14:
    cmp eax, -1
a_18fa17:
    mov r13, qword ptr [rdx]
a_18fa1a:
    mov rcx, qword ptr [rbx]
a_18fa1d:
    .byte 0x74
    .byte (a_18fa55 - . - 1) & 0xff
a_18fa1f:
    lea r12, [rip + d_192f27]
a_18fa26:
    mov dword ptr [rbp + 0xd4c], eax
a_18fa2c:
    mov rdi, r12
a_18fa2f:
    call rcx
a_18fa31:
    mov edi, dword ptr [rbp + 8]
a_18fa34:
    add rsp, 0x18
a_18fa38:
    pop rbx
a_18fa39:
    mov rdx, rax
a_18fa3c:
    pop rbp
a_18fa3d:
    mov rsi, r12
a_18fa40:
    mov rax, r13
a_18fa43:
    pop r12
a_18fa45:
    pop r13
a_18fa47:
    mov ecx, 0x20000
a_18fa4c:
    jmp rax
a_18fa4e:
    lea rdx, [rip + 0x44e7]
a_18fa55:
    lea r12, [rip + d_193334]
a_18fa5c:
    mov r13, qword ptr [rdx]
a_18fa5f:
    mov rdi, r12
a_18fa62:
    call qword ptr [rbx]
a_18fa64:
    .byte 0xeb
    .byte (a_18fa31 - . - 1) & 0xff
