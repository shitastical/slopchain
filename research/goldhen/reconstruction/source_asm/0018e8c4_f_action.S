/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_18e8c4, "ax"
    .globl f_action
f_action:
a_18e8c4:
    endbr64
a_18e8c8:
    push r12
a_18e8ca:
    push rbp
a_18e8cb:
    push rbx
a_18e8cc:
    mov rsi, rdi
a_18e8cf:
    sub rsp, 0x9b0
a_18e8d6:
    mov rdx, qword ptr [rdi + 0x538]
a_18e8dd:
    lea rbp, [rsp + 0xb0]
a_18e8e5:
    mov rbx, rdi
a_18e8e8:
    mov rdi, rbp
a_18e8eb:
    call a_18e614
a_18e8f0:
    test eax, eax
a_18e8f2:
    .byte 0x74
    .byte (a_18e934 - . - 1) & 0xff
a_18e8f4:
    lea rax, [rip + 0x5641]
a_18e8fb:
    lea rbp, [rip + d_1933e4]
a_18e902:
    mov r12, qword ptr [rax]
a_18e905:
    lea rax, [rip + 0x5750]
a_18e90c:
    mov rdi, rbp
a_18e90f:
    call qword ptr [rax]
a_18e911:
    mov edi, dword ptr [rbx + 8]
a_18e914:
    mov rsi, rbp
a_18e917:
    mov rdx, rax
a_18e91a:
    mov ecx, 0x20000
a_18e91f:
    call r12
a_18e922:
    add rsp, 0x9b0
a_18e929:
    pop rbx
a_18e92a:
    pop rbp
a_18e92b:
    pop r12
a_18e92d:
    ret
    .byte 0x66, 0x0f, 0x1f, 0x44, 0x00, 0x00
a_18e934:
    lea rsi, [rsp + 0x30]
a_18e939:
    mov rdi, rbp
a_18e93c:
    call a_18c8c0
a_18e941:
    test eax, eax
a_18e943:
    .byte 0x78
    .byte (a_18e8f4 - . - 1) & 0xff
a_18e945:
    lea rax, [rip + 0x56b0]
a_18e94c:
    mov rsi, rsp
a_18e94f:
    lea rdi, [rsp + 0x58]
a_18e954:
    call qword ptr [rax]
a_18e956:
    test rax, rax
a_18e959:
    .byte 0x74
    .byte (a_18e9bc - . - 1) & 0xff
a_18e95b:
    mov eax, dword ptr [rsp + 0x14]
a_18e95f:
    lea rbp, [rsp + 0x4b0]
a_18e967:
    sub rsp, 8
a_18e96b:
    lea r10, [rip + 0x553a]
a_18e972:
    lea rdx, [rip + d_19320e]
a_18e979:
    mov esi, 0x4ff
a_18e97e:
    mov rdi, rbp
a_18e981:
    lea ecx, [rax + 0x76c]
a_18e987:
    mov eax, dword ptr [rsp + 8]
a_18e98b:
    push rax
a_18e98c:
    mov eax, dword ptr [rsp + 0x14]
a_18e990:
    push rax
a_18e991:
    mov eax, dword ptr [rsp + 0x20]
a_18e995:
    push rax
a_18e996:
    mov eax, dword ptr [rsp + 0x30]
a_18e99a:
    mov r9d, dword ptr [rsp + 0x2c]
a_18e99f:
    lea r8d, [rax + 1]
a_18e9a3:
    xor eax, eax
a_18e9a5:
    call qword ptr [r10]
a_18e9a8:
    lea rax, [rip + 0x558d]
a_18e9af:
    add rsp, 0x20
a_18e9b3:
    mov r12, qword ptr [rax]
a_18e9b6:
    .byte 0xe9
    .long a_18e905 - . - 4
    .byte 0x90
a_18e9bc:
    lea rax, [rip + 0x5579]
a_18e9c3:
    lea rbp, [rip + d_1934e4]
a_18e9ca:
    mov r12, qword ptr [rax]
a_18e9cd:
    .byte 0xe9
    .long a_18e905 - . - 4
