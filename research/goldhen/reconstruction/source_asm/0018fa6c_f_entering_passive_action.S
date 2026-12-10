/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_18fa6c, "ax"
    .globl f_entering_passive_action
f_entering_passive_action:
a_18fa6c:
    endbr64
a_18fa70:
    push r13
a_18fa72:
    push r12
a_18fa74:
    push rbp
a_18fa75:
    push rbx
a_18fa76:
    sub rsp, 0x528
a_18fa7d:
    mov eax, dword ptr [rdi + 0x34]
a_18fa80:
    mov rbx, rdi
a_18fa83:
    test eax, eax
a_18fa85:
    .byte 0x74
    .byte (a_18faa5 - . - 1) & 0xff
a_18fa87:
    lea rbp, [rip + 0x4536]
a_18fa8e:
    mov edi, dword ptr [rdi + 0xc]
a_18fa91:
    call qword ptr [rbp]
a_18fa94:
    cmp dword ptr [rbx + 0x34], 2
a_18fa98:
    .byte 0x0f, 0x84
    .long a_18fc0c - . - 4
a_18fa9e:
    mov dword ptr [rbx + 0x34], 0
a_18faa5:
    lea rax, [rip + 0x4438]
a_18faac:
    xor ecx, ecx
a_18faae:
    mov edx, 1
a_18fab3:
    mov esi, 2
a_18fab8:
    lea rdi, [rip + d_19320d]
a_18fabf:
    call qword ptr [rax]
a_18fac1:
    test eax, eax
a_18fac3:
    mov dword ptr [rbx + 0xc], eax
a_18fac6:
    .byte 0x0f, 0x88
    .long a_18fc1c - . - 4
a_18facc:
    lea r12, [rip + 0x4449]
a_18fad3:
    mov dword ptr [rsp + 0xc], 0x10
a_18fadb:
    mov edi, dword ptr [rbx + 8]
a_18fade:
    lea rbp, [rbx + 0x24]
a_18fae2:
    lea r13, [rsp + 0xc]
a_18fae7:
    mov rdx, r13
a_18faea:
    mov rsi, rbp
a_18faed:
    call qword ptr [r12]
a_18faf1:
    test eax, eax
a_18faf3:
    .byte 0x0f, 0x88
    .long a_18fbc4 - . - 4
a_18faf9:
    lea rax, [rip + 0x4424]
a_18fb00:
    xor edi, edi
a_18fb02:
    call qword ptr [rax]
a_18fb04:
    mov edi, dword ptr [rbx + 0xc]
a_18fb07:
    mov edx, 0x10
a_18fb0c:
    mov word ptr [rbx + 0x26], ax
a_18fb10:
    lea rax, [rip + 0x44ed]
a_18fb17:
    mov rsi, rbp
a_18fb1a:
    call qword ptr [rax]
a_18fb1c:
    test eax, eax
a_18fb1e:
    .byte 0x0f, 0x88
    .long a_18fbc4 - . - 4
a_18fb24:
    lea rax, [rip + 0x4519]
a_18fb2b:
    mov esi, 0x80
a_18fb30:
    mov edi, dword ptr [rbx + 0xc]
a_18fb33:
    call qword ptr [rax]
a_18fb35:
    test eax, eax
a_18fb37:
    .byte 0x0f, 0x88
    .long a_18fbc4 - . - 4
a_18fb3d:
    mov edi, dword ptr [rbx + 0xc]
a_18fb40:
    lea rsi, [rsp + 0x10]
a_18fb45:
    mov rdx, r13
a_18fb48:
    call qword ptr [r12]
a_18fb4c:
    test eax, eax
a_18fb4e:
    .byte 0x78
    .byte (a_18fbc4 - . - 1) & 0xff
a_18fb50:
    mov eax, dword ptr [rsp + 0x14]
a_18fb54:
    lea rbp, [rsp + 0x20]
a_18fb59:
    movzx edx, word ptr [rsp + 0x12]
a_18fb5e:
    sub rsp, 8
a_18fb62:
    mov dword ptr [rbx + 0x34], 2
a_18fb69:
    mov esi, 0x4ff
a_18fb6e:
    mov rdi, rbp
a_18fb71:
    movzx ecx, ah
a_18fb74:
    movzx r10d, al
a_18fb78:
    mov r8d, ecx
a_18fb7b:
    mov ecx, edx
a_18fb7d:
    shr cx, 8
a_18fb81:
    mov r9d, eax
a_18fb84:
    movzx ecx, cx
a_18fb87:
    movzx edx, dl
a_18fb8a:
    push rcx
a_18fb8b:
    mov ecx, r10d
a_18fb8e:
    lea r10, [rip + 0x4317]
a_18fb95:
    shr eax, 0x18
a_18fb98:
    shr r9d, 0x10
a_18fb9c:
    push rdx
a_18fb9d:
    movzx r9d, r9b
a_18fba1:
    push rax
a_18fba2:
    lea rdx, [rip + d_1935ec]
a_18fba9:
    xor eax, eax
a_18fbab:
    call qword ptr [r10]
a_18fbae:
    lea rax, [rip + 0x4387]
a_18fbb5:
    add rsp, 0x20
a_18fbb9:
    mov r12, qword ptr [rax]
a_18fbbc:
    .byte 0xeb
    .byte (a_18fbe1 - . - 1) & 0xff
    .byte 0x66, 0x0f, 0x1f, 0x44, 0x00, 0x00
a_18fbc4:
    lea rax, [rip + 0x43f9]
a_18fbcb:
    lea rbp, [rip + d_1934e4]
a_18fbd2:
    mov edi, dword ptr [rbx + 0xc]
a_18fbd5:
    call qword ptr [rax]
a_18fbd7:
    lea rax, [rip + 0x435e]
a_18fbde:
    mov r12, qword ptr [rax]
a_18fbe1:
    lea rax, [rip + 0x4474]
a_18fbe8:
    mov rdi, rbp
a_18fbeb:
    call qword ptr [rax]
a_18fbed:
    mov edi, dword ptr [rbx + 8]
a_18fbf0:
    mov rsi, rbp
a_18fbf3:
    mov rdx, rax
a_18fbf6:
    mov ecx, 0x20000
a_18fbfb:
    call r12
a_18fbfe:
    add rsp, 0x528
a_18fc05:
    pop rbx
a_18fc06:
    pop rbp
a_18fc07:
    pop r12
a_18fc09:
    pop r13
a_18fc0b:
    ret
a_18fc0c:
    mov edi, dword ptr [rbx + 0x10]
a_18fc0f:
    call qword ptr [rbp]
a_18fc12:
    .byte 0xe9
    .long a_18fa9e - . - 4
    .byte 0x0f, 0x1f, 0x44, 0x00, 0x00
a_18fc1c:
    lea rax, [rip + 0x4319]
a_18fc23:
    lea rbp, [rip + d_1934e4]
a_18fc2a:
    mov rdi, rbp
a_18fc2d:
    mov r12, qword ptr [rax]
a_18fc30:
    lea rax, [rip + 0x4425]
a_18fc37:
    call qword ptr [rax]
a_18fc39:
    mov edi, dword ptr [rbx + 8]
a_18fc3c:
    add rsp, 0x528
a_18fc43:
    pop rbx
a_18fc44:
    mov rdx, rax
a_18fc47:
    mov rsi, rbp
a_18fc4a:
    pop rbp
a_18fc4b:
    mov rax, r12
a_18fc4e:
    pop r12
a_18fc50:
    pop r13
a_18fc52:
    mov ecx, 0x20000
a_18fc57:
    jmp rax
