/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_133c98, "ax"
    .globl f_sub_133c98
f_sub_133c98:
    .globl a_133c98
a_133c98:
    endbr64
a_133c9c:
    xor eax, eax
a_133c9e:
    test rdi, rdi
a_133ca1:
    .byte 0x0f, 0x84
    .long a_133ec5 - . - 4
a_133ca7:
    push r15
a_133ca9:
    push r14
a_133cab:
    push r13
a_133cad:
    push r12
a_133caf:
    push rbp
a_133cb0:
    push rbx
a_133cb1:
    sub rsp, 0x108
a_133cb8:
    mov r12, qword ptr [rdi + 0x68]
a_133cbc:
    mov rbx, rdi
a_133cbf:
    test r12, r12
a_133cc2:
    .byte 0x74
    .byte (a_133cca - . - 1) & 0xff
a_133cc4:
    cmp dword ptr [rdi + 0x14], 2
a_133cc8:
    .byte 0x74
    .byte (a_133cd6 - . - 1) & 0xff
a_133cca:
    mov dword ptr [rbx + 0x1c], 0x18
a_133cd1:
    .byte 0xe9
    .long a_133e9f - . - 4
a_133cd6:
    cmp dword ptr [r12 + 0x64], 0
a_133cdc:
    .byte 0x74
    .byte (a_133cf6 - . - 1) & 0xff
a_133cde:
    mov eax, 0xfffffffe
a_133ce3:
    cmp qword ptr [r12 + 8], rax
a_133ce8:
    .byte 0x76
    .byte (a_133d16 - . - 1) & 0xff
a_133cea:
    mov dword ptr [rbx + 0x1c], 2
a_133cf1:
    .byte 0xe9
    .long a_133e9f - . - 4
a_133cf6:
    cmp dword ptr [rdi + 0x10], 0xffff
a_133cfd:
    .byte 0x77
    .byte (a_133cea - . - 1) & 0xff
a_133cff:
    mov rax, qword ptr [r12 + 8]
a_133d04:
    mov rdx, qword ptr [rdi]
a_133d07:
    lea rdx, [rdx + rax + 0x16]
a_133d0c:
    mov eax, 0xffffffff
a_133d11:
    cmp rdx, rax
a_133d14:
    .byte 0xeb
    .byte (a_133ce8 - . - 1) & 0xff
a_133d16:
    cmp dword ptr [rbx + 0x10], 0
a_133d1a:
    .byte 0x74
    .byte (a_133d4f - . - 1) & 0xff
a_133d1c:
    mov r13, qword ptr [rbx]
a_133d1f:
    mov rbp, qword ptr [r12 + 8]
a_133d24:
    mov rdi, qword ptr [rbx + 0x60]
a_133d28:
    mov rdx, qword ptr [r12]
a_133d2c:
    mov qword ptr [rbx + 8], r13
a_133d30:
    mov rcx, rbp
a_133d33:
    mov rsi, r13
a_133d36:
    call qword ptr [rbx + 0x50]
a_133d39:
    cmp rax, rbp
a_133d3c:
    .byte 0x74
    .byte (a_133d4a - . - 1) & 0xff
a_133d3e:
    mov dword ptr [rbx + 0x1c], 0x13
a_133d45:
    .byte 0xe9
    .long a_133e9f - . - 4
a_133d4a:
    add qword ptr [rbx], rbp
a_133d4d:
    .byte 0xeb
    .byte (a_133d54 - . - 1) & 0xff
a_133d4f:
    xor ebp, ebp
a_133d51:
    xor r13d, r13d
a_133d54:
    cmp dword ptr [r12 + 0x64], 0
a_133d5a:
    mov r14, rsp
a_133d5d:
    mov rax, qword ptr [rip + d_18a650]
a_133d64:
    .byte 0x0f, 0x84
    .long a_133e1e - . - 4
a_133d6a:
    xor esi, esi
a_133d6c:
    mov edx, 0x100
a_133d71:
    mov rdi, r14
a_133d74:
    mov r15, qword ptr [rbx]
a_133d77:
    call rax
a_133d79:
    movabs rax, 0x2c06064b50
a_133d83:
    mov dword ptr [rsp + 0x1c], 0
a_133d8b:
    mov qword ptr [rsp], rax
a_133d8f:
    mov eax, 0x16818f
a_133d94:
    shl rax, 0x21
a_133d98:
    mov dword ptr [rsp + 0x24], 0
a_133da0:
    mov qword ptr [rsp + 8], rax
a_133da5:
    mov eax, dword ptr [rbx + 0x10]
a_133da8:
    mov qword ptr [rsp + 0x28], rbp
a_133dad:
    mov rdi, qword ptr [rbx + 0x60]
a_133db1:
    mov qword ptr [rsp + 0x30], r13
a_133db6:
    mov rsi, qword ptr [rbx]
a_133db9:
    mov ecx, 0x38
a_133dbe:
    mov dword ptr [rsp + 0x18], eax
a_133dc2:
    mov rdx, r14
a_133dc5:
    mov dword ptr [rsp + 0x20], eax
a_133dc9:
    call qword ptr [rbx + 0x50]
a_133dcc:
    cmp rax, 0x38
a_133dd0:
    .byte 0x0f, 0x85
    .long a_133d3e - . - 4
a_133dd6:
    add qword ptr [rbx], 0x38
a_133dda:
    xor esi, esi
a_133ddc:
    mov edx, 0x100
a_133de1:
    mov rdi, r14
a_133de4:
    call qword ptr [rip + d_18a650]
a_133dea:
    mov dword ptr [rsp], 0x7064b50
a_133df1:
    mov rdi, qword ptr [rbx + 0x60]
a_133df5:
    mov qword ptr [rsp + 8], r15
a_133dfa:
    mov rsi, qword ptr [rbx]
a_133dfd:
    mov dword ptr [rsp + 0x10], 1
a_133e05:
    mov ecx, 0x14
a_133e0a:
    mov rdx, r14
a_133e0d:
    call qword ptr [rbx + 0x50]
a_133e10:
    cmp rax, 0x14
a_133e14:
    .byte 0x0f, 0x85
    .long a_133d3e - . - 4
a_133e1a:
    add qword ptr [rbx], 0x14
a_133e1e:
    xor esi, esi
a_133e20:
    mov edx, 0x100
a_133e25:
    mov rdi, r14
a_133e28:
    call qword ptr [rip + d_18a650]
a_133e2e:
    mov eax, dword ptr [rbx + 0x10]
a_133e31:
    mov edx, 0xffff
a_133e36:
    mov dword ptr [rsp], 0x6054b50
a_133e3d:
    mov rdi, qword ptr [rbx + 0x60]
a_133e41:
    mov rsi, qword ptr [rbx]
a_133e44:
    mov ecx, 0x16
a_133e49:
    cmp eax, edx
a_133e4b:
    cmova eax, edx
a_133e4e:
    mov rdx, r14
a_133e51:
    mov word ptr [rsp + 8], ax
a_133e56:
    mov word ptr [rsp + 0xa], ax
a_133e5b:
    mov eax, 0xffffffff
a_133e60:
    cmp rbp, rax
a_133e63:
    cmova rbp, rax
a_133e67:
    cmp r13, rax
a_133e6a:
    cmova r13, rax
a_133e6e:
    mov dword ptr [rsp + 0xc], ebp
a_133e72:
    mov dword ptr [rsp + 0x10], r13d
a_133e77:
    call qword ptr [rbx + 0x50]
a_133e7a:
    cmp rax, 0x16
a_133e7e:
    .byte 0x0f, 0x85
    .long a_133d3e - . - 4
a_133e84:
    mov rdi, qword ptr [r12 + 0x70]
a_133e89:
    test rdi, rdi
a_133e8c:
    .byte 0x74
    .byte (a_133ea3 - . - 1) & 0xff
a_133e8e:
    call qword ptr [rip + d_18a548]
a_133e94:
    inc eax
a_133e96:
    .byte 0x75
    .byte (a_133ea3 - . - 1) & 0xff
a_133e98:
    mov dword ptr [rbx + 0x1c], 0x15
a_133e9f:
    xor eax, eax
a_133ea1:
    .byte 0xeb
    .byte (a_133eb3 - . - 1) & 0xff
a_133ea3:
    add qword ptr [rbx], 0x16
a_133ea7:
    mov dword ptr [rbx + 0x14], 3
a_133eae:
    mov eax, 1
a_133eb3:
    add rsp, 0x108
a_133eba:
    pop rbx
a_133ebb:
    pop rbp
a_133ebc:
    pop r12
a_133ebe:
    pop r13
a_133ec0:
    pop r14
a_133ec2:
    pop r15
a_133ec4:
    ret
a_133ec5:
    ret
