/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_19084c, "ax"
    .globl f_action_19084c
f_action_19084c:
a_19084c:
    endbr64
a_190850:
    push r12
a_190852:
    push rbp
a_190853:
    push rbx
a_190854:
    mov rbp, rdi
a_190857:
    sub rsp, 0x480
a_19085e:
    mov r9, qword ptr [rdi + 0x538]
a_190865:
    test r9, r9
a_190868:
    .byte 0x0f, 0x84
    .long a_190934 - . - 4
a_19086e:
    lea rax, [rip + 0x3637]
a_190875:
    cmp byte ptr [r9], 0x2f
a_190879:
    mov r10, qword ptr [rax]
a_19087c:
    .byte 0x0f, 0x84
    .long a_19094c - . - 4
a_190882:
    cmp byte ptr [rdi + 0x541], 0
a_190889:
    lea rax, [rip + d_19305a]
a_190890:
    lea r8, [rip + d_19320d]
a_190897:
    lea r12, [rsp + 0x80]
a_19089f:
    lea rcx, [rdi + 0x540]
a_1908a6:
    lea rdx, [rip + d_1931f3]
a_1908ad:
    mov esi, 0x400
a_1908b2:
    cmovne r8, rax
a_1908b6:
    mov rdi, r12
a_1908b9:
    xor eax, eax
a_1908bb:
    call r10
a_1908be:
    test eax, eax
a_1908c0:
    .byte 0x78
    .byte (a_1908cb - . - 1) & 0xff
a_1908c2:
    inc eax
a_1908c4:
    cmp eax, 0x400
a_1908c9:
    .byte 0x77
    .byte (a_1908f9 - . - 1) & 0xff
a_1908cb:
    mov rsi, rsp
a_1908ce:
    mov rdi, r12
a_1908d1:
    call a_18c8c0
a_1908d6:
    test eax, eax
a_1908d8:
    .byte 0x0f, 0x89
    .long a_19098c - . - 4
a_1908de:
    lea rax, [rip + 0x3707]
a_1908e5:
    lea rdi, [rip + d_19329b]
a_1908ec:
    mov rsi, qword ptr [rbp + 0x538]
a_1908f3:
    call qword ptr [rax]
a_1908f5:
    test eax, eax
a_1908f7:
    .byte 0x74
    .byte (a_190974 - . - 1) & 0xff
a_1908f9:
    lea rax, [rip + 0x363c]
a_190900:
    lea r12, [rip + d_1933e4]
a_190907:
    mov rdi, r12
a_19090a:
    mov rbx, qword ptr [rax]
a_19090d:
    lea rax, [rip + 0x3748]
a_190914:
    call qword ptr [rax]
a_190916:
    mov edi, dword ptr [rbp + 8]
a_190919:
    mov ecx, 0x20000
a_19091e:
    mov rdx, rax
a_190921:
    mov rsi, r12
a_190924:
    call rbx
a_190926:
    add rsp, 0x480
a_19092d:
    pop rbx
a_19092e:
    pop rbp
a_19092f:
    pop r12
a_190931:
    ret
    .byte 0x66, 0x90
a_190934:
    add rsp, 0x480
a_19093b:
    lea rsi, [rdi + 0x540]
a_190942:
    pop rbx
a_190943:
    pop rbp
a_190944:
    pop r12
a_190946:
    jmp a_18ff74
    .byte 0x90
a_19094c:
    lea r12, [rsp + 0x80]
a_190954:
    mov rcx, r9
a_190957:
    lea rdx, [rip + d_193273]
a_19095e:
    mov esi, 0x400
a_190963:
    mov rdi, r12
a_190966:
    xor eax, eax
a_190968:
    call r10
a_19096b:
    .byte 0xe9
    .long a_1908be - . - 4
    .byte 0x0f, 0x1f, 0x40, 0x00
a_190974:
    lea rsi, [rbp + 0x540]
a_19097b:
    mov rdi, rbp
a_19097e:
    call a_18ff74
a_190983:
    .byte 0xeb
    .byte (a_190926 - . - 1) & 0xff
    .byte 0x0f, 0x1f, 0x80, 0x00, 0x00, 0x00, 0x00
a_19098c:
    mov rsi, r12
a_19098f:
    mov rdi, rbp
a_190992:
    call a_18ff74
a_190997:
    add rsp, 0x480
a_19099e:
    pop rbx
a_19099f:
    pop rbp
a_1909a0:
    pop r12
a_1909a2:
    ret
