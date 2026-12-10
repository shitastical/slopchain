/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_190e74, "ax"
    .globl f_open_connection_closing_action_190e74
f_open_connection_closing_action_190e74:
    .globl a_190e74
a_190e74:
    push r15
a_190e76:
    push r14
a_190e78:
    push r13
a_190e7a:
    push r12
a_190e7c:
    push rbp
a_190e7d:
    push rbx
a_190e7e:
    mov rbx, rdi
a_190e81:
    sub rsp, 0x88
a_190e88:
    mov rax, qword ptr [rbx + 0xd40]
a_190e8f:
    mov rdi, rsi
a_190e92:
    cmp rax, -1
a_190e96:
    .byte 0x0f, 0x84
    .long a_19103c - . - 4
a_190e9c:
    cmp rax, 1
a_190ea0:
    sbb esi, esi
a_190ea2:
    and esi, 0x400
a_190ea8:
    add esi, 0x202
a_190eae:
    mov edx, dword ptr [rbx + 0xd4c]
a_190eb4:
    not edx
a_190eb6:
    and edx, 0x1ff
a_190ebc:
    call a_18c83c
a_190ec1:
    test eax, eax
a_190ec3:
    mov ebp, eax
a_190ec5:
    .byte 0x0f, 0x88
    .long a_19104c - . - 4
a_190ecb:
    cmp qword ptr [rbx + 0xd40], 0
a_190ed3:
    .byte 0x0f, 0x8f
    .long a_190fd4 - . - 4
a_190ed9:
    lea rax, [rip + 0x305c]
a_190ee0:
    lea r12, [rip + d_1936ec]
a_190ee7:
    mov rdi, r12
a_190eea:
    mov r13, qword ptr [rax]
a_190eed:
    lea rax, [rip + 0x3168]
a_190ef4:
    call qword ptr [rax]
a_190ef6:
    mov edi, dword ptr [rbx + 8]
a_190ef9:
    mov ecx, 0x20000
a_190efe:
    mov rdx, rax
a_190f01:
    mov rsi, r12
a_190f04:
    call r13
a_190f07:
    mov rdi, rbx
a_190f0a:
    call a_18eca4
a_190f0f:
    test eax, eax
a_190f11:
    .byte 0x0f, 0x88
    .long a_191154 - . - 4
a_190f17:
    lea rax, [rip + 0x2fb6]
a_190f1e:
    mov edi, 0x20000
a_190f23:
    cmp dword ptr [rbx + 0x34], 1
a_190f27:
    mov r12d, dword ptr [rbx + 0x10]
a_190f2b:
    cmove r12d, dword ptr [rbx + 0xc]
a_190f30:
    call qword ptr [rax]
a_190f32:
    test rax, rax
a_190f35:
    mov r15, rax
a_190f38:
    .byte 0x0f, 0x84
    .long a_1910a0 - . - 4
a_190f3e:
    lea r13, [rip + 0x30af]
a_190f45:
    .byte 0xeb
    .byte (a_190f62 - . - 1) & 0xff
    .byte 0x0f, 0x1f, 0x44, 0x00, 0x00
a_190f4c:
    movsxd rdx, r14d
a_190f4f:
    mov rsi, r15
a_190f52:
    mov edi, ebp
a_190f54:
    call a_18c830
a_190f59:
    cmp r14d, eax
a_190f5c:
    .byte 0x0f, 0x85
    .long a_191094 - . - 4
a_190f62:
    xor ecx, ecx
a_190f64:
    mov edx, 0x20000
a_190f69:
    mov rsi, r15
a_190f6c:
    mov edi, r12d
a_190f6f:
    call qword ptr [r13]
a_190f73:
    test eax, eax
a_190f75:
    mov r14d, eax
a_190f78:
    .byte 0x7f
    .byte (a_190f4c - . - 1) & 0xff
a_190f7a:
    lea rax, [rip + 0x311b]
a_190f81:
    mov rdi, r15
a_190f84:
    call qword ptr [rax]
a_190f86:
    mov edi, ebp
a_190f88:
    call a_18c848
a_190f8d:
    mov eax, dword ptr [rbx + 0x34]
a_190f90:
    test eax, eax
a_190f92:
    .byte 0x74
    .byte (a_190fb4 - . - 1) & 0xff
a_190f94:
    lea rbp, [rip + 0x3029]
a_190f9b:
    mov edi, dword ptr [rbx + 0xc]
a_190f9e:
    call qword ptr [rbp]
a_190fa1:
    cmp dword ptr [rbx + 0x34], 2
a_190fa5:
    .byte 0x75
    .byte (a_190fad - . - 1) & 0xff
a_190fa7:
    mov edi, dword ptr [rbx + 0x10]
a_190faa:
    call qword ptr [rbp]
a_190fad:
    mov dword ptr [rbx + 0x34], 0
a_190fb4:
    test r14d, r14d
a_190fb7:
    .byte 0x0f, 0x85
    .long a_19111c - . - 4
a_190fbd:
    lea rax, [rip + 0x2f78]
a_190fc4:
    lea rbp, [rip + d_1936a4]
a_190fcb:
    mov r12, qword ptr [rax]
a_190fce:
    .byte 0xe9
    .long a_19105d - . - 4
    .byte 0x90
a_190fd4:
    mov rsi, rsp
a_190fd7:
    mov edi, eax
a_190fd9:
    call a_18c8cc
a_190fde:
    test eax, eax
a_190fe0:
    .byte 0x78
    .byte (a_190ff4 - . - 1) & 0xff
a_190fe2:
    mov rdx, qword ptr [rbx + 0xd40]
a_190fe9:
    cmp rdx, qword ptr [rsp + 0x48]
a_190fee:
    .byte 0x0f, 0x8e
    .long a_1910e4 - . - 4
a_190ff4:
    mov edi, ebp
a_190ff6:
    lea rbp, [rip + d_1934e4]
a_190ffd:
    call a_18c848
a_191002:
    lea rax, [rip + 0x2f33]
a_191009:
    mov rdi, rbp
a_19100c:
    mov r12, qword ptr [rax]
a_19100f:
    lea rax, [rip + 0x3046]
a_191016:
    call qword ptr [rax]
a_191018:
    mov edi, dword ptr [rbx + 8]
a_19101b:
    mov rsi, rbp
a_19101e:
    mov rdx, rax
a_191021:
    mov ecx, 0x20000
a_191026:
    call r12
a_191029:
    add rsp, 0x88
a_191030:
    pop rbx
a_191031:
    pop rbp
a_191032:
    pop r12
a_191034:
    pop r13
a_191036:
    pop r14
a_191038:
    pop r15
a_19103a:
    ret
    .byte 0x90
a_19103c:
    mov esi, 0x20a
a_191041:
    .byte 0xe9
    .long a_190eae - . - 4
    .byte 0x66, 0x0f, 0x1f, 0x44, 0x00, 0x00
a_19104c:
    lea rax, [rip + 0x2ee9]
a_191053:
    lea rbp, [rip + d_1933e4]
a_19105a:
    mov r12, qword ptr [rax]
a_19105d:
    lea rax, [rip + 0x2ff8]
a_191064:
    mov rdi, rbp
a_191067:
    call qword ptr [rax]
a_191069:
    mov edi, dword ptr [rbx + 8]
a_19106c:
    add rsp, 0x88
a_191073:
    pop rbx
a_191074:
    mov rdx, rax
a_191077:
    mov rsi, rbp
a_19107a:
    pop rbp
a_19107b:
    mov rax, r12
a_19107e:
    pop r12
a_191080:
    pop r13
a_191082:
    mov ecx, 0x20000
a_191087:
    pop r14
a_191089:
    pop r15
a_19108b:
    jmp rax
    .byte 0x0f, 0x1f, 0x80, 0x00, 0x00, 0x00, 0x00
a_191094:
    lea rax, [rip + 0x3001]
a_19109b:
    mov rdi, r15
a_19109e:
    call qword ptr [rax]
a_1910a0:
    mov edi, ebp
a_1910a2:
    call a_18c848
a_1910a7:
    mov edx, dword ptr [rbx + 0x34]
a_1910aa:
    test edx, edx
a_1910ac:
    .byte 0x74
    .byte (a_1910ce - . - 1) & 0xff
a_1910ae:
    lea rbp, [rip + 0x2f0f]
a_1910b5:
    mov edi, dword ptr [rbx + 0xc]
a_1910b8:
    call qword ptr [rbp]
a_1910bb:
    cmp dword ptr [rbx + 0x34], 2
a_1910bf:
    .byte 0x75
    .byte (a_1910c7 - . - 1) & 0xff
a_1910c1:
    mov edi, dword ptr [rbx + 0x10]
a_1910c4:
    call qword ptr [rbp]
a_1910c7:
    mov dword ptr [rbx + 0x34], 0
a_1910ce:
    lea rax, [rip + 0x2e67]
a_1910d5:
    lea rbp, [rip + d_1934e4]
a_1910dc:
    mov r12, qword ptr [rax]
a_1910df:
    .byte 0xe9
    .long a_19105d - . - 4
a_1910e4:
    xor eax, eax
a_1910e6:
    mov esi, ebp
a_1910e8:
    mov edi, 0x1e0
a_1910ed:
    call a_192e0b
a_1910f2:
    test rax, rax
a_1910f5:
    .byte 0x0f, 0x88
    .long a_190ff4 - . - 4
a_1910fb:
    xor esi, esi
a_1910fd:
    mov edx, 2
a_191102:
    mov edi, ebp
a_191104:
    call a_18c8f0
a_191109:
    test rax, rax
a_19110c:
    .byte 0x0f, 0x89
    .long a_190ed9 - . - 4
a_191112:
    .byte 0xe9
    .long a_190ff4 - . - 4
    .byte 0x0f, 0x1f, 0x44, 0x00, 0x00
a_19111c:
    lea rdx, [rip + 0x2e49]
a_191123:
    xor eax, eax
a_191125:
    lea rbp, [rip + d_1937bc]
a_19112c:
    call qword ptr [rdx]
a_19112e:
    cmp dword ptr [rax], 0x1c
a_191131:
    lea rax, [rip + 0x2e04]
a_191138:
    mov r12, qword ptr [rax]
a_19113b:
    .byte 0x0f, 0x84
    .long a_19105d - . - 4
a_191141:
    lea rbp, [rip + d_193764]
a_191148:
    .byte 0xe9
    .long a_19105d - . - 4
    .byte 0x0f, 0x1f, 0x80, 0x00, 0x00, 0x00, 0x00
a_191154:
    mov edi, ebp
a_191156:
    lea rbp, [rip + d_19367c]
a_19115d:
    call a_18c848
a_191162:
    lea rax, [rip + 0x2dd3]
a_191169:
    mov r12, qword ptr [rax]
a_19116c:
    .byte 0xe9
    .long a_19105d - . - 4
