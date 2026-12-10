/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_134c41, "ax"
    .globl f_sub_134c41
f_sub_134c41:
    .globl a_134c41
a_134c41:
    push r15
a_134c43:
    push r14
a_134c45:
    push r13
a_134c47:
    push r12
a_134c49:
    push rbp
a_134c4a:
    push rbx
a_134c4b:
    sub rsp, 0x1000
a_134c52:
    or qword ptr [rsp], 0
a_134c57:
    sub rsp, 0x1000
a_134c5e:
    or qword ptr [rsp], 0
a_134c63:
    sub rsp, 0x598
a_134c6a:
    mov qword ptr [rsp + 0x38], rdx
a_134c6f:
    lea rdx, [rsp + 0x80]
a_134c77:
    mov qword ptr [rsp + 0x40], rcx
a_134c7c:
    mov r14, rdi
a_134c7f:
    mov r15d, r8d
a_134c82:
    call a_134588
a_134c87:
    test eax, eax
a_134c89:
    mov r12d, eax
a_134c8c:
    .byte 0x0f, 0x84
    .long a_13510e - . - 4
a_134c92:
    mov r12d, dword ptr [rsp + 0xc4]
a_134c9a:
    test r12d, r12d
a_134c9d:
    .byte 0x0f, 0x85
    .long a_1350ff - . - 4
a_134ca3:
    cmp qword ptr [rsp + 0xa0], 0
a_134cac:
    .byte 0x0f, 0x84
    .long a_1350ff - . - 4
a_134cb2:
    test byte ptr [rsp + 0x94], 0x61
a_134cba:
    .byte 0x74
    .byte (a_134cc9 - . - 1) & 0xff
a_134cbc:
    mov dword ptr [r14 + 0x1c], 5
a_134cc4:
    .byte 0xe9
    .long a_13510e - . - 4
a_134cc9:
    and r15d, 0x400
a_134cd0:
    .byte 0x75
    .byte (a_134ceb - . - 1) & 0xff
a_134cd2:
    test word ptr [rsp + 0x96], 0xfff7
a_134cdc:
    .byte 0x74
    .byte (a_134ceb - . - 1) & 0xff
a_134cde:
    mov dword ptr [r14 + 0x1c], 4
a_134ce6:
    .byte 0xe9
    .long a_13510e - . - 4
a_134ceb:
    mov rbx, qword ptr [rsp + 0xb8]
a_134cf3:
    lea rdx, [rsp + 0x60]
a_134cf8:
    mov rdi, qword ptr [r14 + 0x60]
a_134cfc:
    mov ecx, 0x1e
a_134d01:
    mov rsi, rbx
a_134d04:
    call qword ptr [r14 + 0x48]
a_134d08:
    cmp rax, 0x1e
a_134d0c:
    .byte 0x74
    .byte (a_134d1b - . - 1) & 0xff
a_134d0e:
    mov dword ptr [r14 + 0x1c], 0x14
a_134d16:
    .byte 0xe9
    .long a_13510e - . - 4
a_134d1b:
    cmp dword ptr [rsp + 0x60], 0x4034b50
a_134d23:
    .byte 0x74
    .byte (a_134d32 - . - 1) & 0xff
a_134d25:
    mov dword ptr [r14 + 0x1c], 9
a_134d2d:
    .byte 0xe9
    .long a_13510e - . - 4
a_134d32:
    movzx edx, word ptr [rsp + 0x7a]
a_134d37:
    movzx eax, word ptr [rsp + 0x7c]
a_134d3c:
    mov r11, qword ptr [rsp + 0xa0]
a_134d44:
    lea eax, [rdx + rax + 0x1e]
a_134d48:
    add rax, rbx
a_134d4b:
    mov qword ptr [rsp + 0x10], rax
a_134d50:
    add rax, r11
a_134d53:
    cmp rax, qword ptr [r14]
a_134d56:
    .byte 0x77
    .byte (a_134d25 - . - 1) & 0xff
a_134d58:
    mov rax, qword ptr [r14 + 0x68]
a_134d5c:
    mov rbp, qword ptr [rax + 0x80]
a_134d63:
    test rbp, rbp
a_134d66:
    .byte 0x74
    .byte (a_134d81 - . - 1) & 0xff
a_134d68:
    add rbp, qword ptr [rsp + 0x10]
a_134d6d:
    test r15d, r15d
a_134d70:
    .byte 0x75
    .byte (a_134dea - . - 1) & 0xff
a_134d72:
    mov qword ptr [rsp + 0x18], r11
a_134d77:
    mov qword ptr [rsp], 0
a_134d7f:
    .byte 0xeb
    .byte (a_134dcb - . - 1) & 0xff
a_134d81:
    mov eax, 0x10000
a_134d86:
    mov rdi, qword ptr [r14 + 0x40]
a_134d8a:
    cmp r11, rax
a_134d8d:
    cmovbe rax, r11
a_134d91:
    mov esi, 1
a_134d96:
    mov qword ptr [rsp + 0x18], rax
a_134d9b:
    mov rdx, rax
a_134d9e:
    call qword ptr [r14 + 0x28]
a_134da2:
    test rax, rax
a_134da5:
    mov rbp, rax
a_134da8:
    .byte 0x75
    .byte (a_134db7 - . - 1) & 0xff
a_134daa:
    mov dword ptr [r14 + 0x1c], 0x10
a_134db2:
    .byte 0xe9
    .long a_13510e - . - 4
a_134db7:
    mov rax, qword ptr [rsp + 0xa0]
a_134dbf:
    test r15d, r15d
a_134dc2:
    mov qword ptr [rsp], rax
a_134dc6:
    .byte 0x75
    .byte (a_134dda - . - 1) & 0xff
a_134dc8:
    xor r11d, r11d
a_134dcb:
    cmp word ptr [rsp + 0x96], 0
a_134dd4:
    .byte 0x0f, 0x85
    .long a_134ef5 - . - 4
a_134dda:
    mov rax, qword ptr [r14 + 0x68]
a_134dde:
    mov r13, qword ptr [rax + 0x80]
a_134de5:
    test r13, r13
a_134de8:
    .byte 0x74
    .byte (a_134e42 - . - 1) & 0xff
a_134dea:
    mov rcx, qword ptr [rsp + 0xa0]
a_134df2:
    xor esi, esi
a_134df4:
    mov rdi, qword ptr [rsp + 0x40]
a_134df9:
    mov rdx, rbp
a_134dfc:
    mov rax, qword ptr [rsp + 0x38]
a_134e01:
    call rax
a_134e03:
    mov rbx, qword ptr [rsp + 0xa0]
a_134e0b:
    cmp rax, rbx
a_134e0e:
    .byte 0x74
    .byte (a_134e20 - . - 1) & 0xff
a_134e10:
    mov dword ptr [r14 + 0x1c], 0x1f
a_134e18:
    xor r13d, r13d
a_134e1b:
    .byte 0xe9
    .long a_1350be - . - 4
a_134e20:
    xor r13d, r13d
a_134e23:
    test r15d, r15d
a_134e26:
    .byte 0x0f, 0x85
    .long a_1350c9 - . - 4
a_134e2c:
    mov rdx, rbx
a_134e2f:
    mov rsi, rbp
a_134e32:
    xor edi, edi
a_134e34:
    call a_12d66b
a_134e39:
    mov dword ptr [rsp + 8], eax
a_134e3d:
    .byte 0xe9
    .long a_135095 - . - 4
a_134e42:
    mov dword ptr [rsp + 8], 0
a_134e4a:
    xor ebx, ebx
a_134e4c:
    cmp qword ptr [rsp], 0
a_134e51:
    .byte 0x0f, 0x84
    .long a_135107 - . - 4
a_134e57:
    mov rsi, qword ptr [rsp + 0x18]
a_134e5c:
    mov rdx, rbp
a_134e5f:
    cmp qword ptr [rsp], rsi
a_134e63:
    mov rdi, qword ptr [r14 + 0x60]
a_134e67:
    mov rcx, rsi
a_134e6a:
    cmovbe rcx, qword ptr [rsp]
a_134e6f:
    mov rsi, qword ptr [rsp + 0x10]
a_134e74:
    mov qword ptr [rsp + 0x20], rcx
a_134e79:
    call qword ptr [r14 + 0x48]
a_134e7d:
    mov rcx, qword ptr [rsp + 0x20]
a_134e82:
    cmp rcx, rax
a_134e85:
    .byte 0x74
    .byte (a_134e94 - . - 1) & 0xff
a_134e87:
    mov dword ptr [r14 + 0x1c], 0x14
a_134e8f:
    .byte 0xe9
    .long a_1350be - . - 4
a_134e94:
    test r15d, r15d
a_134e97:
    .byte 0x75
    .byte (a_134eb6 - . - 1) & 0xff
a_134e99:
    mov edi, dword ptr [rsp + 8]
a_134e9d:
    mov rdx, rcx
a_134ea0:
    mov rsi, rbp
a_134ea3:
    mov qword ptr [rsp + 0x20], rcx
a_134ea8:
    call a_12d66b
a_134ead:
    mov rcx, qword ptr [rsp + 0x20]
a_134eb2:
    mov dword ptr [rsp + 8], eax
a_134eb6:
    mov qword ptr [rsp + 0x20], rcx
a_134ebb:
    mov rdi, qword ptr [rsp + 0x40]
a_134ec0:
    mov rax, qword ptr [rsp + 0x38]
a_134ec5:
    mov rdx, rbp
a_134ec8:
    mov rsi, rbx
a_134ecb:
    call rax
a_134ecd:
    mov rcx, qword ptr [rsp + 0x20]
a_134ed2:
    cmp rcx, rax
a_134ed5:
    .byte 0x74
    .byte (a_134ee4 - . - 1) & 0xff
a_134ed7:
    mov dword ptr [r14 + 0x1c], 0x1f
a_134edf:
    .byte 0xe9
    .long a_1350be - . - 4
a_134ee4:
    add qword ptr [rsp + 0x10], rcx
a_134ee9:
    add rbx, rcx
a_134eec:
    sub qword ptr [rsp], rcx
a_134ef0:
    .byte 0xe9
    .long a_134e4c - . - 4
a_134ef5:
    mov dword ptr [rsp + 0x4d8], 0
a_134f00:
    mov rdi, qword ptr [r14 + 0x40]
a_134f04:
    mov qword ptr [rsp + 8], r11
a_134f09:
    mov edx, 0x8000
a_134f0e:
    mov esi, 1
a_134f13:
    call qword ptr [r14 + 0x28]
a_134f17:
    mov r11, qword ptr [rsp + 8]
a_134f1c:
    test rax, rax
a_134f1f:
    mov r13, rax
a_134f22:
    .byte 0x75
    .byte (a_134f31 - . - 1) & 0xff
a_134f24:
    mov dword ptr [r14 + 0x1c], 0x10
a_134f2c:
    .byte 0xe9
    .long a_1350be - . - 4
a_134f31:
    mov qword ptr [rsp + 0x28], 0
a_134f3a:
    xor ebx, ebx
a_134f3c:
    mov dword ptr [rsp + 8], 0
a_134f44:
    mov rax, rbx
a_134f47:
    mov edx, 0x8000
a_134f4c:
    and eax, 0x7fff
a_134f51:
    sub rdx, rax
a_134f54:
    lea rsi, [r13 + rax]
a_134f59:
    test r11, r11
a_134f5c:
    mov qword ptr [rsp + 0x20], rsi
a_134f61:
    mov qword ptr [rsp + 0x58], rdx
a_134f66:
    .byte 0x75
    .byte (a_134fb8 - . - 1) & 0xff
a_134f68:
    mov rax, qword ptr [r14 + 0x68]
a_134f6c:
    cmp qword ptr [rax + 0x80], 0
a_134f74:
    .byte 0x75
    .byte (a_134fb8 - . - 1) & 0xff
a_134f76:
    mov rcx, qword ptr [rsp + 0x18]
a_134f7b:
    mov rdx, rbp
a_134f7e:
    cmp qword ptr [rsp], rcx
a_134f82:
    mov rdi, qword ptr [r14 + 0x60]
a_134f86:
    mov rsi, qword ptr [rsp + 0x10]
a_134f8b:
    mov r15, rcx
a_134f8e:
    cmovbe r15, qword ptr [rsp]
a_134f93:
    mov rcx, r15
a_134f96:
    call qword ptr [r14 + 0x48]
a_134f9a:
    cmp r15, rax
a_134f9d:
    .byte 0x0f, 0x85
    .long a_135075 - . - 4
a_134fa3:
    add qword ptr [rsp + 0x10], r15
a_134fa8:
    mov qword ptr [rsp + 0x28], 0
a_134fb1:
    sub qword ptr [rsp], r15
a_134fb5:
    mov r11, r15
a_134fb8:
    mov rax, qword ptr [rsp + 0x28]
a_134fbd:
    lea rdx, [rsp + 0x50]
a_134fc2:
    mov qword ptr [rsp + 0x50], r11
a_134fc7:
    mov qword ptr [rsp + 0x48], r11
a_134fcc:
    lea rdi, [rsp + 0x4d8]
a_134fd4:
    mov rcx, r13
a_134fd7:
    lea rsi, [rbp + rax]
a_134fdc:
    push rax
a_134fdd:
    xor eax, eax
a_134fdf:
    cmp qword ptr [rsp + 8], 0
a_134fe5:
    setne al
a_134fe8:
    add eax, eax
a_134fea:
    push rax
a_134feb:
    mov r8, qword ptr [rsp + 0x30]
a_134ff0:
    lea r9, [rsp + 0x68]
a_134ff5:
    call a_12ed1b
a_134ffa:
    mov r11, qword ptr [rsp + 0x58]
a_134fff:
    mov dword ptr [rsp + 0x44], eax
a_135003:
    mov r15, qword ptr [rsp + 0x68]
a_135008:
    mov rax, qword ptr [rsp + 0x60]
a_13500d:
    add qword ptr [rsp + 0x38], rax
a_135012:
    pop rdx
a_135013:
    pop rcx
a_135014:
    sub r11, rax
a_135017:
    test r15, r15
a_13501a:
    .byte 0x74
    .byte (a_135064 - . - 1) & 0xff
a_13501c:
    mov qword ptr [rsp + 0x48], r11
a_135021:
    mov rdx, qword ptr [rsp + 0x20]
a_135026:
    mov rdi, qword ptr [rsp + 0x40]
a_13502b:
    mov rcx, r15
a_13502e:
    mov rax, qword ptr [rsp + 0x38]
a_135033:
    mov rsi, rbx
a_135036:
    call rax
a_135038:
    cmp r15, rax
a_13503b:
    .byte 0x75
    .byte (a_13507c - . - 1) & 0xff
a_13503d:
    mov edi, dword ptr [rsp + 8]
a_135041:
    mov rdx, r15
a_135044:
    mov rsi, qword ptr [rsp + 0x20]
a_135049:
    add rbx, r15
a_13504c:
    call a_12d66b
a_135051:
    cmp rbx, qword ptr [rsp + 0xa8]
a_135059:
    mov dword ptr [rsp + 8], eax
a_13505d:
    mov r11, qword ptr [rsp + 0x48]
a_135062:
    .byte 0x77
    .byte (a_135083 - . - 1) & 0xff
a_135064:
    mov eax, dword ptr [rsp + 0x34]
a_135068:
    dec eax
a_13506a:
    cmp eax, 1
a_13506d:
    .byte 0x0f, 0x86
    .long a_134f44 - . - 4
a_135073:
    .byte 0xeb
    .byte (a_13508e - . - 1) & 0xff
a_135075:
    mov eax, 0x14
a_13507a:
    .byte 0xeb
    .byte (a_135088 - . - 1) & 0xff
a_13507c:
    mov eax, 0x1f
a_135081:
    .byte 0xeb
    .byte (a_135088 - . - 1) & 0xff
a_135083:
    mov eax, 0xb
a_135088:
    mov dword ptr [r14 + 0x1c], eax
a_13508c:
    .byte 0xeb
    .byte (a_1350be - . - 1) & 0xff
a_13508e:
    cmp dword ptr [rsp + 0x34], 0
a_135093:
    .byte 0x75
    .byte (a_1350c4 - . - 1) & 0xff
a_135095:
    cmp qword ptr [rsp + 0xa8], rbx
a_13509d:
    .byte 0x74
    .byte (a_1350a9 - . - 1) & 0xff
a_13509f:
    mov dword ptr [r14 + 0x1c], 0xd
a_1350a7:
    .byte 0xeb
    .byte (a_1350be - . - 1) & 0xff
a_1350a9:
    mov eax, dword ptr [rsp + 8]
a_1350ad:
    cmp dword ptr [rsp + 0x98], eax
a_1350b4:
    .byte 0x74
    .byte (a_1350c9 - . - 1) & 0xff
a_1350b6:
    mov dword ptr [r14 + 0x1c], 0xb
a_1350be:
    or r12d, 0xffffffff
a_1350c2:
    .byte 0xeb
    .byte (a_1350c9 - . - 1) & 0xff
a_1350c4:
    mov r12d, dword ptr [rsp + 0x34]
a_1350c9:
    mov rax, qword ptr [r14 + 0x68]
a_1350cd:
    cmp qword ptr [rax + 0x80], 0
a_1350d5:
    .byte 0x75
    .byte (a_1350e2 - . - 1) & 0xff
a_1350d7:
    mov rdi, qword ptr [r14 + 0x40]
a_1350db:
    mov rsi, rbp
a_1350de:
    call qword ptr [r14 + 0x30]
a_1350e2:
    test r13, r13
a_1350e5:
    .byte 0x74
    .byte (a_1350f2 - . - 1) & 0xff
a_1350e7:
    mov rdi, qword ptr [r14 + 0x40]
a_1350eb:
    mov rsi, r13
a_1350ee:
    call qword ptr [r14 + 0x30]
a_1350f2:
    test r12d, r12d
a_1350f5:
    sete r12b
a_1350f9:
    movzx r12d, r12b
a_1350fd:
    .byte 0xeb
    .byte (a_13510e - . - 1) & 0xff
a_1350ff:
    mov r12d, 1
a_135105:
    .byte 0xeb
    .byte (a_13510e - . - 1) & 0xff
a_135107:
    test r15d, r15d
a_13510a:
    .byte 0x75
    .byte (a_1350c9 - . - 1) & 0xff
a_13510c:
    .byte 0xeb
    .byte (a_135095 - . - 1) & 0xff
a_13510e:
    add rsp, 0x2598
a_135115:
    mov eax, r12d
a_135118:
    pop rbx
a_135119:
    pop rbp
a_13511a:
    pop r12
a_13511c:
    pop r13
a_13511e:
    pop r14
a_135120:
    pop r15
a_135122:
    ret
