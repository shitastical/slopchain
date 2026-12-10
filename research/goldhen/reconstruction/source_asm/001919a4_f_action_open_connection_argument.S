/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1919a4, "ax"
    .globl f_action_open_connection_argument
f_action_open_connection_argument:
a_1919a4:
    endbr64
a_1919a8:
    push r15
a_1919aa:
    push r14
a_1919ac:
    push r13
a_1919ae:
    push r12
a_1919b0:
    push rbp
a_1919b1:
    push rbx
a_1919b2:
    sub rsp, 0x498
a_1919b9:
    mov rdx, qword ptr [rdi + 0x538]
a_1919c0:
    mov r12, rdi
a_1919c3:
    test rdx, rdx
a_1919c6:
    .byte 0x74
    .byte (a_191a3c - . - 1) & 0xff
a_1919c8:
    lea rbx, [rsp + 0x90]
a_1919d0:
    mov rsi, rdi
a_1919d3:
    mov rdi, rbx
a_1919d6:
    call a_18e614
a_1919db:
    test eax, eax
a_1919dd:
    .byte 0x74
    .byte (a_191a24 - . - 1) & 0xff
a_1919df:
    lea rax, [rip + 0x2556]
a_1919e6:
    lea rbp, [rip + d_1933e4]
a_1919ed:
    mov rbx, qword ptr [rax]
a_1919f0:
    lea rax, [rip + 0x2665]
a_1919f7:
    mov rdi, rbp
a_1919fa:
    call qword ptr [rax]
a_1919fc:
    mov edi, dword ptr [r12 + 8]
a_191a01:
    mov ecx, 0x20000
a_191a06:
    mov rdx, rax
a_191a09:
    mov rsi, rbp
a_191a0c:
    call rbx
a_191a0e:
    add rsp, 0x498
a_191a15:
    pop rbx
a_191a16:
    pop rbp
a_191a17:
    pop r12
a_191a19:
    pop r13
a_191a1b:
    pop r14
a_191a1d:
    pop r15
a_191a1f:
    ret
    .byte 0x0f, 0x1f, 0x40, 0x00
a_191a24:
    lea rsi, [rsp + 0x10]
a_191a29:
    mov rdi, rbx
a_191a2c:
    call a_18c8c0
a_191a31:
    test eax, eax
a_191a33:
    .byte 0x78
    .byte (a_1919df - . - 1) & 0xff
a_191a35:
    mov rdi, rbx
a_191a38:
    .byte 0xeb
    .byte (a_191a43 - . - 1) & 0xff
    .byte 0x66, 0x90
a_191a3c:
    lea rdi, [rdi + 0x540]
a_191a43:
    lea rax, [rip + 0x259a]
a_191a4a:
    call qword ptr [rax]
a_191a4c:
    mov r14, rax
a_191a4f:
    lea rax, [rip + 0x24e6]
a_191a56:
    test r14, r14
a_191a59:
    mov rbx, qword ptr [rax]
a_191a5c:
    .byte 0x0f, 0x84
    .long a_191dac - . - 4
a_191a62:
    lea rax, [rip + 0x25f3]
a_191a69:
    lea rbp, [rip + d_1936ec]
a_191a70:
    mov rdi, rbp
a_191a73:
    call qword ptr [rax]
a_191a75:
    mov edi, dword ptr [r12 + 8]
a_191a7a:
    mov ecx, 0x20000
a_191a7f:
    mov rdx, rax
a_191a82:
    mov rsi, rbp
a_191a85:
    call rbx
a_191a87:
    mov rdi, r12
a_191a8a:
    call a_18eca4
a_191a8f:
    test eax, eax
a_191a91:
    .byte 0x0f, 0x88
    .long a_191d94 - . - 4
a_191a97:
    lea rax, [rip + 0x2436]
a_191a9e:
    xor edi, edi
a_191aa0:
    call qword ptr [rax]
a_191aa2:
    test rax, rax
a_191aa5:
    mov rbp, rax
a_191aa8:
    .byte 0x0f, 0x84
    .long a_191b6c - . - 4
a_191aae:
    mov dword ptr [rsp + 4], 0
a_191ab6:
    mov r13d, 8
a_191abc:
    .byte 0x0f, 0x1f, 0x84, 0x00, 0x00, 0x00, 0x00, 0x00
a_191ac4:
    lea rax, [rip + 0x2421]
a_191acb:
    mov rdi, r14
a_191ace:
    call qword ptr [rax]
a_191ad0:
    test rax, rax
a_191ad3:
    .byte 0x0f, 0x84
    .long a_191c94 - . - 4
a_191ad9:
    lea rbx, [rip + 0x250c]
a_191ae0:
    lea r15, [rax + 8]
a_191ae4:
    lea rsi, [rip + d_193cb9]
a_191aeb:
    mov rdi, r15
a_191aee:
    call qword ptr [rbx]
a_191af0:
    test eax, eax
a_191af2:
    .byte 0x74
    .byte (a_191ac4 - . - 1) & 0xff
a_191af4:
    lea rsi, [rip + d_193cb8]
a_191afb:
    mov rdi, r15
a_191afe:
    call qword ptr [rbx]
a_191b00:
    test eax, eax
a_191b02:
    .byte 0x74
    .byte (a_191ac4 - . - 1) & 0xff
a_191b04:
    lea rax, [rip + 0x23c9]
a_191b0b:
    mov rdi, r15
a_191b0e:
    mov rbx, qword ptr [rax]
a_191b11:
    lea rax, [rip + 0x2544]
a_191b18:
    call qword ptr [rax]
a_191b1a:
    lea rdi, [rax + 3]
a_191b1e:
    call rbx
a_191b20:
    test rax, rax
a_191b23:
    mov rbx, rax
a_191b26:
    .byte 0x74
    .byte (a_191b74 - . - 1) & 0xff
a_191b28:
    lea rcx, [rip + 0x24dd]
a_191b2f:
    mov rdi, rax
a_191b32:
    mov rdx, r15
a_191b35:
    lea rsi, [rip + d_19314b]
a_191b3c:
    xor eax, eax
a_191b3e:
    call qword ptr [rcx]
a_191b40:
    lea rax, [rip + 0x244d]
a_191b47:
    mov rdi, rbp
a_191b4a:
    inc dword ptr [rsp + 4]
a_191b4e:
    mov rsi, r13
a_191b51:
    call qword ptr [rax]
a_191b53:
    mov rbp, rax
a_191b56:
    lea rax, [r13 + 8]
a_191b5a:
    test rbp, rbp
a_191b5d:
    .byte 0x74
    .byte (a_191b74 - . - 1) & 0xff
a_191b5f:
    mov qword ptr [rbp + r13 - 8], rbx
a_191b64:
    mov r13, rax
a_191b67:
    .byte 0xe9
    .long a_191ac4 - . - 4
a_191b6c:
    mov dword ptr [rsp + 4], 0
a_191b74:
    mov ecx, dword ptr [r12 + 0x34]
a_191b79:
    test ecx, ecx
a_191b7b:
    .byte 0x74
    .byte (a_191ba3 - . - 1) & 0xff
a_191b7d:
    lea rbx, [rip + 0x2440]
a_191b84:
    mov edi, dword ptr [r12 + 0xc]
a_191b89:
    call qword ptr [rbx]
a_191b8b:
    cmp dword ptr [r12 + 0x34], 2
a_191b91:
    .byte 0x75
    .byte (a_191b9a - . - 1) & 0xff
a_191b93:
    mov edi, dword ptr [r12 + 0x10]
a_191b98:
    call qword ptr [rbx]
a_191b9a:
    mov dword ptr [r12 + 0x34], 0
a_191ba3:
    lea rax, [rip + 0x2392]
a_191baa:
    lea r13, [rip + d_1934e4]
a_191bb1:
    mov rdi, r13
a_191bb4:
    mov rbx, qword ptr [rax]
a_191bb7:
    lea rax, [rip + 0x249e]
a_191bbe:
    call qword ptr [rax]
a_191bc0:
    mov edi, dword ptr [r12 + 8]
a_191bc5:
    mov ecx, 0x20000
a_191bca:
    mov rdx, rax
a_191bcd:
    mov rsi, r13
a_191bd0:
    call rbx
a_191bd2:
    mov esi, dword ptr [rsp + 4]
a_191bd6:
    test esi, esi
a_191bd8:
    .byte 0x0f, 0x84
    .long a_191df4 - . - 4
a_191bde:
    mov eax, dword ptr [rsp + 4]
a_191be2:
    cmp eax, 8
a_191be5:
    .byte 0x0f, 0x8e
    .long a_191e00 - . - 4
a_191beb:
    lea r12, [rip + 0x24aa]
a_191bf2:
    lea ebx, [rax - 9]
a_191bf5:
    and ebx, 0xfffffff8
a_191bf8:
    lea r13, [rbp + 0x48]
a_191bfc:
    add ebx, 8
a_191bff:
    xor r15d, r15d
a_191c02:
    mov rdi, qword ptr [r13 - 0x48]
a_191c06:
    prefetcht0 byte ptr [r13]
a_191c0b:
    call qword ptr [r12]
a_191c0f:
    mov rdi, qword ptr [r13 - 0x40]
a_191c13:
    add r15d, 8
a_191c17:
    call qword ptr [r12]
a_191c1b:
    mov rdi, qword ptr [r13 - 0x38]
a_191c1f:
    add r13, 0x40
a_191c23:
    call qword ptr [r12]
a_191c27:
    mov rdi, qword ptr [r13 - 0x70]
a_191c2b:
    call qword ptr [r12]
a_191c2f:
    mov rdi, qword ptr [r13 - 0x68]
a_191c33:
    call qword ptr [r12]
a_191c37:
    mov rdi, qword ptr [r13 - 0x60]
a_191c3b:
    call qword ptr [r12]
a_191c3f:
    mov rdi, qword ptr [r13 - 0x58]
a_191c43:
    call qword ptr [r12]
a_191c47:
    mov rdi, qword ptr [r13 - 0x50]
a_191c4b:
    call qword ptr [r12]
a_191c4f:
    cmp r15d, ebx
a_191c52:
    .byte 0x75
    .byte (a_191c02 - . - 1) & 0xff
a_191c54:
    mov r13d, dword ptr [rsp + 4]
a_191c59:
    movsxd rbx, ebx
a_191c5c:
    .byte 0x0f, 0x1f, 0x84, 0x00, 0x00, 0x00, 0x00, 0x00
a_191c64:
    mov rdi, qword ptr [rbp + rbx*8]
a_191c69:
    inc rbx
a_191c6c:
    call qword ptr [r12]
a_191c70:
    cmp r13d, ebx
a_191c73:
    .byte 0x7f
    .byte (a_191c64 - . - 1) & 0xff
a_191c75:
    mov rdi, rbp
a_191c78:
    call qword ptr [r12]
a_191c7c:
    lea rax, [rip + 0x2401]
a_191c83:
    mov rdi, r14
a_191c86:
    call qword ptr [rax]
a_191c88:
    .byte 0xe9
    .long a_191a0e - . - 4
    .byte 0x0f, 0x1f, 0x80, 0x00, 0x00, 0x00, 0x00
a_191c94:
    movsxd rsi, dword ptr [rsp + 4]
a_191c99:
    mov rdi, rbp
a_191c9c:
    mov rbx, rsi
a_191c9f:
    call a_1918c4
a_191ca4:
    test ebx, ebx
a_191ca6:
    mov eax, ebx
a_191ca8:
    .byte 0x0f, 0x84
    .long a_191db8 - . - 4
a_191cae:
    dec eax
a_191cb0:
    mov qword ptr [rsp + 8], rbp
a_191cb5:
    mov r13, rbp
a_191cb8:
    lea rbx, [rbp + rax*8 + 8]
a_191cbd:
    .byte 0xeb
    .byte (a_191ce1 - . - 1) & 0xff
    .byte 0x0f, 0x1f, 0x44, 0x00, 0x00
a_191cc4:
    call rax
a_191cc6:
    add r13, 8
a_191cca:
    mov edi, dword ptr [r12 + 0x10]
a_191ccf:
    mov rdx, rax
a_191cd2:
    mov ecx, 0x20000
a_191cd7:
    mov rsi, r15
a_191cda:
    call rbp
a_191cdc:
    cmp r13, rbx
a_191cdf:
    .byte 0x74
    .byte (a_191d21 - . - 1) & 0xff
a_191ce1:
    lea rax, [rip + 0x2254]
a_191ce8:
    mov r15, qword ptr [r13]
a_191cec:
    cmp dword ptr [r12 + 0x34], 1
a_191cf2:
    mov rbp, qword ptr [rax]
a_191cf5:
    lea rax, [rip + 0x2360]
a_191cfc:
    mov rdi, r15
a_191cff:
    mov rax, qword ptr [rax]
a_191d02:
    .byte 0x75
    .byte (a_191cc4 - . - 1) & 0xff
a_191d04:
    call rax
a_191d06:
    add r13, 8
a_191d0a:
    mov edi, dword ptr [r12 + 0xc]
a_191d0f:
    mov rdx, rax
a_191d12:
    mov ecx, 0x20000
a_191d17:
    mov rsi, r15
a_191d1a:
    call rbp
a_191d1c:
    cmp r13, rbx
a_191d1f:
    .byte 0x75
    .byte (a_191ce1 - . - 1) & 0xff
a_191d21:
    lea rax, [rip + 0x2214]
a_191d28:
    lea r13, [rip + d_1936a4]
a_191d2f:
    mov rdi, r13
a_191d32:
    mov rbp, qword ptr [rsp + 8]
a_191d37:
    mov rbx, qword ptr [rax]
a_191d3a:
    lea rax, [rip + 0x231b]
a_191d41:
    call qword ptr [rax]
a_191d43:
    mov edi, dword ptr [r12 + 8]
a_191d48:
    mov ecx, 0x20000
a_191d4d:
    mov rdx, rax
a_191d50:
    mov rsi, r13
a_191d53:
    call rbx
a_191d55:
    mov eax, dword ptr [r12 + 0x34]
a_191d5a:
    test eax, eax
a_191d5c:
    .byte 0x0f, 0x84
    .long a_191bde - . - 4
a_191d62:
    lea rbx, [rip + 0x225b]
a_191d69:
    mov edi, dword ptr [r12 + 0xc]
a_191d6e:
    call qword ptr [rbx]
a_191d70:
    cmp dword ptr [r12 + 0x34], 2
a_191d76:
    .byte 0x75
    .byte (a_191d7f - . - 1) & 0xff
a_191d78:
    mov edi, dword ptr [r12 + 0x10]
a_191d7d:
    call qword ptr [rbx]
a_191d7f:
    mov dword ptr [r12 + 0x34], 0
a_191d88:
    .byte 0xe9
    .long a_191bd2 - . - 4
    .byte 0x0f, 0x1f, 0x80, 0x00, 0x00, 0x00, 0x00
a_191d94:
    lea rax, [rip + 0x21a1]
a_191d9b:
    lea rbp, [rip + d_19367c]
a_191da2:
    mov rbx, qword ptr [rax]
a_191da5:
    .byte 0xe9
    .long a_1919f0 - . - 4
    .byte 0x66, 0x90
a_191dac:
    lea rbp, [rip + d_193794]
a_191db3:
    .byte 0xe9
    .long a_1919f0 - . - 4
a_191db8:
    lea rax, [rip + 0x217d]
a_191dbf:
    lea r13, [rip + d_1936a4]
a_191dc6:
    mov rdi, r13
a_191dc9:
    mov rbx, qword ptr [rax]
a_191dcc:
    lea rax, [rip + 0x2289]
a_191dd3:
    call qword ptr [rax]
a_191dd5:
    mov edi, dword ptr [r12 + 8]
a_191dda:
    mov ecx, 0x20000
a_191ddf:
    mov rdx, rax
a_191de2:
    mov rsi, r13
a_191de5:
    call rbx
a_191de7:
    mov edx, dword ptr [r12 + 0x34]
a_191dec:
    test edx, edx
a_191dee:
    .byte 0x0f, 0x85
    .long a_191d62 - . - 4
a_191df4:
    lea r12, [rip + 0x22a1]
a_191dfb:
    .byte 0xe9
    .long a_191c75 - . - 4
a_191e00:
    lea r12, [rip + 0x2295]
a_191e07:
    xor ebx, ebx
a_191e09:
    .byte 0xe9
    .long a_191c54 - . - 4
