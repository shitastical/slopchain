/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_117f4c, "ax"
    .globl f_zn4_mono6_invoke_ip10_117f4c
f_zn4_mono6_invoke_ip10_117f4c:
    .globl a_117f4c
a_117f4c:
    endbr64
a_117f50:
    push r15
a_117f52:
    push r14
a_117f54:
    push r13
a_117f56:
    mov r13, rdi
a_117f59:
    push r12
a_117f5b:
    mov rdi, rsi
a_117f5e:
    push rbp
a_117f5f:
    lea rsi, [rip + d_1852b8]
a_117f66:
    push rbx
a_117f67:
    push rcx
a_117f68:
    call qword ptr [rip + d_18a580]
a_117f6e:
    xor ebx, ebx
a_117f70:
    test rax, rax
a_117f73:
    mov rbp, rax
a_117f76:
    .byte 0x0f, 0x84
    .long a_118038 - . - 4
a_117f7c:
    cmp dword ptr [r13 + 8], ebx
a_117f80:
    .byte 0x0f, 0x8e
    .long a_11800a - . - 4
a_117f86:
    imul r12, rbx, 0x18
a_117f8a:
    lea rax, [rip + d_1852b2]
a_117f91:
    lea rsi, [rip + d_1852b1]
a_117f98:
    mov rdi, rbp
a_117f9b:
    add r12, qword ptr [r13]
a_117f9f:
    test ebx, ebx
a_117fa1:
    cmove rsi, rax
a_117fa5:
    xor eax, eax
a_117fa7:
    xor r14d, r14d
a_117faa:
    lea r15, [rip + d_1852bb]
a_117fb1:
    mov rdx, qword ptr [r12]
a_117fb5:
    call qword ptr [rip + d_18a678]
a_117fbb:
    cmp dword ptr [r12 + 0x10], r14d
a_117fc0:
    .byte 0x7e
    .byte (a_118002 - . - 1) & 0xff
a_117fc2:
    mov rax, r14
a_117fc5:
    mov r8, qword ptr [rip + d_18a678]
a_117fcc:
    shl rax, 4
a_117fd0:
    add rax, qword ptr [r12 + 8]
a_117fd5:
    mov rdx, qword ptr [rax]
a_117fd8:
    cmp byte ptr [rdx], 0x3b
a_117fdb:
    .byte 0x75
    .byte (a_117fee - . - 1) & 0xff
a_117fdd:
    lea rsi, [rip + d_1852c0]
a_117fe4:
    mov rdi, rbp
a_117fe7:
    xor eax, eax
a_117fe9:
    call r8
a_117fec:
    .byte 0xeb
    .byte (a_117ffd - . - 1) & 0xff
a_117fee:
    mov rcx, qword ptr [rax + 8]
a_117ff2:
    mov rsi, r15
a_117ff5:
    mov rdi, rbp
a_117ff8:
    xor eax, eax
a_117ffa:
    call r8
a_117ffd:
    inc r14
a_118000:
    .byte 0xeb
    .byte (a_117fbb - . - 1) & 0xff
a_118002:
    inc rbx
a_118005:
    .byte 0xe9
    .long a_117f7c - . - 4
a_11800a:
    mov rdi, rbp
a_11800d:
    call qword ptr [rip + d_18a548]
a_118013:
    test eax, eax
a_118015:
    .byte 0x75
    .byte (a_11802b - . - 1) & 0xff
a_118017:
    mov rdi, rbp
a_11801a:
    mov rbx, qword ptr [rip + d_18a880]
a_118021:
    call qword ptr [rip + d_18a540]
a_118027:
    mov edi, eax
a_118029:
    call rbx
a_11802b:
    mov rdi, rbp
a_11802e:
    call qword ptr [rip + d_18a568]
a_118034:
    mov al, 1
a_118036:
    .byte 0xeb
    .byte (a_11803a - . - 1) & 0xff
a_118038:
    xor eax, eax
a_11803a:
    pop rdx
a_11803b:
    pop rbx
a_11803c:
    pop rbp
a_11803d:
    pop r12
a_11803f:
    pop r13
a_118041:
    pop r14
a_118043:
    pop r15
a_118045:
    ret
