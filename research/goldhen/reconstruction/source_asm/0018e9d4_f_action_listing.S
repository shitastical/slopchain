/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_18e9d4, "ax"
    .globl f_action_listing
f_action_listing:
a_18e9d4:
    endbr64
a_18e9d8:
    push r15
a_18e9da:
    push r14
a_18e9dc:
    push r13
a_18e9de:
    push r12
a_18e9e0:
    push rbp
a_18e9e1:
    push rbx
a_18e9e2:
    sub rsp, 0x908
a_18e9e9:
    mov rdx, qword ptr [rdi + 0x538]
a_18e9f0:
    mov rbp, rsp
a_18e9f3:
    mov rsi, rdi
a_18e9f6:
    mov rbx, rdi
a_18e9f9:
    mov rdi, rbp
a_18e9fc:
    call a_18e614
a_18ea01:
    test eax, eax
a_18ea03:
    .byte 0x74
    .byte (a_18ea4c - . - 1) & 0xff
a_18ea05:
    lea rax, [rip + 0x5530]
a_18ea0c:
    lea rbp, [rip + d_1933e4]
a_18ea13:
    mov rdi, rbp
a_18ea16:
    mov r12, qword ptr [rax]
a_18ea19:
    lea rax, [rip + 0x563c]
a_18ea20:
    call qword ptr [rax]
a_18ea22:
    mov edi, dword ptr [rbx + 8]
a_18ea25:
    mov rsi, rbp
a_18ea28:
    mov rdx, rax
a_18ea2b:
    mov ecx, 0x20000
a_18ea30:
    call r12
a_18ea33:
    add rsp, 0x908
a_18ea3a:
    pop rbx
a_18ea3b:
    pop rbp
a_18ea3c:
    pop r12
a_18ea3e:
    pop r13
a_18ea40:
    pop r14
a_18ea42:
    pop r15
a_18ea44:
    ret
    .byte 0x0f, 0x1f, 0x80, 0x00, 0x00, 0x00, 0x00
a_18ea4c:
    lea r12, [rsp + 0x400]
a_18ea54:
    mov rdi, rbp
a_18ea57:
    mov rsi, r12
a_18ea5a:
    call a_18c8c0
a_18ea5f:
    test eax, eax
a_18ea61:
    .byte 0x78
    .byte (a_18ea05 - . - 1) & 0xff
a_18ea63:
    mov rcx, qword ptr [rbx + 0x538]
a_18ea6a:
    lea rax, [rip + 0x543b]
a_18ea71:
    test rcx, rcx
a_18ea74:
    mov r8, qword ptr [rax]
a_18ea77:
    .byte 0x0f, 0x84
    .long a_18eb04 - . - 4
a_18ea7d:
    lea rdx, [rip + d_19322b]
a_18ea84:
    mov esi, 0x4ff
a_18ea89:
    mov rdi, r12
a_18ea8c:
    xor eax, eax
a_18ea8e:
    call r8
a_18ea91:
    lea r14, [rip + 0x54a4]
a_18ea98:
    mov rdi, r12
a_18ea9b:
    lea r13, [rip + 0x55ba]
a_18eaa2:
    mov r15, qword ptr [r14]
a_18eaa5:
    call qword ptr [r13]
a_18eaa9:
    mov edi, dword ptr [rbx + 8]
a_18eaac:
    mov ecx, 0x20000
a_18eab1:
    mov rdx, rax
a_18eab4:
    mov rsi, r12
a_18eab7:
    call r15
a_18eaba:
    mov rdx, qword ptr [rbx + 0x538]
a_18eac1:
    test rdx, rdx
a_18eac4:
    .byte 0x74
    .byte (a_18eaf4 - . - 1) & 0xff
a_18eac6:
    xor ecx, ecx
a_18eac8:
    mov rsi, rbp
a_18eacb:
    mov rdi, rbx
a_18eace:
    lea rbp, [rip + d_1934e4]
a_18ead5:
    call a_18de24
a_18eada:
    mov r12, qword ptr [r14]
a_18eadd:
    test eax, eax
a_18eadf:
    .byte 0x75
    .byte (a_18eae8 - . - 1) & 0xff
a_18eae1:
    lea rbp, [rip + d_193524]
a_18eae8:
    mov rdi, rbp
a_18eaeb:
    call qword ptr [r13]
a_18eaef:
    .byte 0xe9
    .long a_18ea22 - . - 4
a_18eaf4:
    lea rdx, [rbx + 0x540]
a_18eafb:
    .byte 0xeb
    .byte (a_18eac6 - . - 1) & 0xff
    .byte 0x0f, 0x1f, 0x80, 0x00, 0x00, 0x00, 0x00
a_18eb04:
    lea rcx, [rbx + 0x540]
a_18eb0b:
    .byte 0xe9
    .long a_18ea7d - . - 4
