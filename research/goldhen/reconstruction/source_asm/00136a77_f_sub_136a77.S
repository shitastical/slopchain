/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_136a77, "ax"
    .globl f_sub_136a77
f_sub_136a77:
    .globl a_136a77
a_136a77:
    endbr64
a_136a7b:
    push r12
a_136a7d:
    push rbp
a_136a7e:
    push rbx
a_136a7f:
    or r12d, 0xffffffff
a_136a83:
    sub rsp, 0x40
a_136a87:
    test rdi, rdi
a_136a8a:
    mov word ptr [rsp + 8], 0
a_136a91:
    mov word ptr [rsp + 0xa], 0
a_136a98:
    .byte 0x0f, 0x84
    .long a_136ca8 - . - 4
a_136a9e:
    xor r12d, r12d
a_136aa1:
    cmp dword ptr [rdi + 0x14], 1
a_136aa5:
    mov rbx, rdi
a_136aa8:
    .byte 0x0f, 0x84
    .long a_136c78 - . - 4
a_136aae:
    test byte ptr [rdi + 0x70], 0xf
a_136ab2:
    .byte 0x74
    .byte (a_136b02 - . - 1) & 0xff
a_136ab4:
    xor edx, edx
a_136ab6:
    lea rdi, [rdi + 0xf0]
a_136abd:
    mov ecx, 4
a_136ac2:
    lea rsi, [rip + d_188e82]
a_136ac9:
    call a_12e454
a_136ace:
    mov r12d, 0xfffffff4
a_136ad4:
    cmp eax, 1
a_136ad7:
    .byte 0x0f, 0x87
    .long a_136c78 - . - 4
a_136add:
    mov rax, qword ptr [rbx + 0xe8]
a_136ae4:
    mov word ptr [rbx + 0xd0], 8
a_136aed:
    mov qword ptr [rbx + 0x90], rax
a_136af4:
    mov rax, qword ptr [rbx + 0xe0]
a_136afb:
    mov qword ptr [rbx + 0xa0], rax
a_136b02:
    mov rdi, qword ptr [rbx + 0x80]
a_136b09:
    mov r12d, 0xfffffff2
a_136b0f:
    call qword ptr [rip + d_18a628]
a_136b15:
    mov rdi, qword ptr [rbx + 0x4e070]
a_136b1c:
    lea rdx, [rsp + 0xa]
a_136b21:
    lea rsi, [rsp + 8]
a_136b26:
    mov rbp, rax
a_136b29:
    call a_12ce37
a_136b2e:
    mov eax, dword ptr [rbx + 0x98]
a_136b34:
    mov dword ptr [rsp + 0xc], 0x8074b50
a_136b3c:
    mov rsi, qword ptr [rbx + 0xa0]
a_136b43:
    lea rdx, [rsp + 0xc]
a_136b48:
    mov rdi, qword ptr [rbx + 0x60]
a_136b4c:
    mov ecx, 0x18
a_136b51:
    mov dword ptr [rsp + 0x10], eax
a_136b55:
    mov rax, qword ptr [rbx + 0x90]
a_136b5c:
    mov qword ptr [rsp + 0x14], rax
a_136b61:
    mov rax, qword ptr [rbx + 0x88]
a_136b68:
    mov qword ptr [rsp + 0x1c], rax
a_136b6d:
    call qword ptr [rbx + 0x50]
a_136b70:
    cmp rax, 0x18
a_136b74:
    .byte 0x0f, 0x85
    .long a_136c78 - . - 4
a_136b7a:
    add qword ptr [rbx + 0xa0], 0x18
a_136b82:
    xor ecx, ecx
a_136b84:
    mov eax, 0xfffffffe
a_136b89:
    cmp qword ptr [rbx + 0xc8], rax
a_136b90:
    .byte 0x76
    .byte (a_136b99 - . - 1) & 0xff
a_136b92:
    lea rcx, [rbx + 0xc8]
a_136b99:
    xor edx, edx
a_136b9b:
    mov eax, 0xfffffffe
a_136ba0:
    cmp qword ptr [rbx + 0x90], rax
a_136ba7:
    .byte 0x76
    .byte (a_136bb0 - . - 1) & 0xff
a_136ba9:
    lea rdx, [rbx + 0x90]
a_136bb0:
    xor esi, esi
a_136bb2:
    mov eax, 0xfffffffe
a_136bb7:
    cmp qword ptr [rbx + 0x88], rax
a_136bbe:
    .byte 0x76
    .byte (a_136bc7 - . - 1) & 0xff
a_136bc0:
    lea rsi, [rbx + 0x88]
a_136bc7:
    lea r10, [rsp + 0x24]
a_136bcc:
    mov rdi, r10
a_136bcf:
    call a_12bdb6
a_136bd4:
    test bp, bp
a_136bd7:
    mov rsi, qword ptr [rbx + 0x80]
a_136bde:
    .byte 0x74
    .byte (a_136c02 - . - 1) & 0xff
a_136be0:
    movzx edx, bp
a_136be3:
    mov dl, byte ptr [rsi + rdx - 1]
a_136be7:
    cmp dl, 0x2f
a_136bea:
    .byte 0x74
    .byte (a_136bf1 - . - 1) & 0xff
a_136bec:
    cmp dl, 0x5c
a_136bef:
    .byte 0x75
    .byte (a_136c02 - . - 1) & 0xff
a_136bf1:
    cmp qword ptr [rbx + 0x88], 0
a_136bf9:
    .byte 0x75
    .byte (a_136c02 - . - 1) & 0xff
a_136bfb:
    or dword ptr [rbx + 0x4e068], 0x10
a_136c02:
    push 0
a_136c04:
    mov ecx, dword ptr [rbx + 0x4e068]
a_136c0a:
    push 0
a_136c0c:
    movzx edx, bp
a_136c0f:
    lea r9, [rip + d_188e82]
a_136c16:
    movzx r8d, ax
a_136c1a:
    mov rdi, rbx
a_136c1d:
    push rcx
a_136c1e:
    push qword ptr [rbx + 0xc8]
a_136c24:
    movzx ecx, word ptr [rsp + 0x2a]
a_136c29:
    mov r12d, 0xfffffff1
a_136c2f:
    push rcx
a_136c30:
    movzx ecx, word ptr [rsp + 0x30]
a_136c35:
    push rcx
a_136c36:
    movzx ecx, word ptr [rbx + 0xd0]
a_136c3d:
    push 0x808
a_136c42:
    push rcx
a_136c43:
    mov ecx, dword ptr [rbx + 0x98]
a_136c49:
    push rcx
a_136c4a:
    mov rcx, r10
a_136c4d:
    push qword ptr [rbx + 0x90]
a_136c53:
    push qword ptr [rbx + 0x88]
a_136c59:
    push 0
a_136c5b:
    call a_12c172
a_136c60:
    add rsp, 0x60
a_136c64:
    test eax, eax
a_136c66:
    .byte 0x74
    .byte (a_136c78 - . - 1) & 0xff
a_136c68:
    mov rax, qword ptr [rbx + 0xa0]
a_136c6f:
    xor r12d, r12d
a_136c72:
    inc dword ptr [rbx + 0x10]
a_136c75:
    mov qword ptr [rbx], rax
a_136c78:
    mov rdi, qword ptr [rbx + 0x80]
a_136c7f:
    mov qword ptr [rbx + 0x4e070], 0
a_136c8a:
    mov qword ptr [rbx + 0x78], 0xffffffffffffffff
a_136c92:
    test rdi, rdi
a_136c95:
    .byte 0x74
    .byte (a_136ca8 - . - 1) & 0xff
a_136c97:
    call qword ptr [rip + d_18a690]
a_136c9d:
    mov qword ptr [rbx + 0x80], 0
a_136ca8:
    add rsp, 0x40
a_136cac:
    mov eax, r12d
a_136caf:
    pop rbx
a_136cb0:
    pop rbp
a_136cb1:
    pop r12
a_136cb3:
    ret
