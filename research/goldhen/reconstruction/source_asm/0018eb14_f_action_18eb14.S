/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_18eb14, "ax"
    .globl f_action_18eb14
f_action_18eb14:
a_18eb14:
    endbr64
a_18eb18:
    push r12
a_18eb1a:
    push rbp
a_18eb1b:
    push rbx
a_18eb1c:
    mov rbx, rdi
a_18eb1f:
    sub rsp, 0x480
a_18eb26:
    lea rbp, [rip + 0x54bf]
a_18eb2d:
    mov rdi, qword ptr [rdi + 0x538]
a_18eb34:
    lea rsi, [rip + d_193cb8]
a_18eb3b:
    call qword ptr [rbp]
a_18eb3e:
    test eax, eax
a_18eb40:
    .byte 0x0f, 0x84
    .long a_18ec14 - . - 4
a_18eb46:
    mov rdi, qword ptr [rbx + 0x538]
a_18eb4d:
    lea rsi, [rip + d_193cb9]
a_18eb54:
    call qword ptr [rbp]
a_18eb57:
    test eax, eax
a_18eb59:
    .byte 0x0f, 0x84
    .long a_18ebe4 - . - 4
a_18eb5f:
    mov rdx, qword ptr [rbx + 0x538]
a_18eb66:
    lea rbp, [rsp + 0x80]
a_18eb6e:
    mov rsi, rbx
a_18eb71:
    mov rdi, rbp
a_18eb74:
    call a_18e614
a_18eb79:
    test eax, eax
a_18eb7b:
    .byte 0x75
    .byte (a_18ebfc - . - 1) & 0xff
a_18eb7d:
    mov rsi, rsp
a_18eb80:
    mov rdi, rbp
a_18eb83:
    call a_18c8c0
a_18eb88:
    test eax, eax
a_18eb8a:
    .byte 0x78
    .byte (a_18ebfc - . - 1) & 0xff
a_18eb8c:
    lea rax, [rip + 0x53f9]
a_18eb93:
    mov rsi, rbp
a_18eb96:
    lea rdi, [rbx + 0x540]
a_18eb9d:
    mov edx, 0x400
a_18eba2:
    lea rbp, [rip + d_193524]
a_18eba9:
    call qword ptr [rax]
a_18ebab:
    lea rax, [rip + 0x538a]
a_18ebb2:
    mov r12, qword ptr [rax]
a_18ebb5:
    lea rax, [rip + 0x54a0]
a_18ebbc:
    mov rdi, rbp
a_18ebbf:
    call qword ptr [rax]
a_18ebc1:
    mov edi, dword ptr [rbx + 8]
a_18ebc4:
    mov rsi, rbp
a_18ebc7:
    mov rdx, rax
a_18ebca:
    mov ecx, 0x20000
a_18ebcf:
    call r12
a_18ebd2:
    add rsp, 0x480
a_18ebd9:
    pop rbx
a_18ebda:
    pop rbp
a_18ebdb:
    pop r12
a_18ebdd:
    ret
    .byte 0x66, 0x0f, 0x1f, 0x44, 0x00, 0x00
a_18ebe4:
    lea rdx, [rbx + 0x540]
a_18ebeb:
    mov qword ptr [rbx + 0x538], rdx
a_18ebf2:
    .byte 0xe9
    .long a_18eb66 - . - 4
    .byte 0x0f, 0x1f, 0x44, 0x00, 0x00
a_18ebfc:
    lea rax, [rip + 0x5339]
a_18ec03:
    lea rbp, [rip + d_1933e4]
a_18ec0a:
    mov r12, qword ptr [rax]
a_18ec0d:
    .byte 0xeb
    .byte (a_18ebb5 - . - 1) & 0xff
    .byte 0x0f, 0x1f, 0x44, 0x00, 0x00
a_18ec14:
    lea rax, [rip + 0x52f1]
a_18ec1b:
    lea rbp, [rbx + 0x540]
a_18ec22:
    mov esi, 0x2f
a_18ec27:
    mov rdi, rbp
a_18ec2a:
    call qword ptr [rax]
a_18ec2c:
    test rax, rax
a_18ec2f:
    .byte 0x74
    .byte (a_18ec89 - . - 1) & 0xff
a_18ec31:
    cmp rbp, rax
a_18ec34:
    .byte 0x74
    .byte (a_18ec74 - . - 1) & 0xff
a_18ec36:
    mov byte ptr [rax], 0
a_18ec39:
    lea rax, [rip + 0x52fc]
a_18ec40:
    lea rbp, [rip + d_193524]
a_18ec47:
    mov r12, qword ptr [rax]
a_18ec4a:
    lea rax, [rip + 0x540b]
a_18ec51:
    mov rdi, rbp
a_18ec54:
    call qword ptr [rax]
a_18ec56:
    mov edi, dword ptr [rbx + 8]
a_18ec59:
    add rsp, 0x480
a_18ec60:
    pop rbx
a_18ec61:
    mov rdx, rax
a_18ec64:
    mov rsi, rbp
a_18ec67:
    pop rbp
a_18ec68:
    mov rax, r12
a_18ec6b:
    pop r12
a_18ec6d:
    mov ecx, 0x20000
a_18ec72:
    jmp rax
a_18ec74:
    lea rax, [rip + 0x5211]
a_18ec7b:
    lea rsi, [rip + d_19305a]
a_18ec82:
    mov rdi, rbp
a_18ec85:
    call qword ptr [rax]
a_18ec87:
    .byte 0xeb
    .byte (a_18ec39 - . - 1) & 0xff
a_18ec89:
    lea rax, [rip + 0x52ac]
a_18ec90:
    lea rbp, [rip + d_1933e4]
a_18ec97:
    mov r12, qword ptr [rax]
a_18ec9a:
    .byte 0xeb
    .byte (a_18ec4a - . - 1) & 0xff
