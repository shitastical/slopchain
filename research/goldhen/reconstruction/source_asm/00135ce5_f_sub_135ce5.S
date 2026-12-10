/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_135ce5, "ax"
    .globl f_sub_135ce5
f_sub_135ce5:
a_135ce5:
    push r15
a_135ce7:
    push r14
a_135ce9:
    push r13
a_135ceb:
    push r12
a_135ced:
    push rbp
a_135cee:
    push rbx
a_135cef:
    sub rsp, 0x4a8
a_135cf6:
    or r12d, 0xffffffff
a_135cfa:
    test rdi, rdi
a_135cfd:
    mov word ptr [rsp + 0x1c], 0
a_135d04:
    mov word ptr [rsp + 0x1e], 0
a_135d0b:
    .byte 0x0f, 0x84
    .long a_1360eb - . - 4
a_135d11:
    mov rax, qword ptr [rdi]
a_135d14:
    test rsi, rsi
a_135d17:
    mov rbx, rdi
a_135d1a:
    mov r13, rsi
a_135d1d:
    mov qword ptr [rsp + 0x20], rax
a_135d22:
    .byte 0x0f, 0x84
    .long a_135e46 - . - 4
a_135d28:
    mov r14d, edx
a_135d2b:
    mov rdi, rsi
a_135d2e:
    call qword ptr [rip + d_18a628]
a_135d34:
    test rax, rax
a_135d37:
    mov rbp, rax
a_135d3a:
    .byte 0x0f, 0x84
    .long a_135e46 - . - 4
a_135d40:
    mov rdi, qword ptr [rbx + 0x80]
a_135d47:
    test rdi, rdi
a_135d4a:
    .byte 0x74
    .byte (a_135d5d - . - 1) & 0xff
a_135d4c:
    call qword ptr [rip + d_18a690]
a_135d52:
    mov qword ptr [rbx + 0x80], 0
a_135d5d:
    cmp dword ptr [rbx + 0x14], 1
a_135d61:
    .byte 0x0f, 0x85
    .long a_135e25 - . - 4
a_135d67:
    mov rsi, rbp
a_135d6a:
    mov rdi, r13
a_135d6d:
    call a_12bf13
a_135d72:
    test rax, rax
a_135d75:
    mov qword ptr [rbx + 0x80], rax
a_135d7c:
    mov rsi, rax
a_135d7f:
    .byte 0x0f, 0x84
    .long a_135e46 - . - 4
a_135d85:
    mov ecx, r14d
a_135d88:
    xor edx, edx
a_135d8a:
    shl ecx, 8
a_135d8d:
    mov rdi, rbx
a_135d90:
    call a_1315c9
a_135d95:
    mov esi, eax
a_135d97:
    cdqe
a_135d99:
    test rax, rax
a_135d9c:
    mov qword ptr [rbx + 0x78], rax
a_135da0:
    .byte 0x79
    .byte (a_135dad - . - 1) & 0xff
a_135da2:
    mov r12d, 0xfffffffd
a_135da8:
    .byte 0xe9
    .long a_13605a - . - 4
a_135dad:
    lea rdx, [rsp + 0x48]
a_135db2:
    mov rdi, rbx
a_135db5:
    call a_134588
a_135dba:
    test eax, eax
a_135dbc:
    .byte 0x74
    .byte (a_135da2 - . - 1) & 0xff
a_135dbe:
    mov rax, qword ptr [rsp + 0x68]
a_135dc3:
    mov qword ptr [rbx + 0x90], rax
a_135dca:
    mov rax, qword ptr [rsp + 0x70]
a_135dcf:
    mov qword ptr [rbx + 0x88], rax
a_135dd6:
    mov eax, dword ptr [rsp + 0x60]
a_135dda:
    mov dword ptr [rbx + 0x98], eax
a_135de0:
    mov rax, qword ptr [rsp + 0x50]
a_135de5:
    mov qword ptr [rbx + 0xa0], rax
a_135dec:
    mov rax, qword ptr [rsp + 0x80]
a_135df4:
    mov qword ptr [rbx + 0xc8], rax
a_135dfb:
    mov ax, word ptr [rsp + 0x5e]
a_135e00:
    mov word ptr [rbx + 0xd0], ax
a_135e07:
    mov eax, dword ptr [rsp + 0x7c]
a_135e0b:
    mov dword ptr [rbx + 0x4e068], eax
a_135e11:
    mov rax, qword ptr [rsp + 0x498]
a_135e19:
    mov qword ptr [rbx + 0x4e070], rax
a_135e20:
    .byte 0xe9
    .long a_13604c - . - 4
a_135e25:
    lea rdi, [rbp + 1]
a_135e29:
    mov esi, 1
a_135e2e:
    call qword ptr [rip + d_18a688]
a_135e34:
    xor edx, edx
a_135e36:
    test rax, rax
a_135e39:
    .byte 0x75
    .byte (a_135e65 - . - 1) & 0xff
a_135e3b:
    mov qword ptr [rbx + 0x80], 0
a_135e46:
    mov r12d, 0xfffffffe
a_135e4c:
    .byte 0xe9
    .long a_1360eb - . - 4
a_135e51:
    cmp cl, 0x5c
a_135e54:
    .byte 0x0f, 0x84
    .long a_1360e4 - . - 4
a_135e5a:
    mov byte ptr [rax + rdx], cl
a_135e5d:
    inc rdx
a_135e60:
    cmp rbp, rdx
a_135e63:
    .byte 0x74
    .byte (a_135e6e - . - 1) & 0xff
a_135e65:
    mov cl, byte ptr [r13 + rdx]
a_135e6a:
    test cl, cl
a_135e6c:
    .byte 0x75
    .byte (a_135e51 - . - 1) & 0xff
a_135e6e:
    mov qword ptr [rbx + 0x80], rax
a_135e75:
    mov eax, dword ptr [rbx + 0x10]
a_135e78:
    mov r13d, dword ptr [rbx + 0x70]
a_135e7c:
    mov qword ptr [rbx + 0x90], 0
a_135e87:
    mov qword ptr [rbx + 0x88], 0
a_135e92:
    mov dword ptr [rbx + 0x98], 0
a_135e9c:
    lea r14, [rbx + 0xa8]
a_135ea3:
    mov qword ptr [rbx + 0x78], rax
a_135ea7:
    mov rax, qword ptr [rbx]
a_135eaa:
    and r13d, 0xf
a_135eae:
    mov edx, 0x1e
a_135eb3:
    xor esi, esi
a_135eb5:
    mov rdi, r14
a_135eb8:
    mov qword ptr [rbx + 0xa0], rax
a_135ebf:
    mov qword ptr [rbx + 0xc8], rax
a_135ec6:
    call qword ptr [rip + d_18a650]
a_135ecc:
    xor eax, eax
a_135ece:
    test r13d, r13d
a_135ed1:
    setne al
a_135ed4:
    mov dword ptr [rbx + 0x4e068], 0
a_135ede:
    shl eax, 3
a_135ee1:
    mov rdi, rbx
a_135ee4:
    mov word ptr [rbx + 0xd0], ax
a_135eeb:
    call a_12be06
a_135ef0:
    cmp qword ptr [rbx + 0x68], 0
a_135ef5:
    mov r15d, eax
a_135ef8:
    .byte 0x0f, 0x84
    .long a_1360d9 - . - 4
a_135efe:
    cmp dword ptr [rbx + 0x14], 2
a_135f02:
    .byte 0x0f, 0x85
    .long a_1360d9 - . - 4
a_135f08:
    test byte ptr [rbx + 0x71], 4
a_135f0c:
    mov r12d, 0xfffffffb
a_135f12:
    .byte 0x0f, 0x85
    .long a_13605a - . - 4
a_135f18:
    mov rsi, qword ptr [rbx + 0xa0]
a_135f1f:
    mov edx, r15d
a_135f22:
    mov rdi, rbx
a_135f25:
    call a_12be1d
a_135f2a:
    test eax, eax
a_135f2c:
    .byte 0x0f, 0x84
    .long a_136054 - . - 4
a_135f32:
    add qword ptr [rsp + 0x20], r15
a_135f37:
    xor edi, edi
a_135f39:
    call qword ptr [rip + d_18a508]
a_135f3f:
    lea rdx, [rsp + 0x1e]
a_135f44:
    lea rsi, [rsp + 0x1c]
a_135f49:
    mov qword ptr [rbx + 0x4e070], rax
a_135f50:
    mov rdi, rax
a_135f53:
    call a_12ce37
a_135f58:
    mov eax, 0xfffffffe
a_135f5d:
    cmp qword ptr [rsp + 0x20], rax
a_135f62:
    lea rcx, [rsp + 0x20]
a_135f67:
    mov eax, 0
a_135f6c:
    cmovbe rcx, rax
a_135f70:
    lea rax, [rsp + 0x2c]
a_135f75:
    xor edx, edx
a_135f77:
    xor esi, esi
a_135f79:
    mov rdi, rax
a_135f7c:
    mov qword ptr [rsp + 8], rax
a_135f81:
    call a_12bdb6
a_135f86:
    xor r9d, r9d
a_135f89:
    xor r8d, r8d
a_135f8c:
    mov r12d, eax
a_135f8f:
    movzx eax, word ptr [rsp + 0x1e]
a_135f94:
    xor ecx, ecx
a_135f96:
    movzx edx, r12w
a_135f9a:
    movzx esi, bp
a_135f9d:
    mov rdi, r14
a_135fa0:
    push rax
a_135fa1:
    movzx eax, word ptr [rsp + 0x24]
a_135fa6:
    push rax
a_135fa7:
    movzx eax, word ptr [rbx + 0xd0]
a_135fae:
    push 0x808
a_135fb3:
    push rax
a_135fb4:
    call a_12c0a8
a_135fb9:
    add rsp, 0x20
a_135fbd:
    test eax, eax
a_135fbf:
    .byte 0x0f, 0x84
    .long a_136054 - . - 4
a_135fc5:
    mov rsi, qword ptr [rbx + 0xa0]
a_135fcc:
    mov ecx, 0x1e
a_135fd1:
    mov rdi, qword ptr [rbx + 0x60]
a_135fd5:
    mov rdx, r14
a_135fd8:
    add rsi, r15
a_135fdb:
    mov qword ptr [rbx + 0xc8], rsi
a_135fe2:
    call qword ptr [rbx + 0x50]
a_135fe5:
    cmp rax, 0x1e
a_135fe9:
    .byte 0x75
    .byte (a_136054 - . - 1) & 0xff
a_135feb:
    mov rax, qword ptr [rbx + 0xa0]
a_135ff2:
    mov rcx, rbp
a_135ff5:
    mov rdx, qword ptr [rbx + 0x80]
a_135ffc:
    mov rdi, qword ptr [rbx + 0x60]
a_136000:
    lea rsi, [r15 + rax + 0x1e]
a_136005:
    mov qword ptr [rbx + 0xa0], rsi
a_13600c:
    call qword ptr [rbx + 0x50]
a_13600f:
    cmp rax, rbp
a_136012:
    .byte 0x75
    .byte (a_13607d - . - 1) & 0xff
a_136014:
    mov rsi, qword ptr [rbx + 0xa0]
a_13601b:
    mov rcx, r12
a_13601e:
    mov rdi, qword ptr [rbx + 0x60]
a_136022:
    mov rdx, qword ptr [rsp + 8]
a_136027:
    add rsi, rbp
a_13602a:
    mov qword ptr [rbx + 0xa0], rsi
a_136031:
    call qword ptr [rbx + 0x50]
a_136034:
    cmp r12, rax
a_136037:
    .byte 0x75
    .byte (a_13607d - . - 1) & 0xff
a_136039:
    add r12, qword ptr [rbx + 0xa0]
a_136040:
    test r13d, r13d
a_136043:
    mov qword ptr [rbx + 0xa0], r12
a_13604a:
    .byte 0x75
    .byte (a_136085 - . - 1) & 0xff
a_13604c:
    xor r12d, r12d
a_13604f:
    .byte 0xe9
    .long a_1360eb - . - 4
a_136054:
    mov r12d, 0xfffffff9
a_13605a:
    mov rdi, qword ptr [rbx + 0x80]
a_136061:
    test rdi, rdi
a_136064:
    .byte 0x0f, 0x84
    .long a_1360eb - . - 4
a_13606a:
    call qword ptr [rip + d_18a690]
a_136070:
    mov qword ptr [rbx + 0x80], 0
a_13607b:
    .byte 0xeb
    .byte (a_1360eb - . - 1) & 0xff
a_13607d:
    mov r12d, 0xfffffff8
a_136083:
    .byte 0xeb
    .byte (a_13605a - . - 1) & 0xff
a_136085:
    mov qword ptr [rbx + 0xe0], r12
a_13608c:
    xor edx, edx
a_13608e:
    mov qword ptr [rbx + 0xd8], rbx
a_136095:
    mov esi, 0xfffffff1
a_13609a:
    mov qword ptr [rbx + 0xe8], 0
a_1360a5:
    mov edi, r13d
a_1360a8:
    mov r12d, 0xfffffff7
a_1360ae:
    call a_12e7eb
a_1360b3:
    lea rdx, [rbx + 0xd8]
a_1360ba:
    lea rdi, [rbx + 0xf0]
a_1360c1:
    mov ecx, eax
a_1360c3:
    lea rsi, [rip + d_12bd75]
a_1360ca:
    call a_12e478
a_1360cf:
    test eax, eax
a_1360d1:
    .byte 0x0f, 0x84
    .long a_13604c - . - 4
a_1360d7:
    .byte 0xeb
    .byte (a_13605a - . - 1) & 0xff
a_1360d9:
    mov r12d, 0xfffffffc
a_1360df:
    .byte 0xe9
    .long a_13605a - . - 4
a_1360e4:
    mov cl, 0x2f
a_1360e6:
    .byte 0xe9
    .long a_135e5a - . - 4
a_1360eb:
    add rsp, 0x4a8
a_1360f2:
    mov eax, r12d
a_1360f5:
    pop rbx
a_1360f6:
    pop rbp
a_1360f7:
    pop r12
a_1360f9:
    pop r13
a_1360fb:
    pop r14
a_1360fd:
    pop r15
a_1360ff:
    ret
