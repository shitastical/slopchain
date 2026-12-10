/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11985e, "ax"
    .globl f_sub_11985e
f_sub_11985e:
    .globl a_11985e
a_11985e:
    push r15
a_119860:
    push r14
a_119862:
    push r13
a_119864:
    push r12
a_119866:
    push rbp
a_119867:
    push rbx
a_119868:
    sub rsp, 0x18
a_11986c:
    test rdi, rdi
a_11986f:
    .byte 0x75
    .byte (a_119879 - . - 1) & 0xff
a_119871:
    xor r12d, r12d
a_119874:
    .byte 0xe9
    .long a_11997e - . - 4
a_119879:
    mov rbp, rdi
a_11987c:
    lea rdi, [rip + d_185656]
a_119883:
    call qword ptr [rip + d_18a628]
a_119889:
    lea r14, [rip + d_185704]
a_119890:
    mov rdi, r14
a_119893:
    mov r13, rax
a_119896:
    call qword ptr [rip + d_18a628]
a_11989c:
    xor edx, edx
a_11989e:
    xor edi, edi
a_1198a0:
    mov rbx, rax
a_1198a3:
    mov al, byte ptr [rbp + rdx]
a_1198a7:
    test al, al
a_1198a9:
    .byte 0x74
    .byte (a_1198dd - . - 1) & 0xff
a_1198ab:
    cmp al, 0x25
a_1198ad:
    lea rcx, [rdx + 1]
a_1198b1:
    .byte 0x75
    .byte (a_1198b8 - . - 1) & 0xff
a_1198b3:
    add rdi, r13
a_1198b6:
    .byte 0xeb
    .byte (a_1198d8 - . - 1) & 0xff
a_1198b8:
    cmp al, 0xa
a_1198ba:
    .byte 0x75
    .byte (a_1198c1 - . - 1) & 0xff
a_1198bc:
    add rdi, rbx
a_1198bf:
    .byte 0xeb
    .byte (a_1198d8 - . - 1) & 0xff
a_1198c1:
    cmp al, 0x5c
a_1198c3:
    .byte 0x75
    .byte (a_1198d5 - . - 1) & 0xff
a_1198c5:
    cmp byte ptr [rbp + rcx], 0x6e
a_1198ca:
    .byte 0x75
    .byte (a_1198d5 - . - 1) & 0xff
a_1198cc:
    add rdi, rbx
a_1198cf:
    lea rcx, [rdx + 2]
a_1198d3:
    .byte 0xeb
    .byte (a_1198d8 - . - 1) & 0xff
a_1198d5:
    inc rdi
a_1198d8:
    mov rdx, rcx
a_1198db:
    .byte 0xeb
    .byte (a_1198a3 - . - 1) & 0xff
a_1198dd:
    inc rdi
a_1198e0:
    call qword ptr [rip + d_18a698]
a_1198e6:
    test rax, rax
a_1198e9:
    mov r12, rax
a_1198ec:
    .byte 0x74
    .byte (a_119871 - . - 1) & 0xff
a_1198ee:
    xor r8d, r8d
a_1198f1:
    xor r15d, r15d
a_1198f4:
    mov al, byte ptr [rbp + r8]
a_1198f9:
    lea rdi, [r12 + r15]
a_1198fd:
    test al, al
a_1198ff:
    .byte 0x74
    .byte (a_11997b - . - 1) & 0xff
a_119901:
    lea rsi, [r8 + 1]
a_119905:
    cmp al, 0x25
a_119907:
    mov qword ptr [rsp + 8], rsi
a_11990c:
    .byte 0x75
    .byte (a_119923 - . - 1) & 0xff
a_11990e:
    mov rdx, r13
a_119911:
    lea rsi, [rip + d_185656]
a_119918:
    add r15, r13
a_11991b:
    call qword ptr [rip + d_18a658]
a_119921:
    .byte 0xeb
    .byte (a_119971 - . - 1) & 0xff
a_119923:
    cmp al, 0xa
a_119925:
    .byte 0x75
    .byte (a_119938 - . - 1) & 0xff
a_119927:
    mov rdx, rbx
a_11992a:
    mov rsi, r14
a_11992d:
    add r15, rbx
a_119930:
    call qword ptr [rip + d_18a658]
a_119936:
    .byte 0xeb
    .byte (a_119971 - . - 1) & 0xff
a_119938:
    cmp al, 0x5c
a_11993a:
    .byte 0x75
    .byte (a_11996c - . - 1) & 0xff
a_11993c:
    mov rcx, qword ptr [rsp + 8]
a_119941:
    cmp byte ptr [rbp + rcx], 0x6e
a_119946:
    .byte 0x75
    .byte (a_11996c - . - 1) & 0xff
a_119948:
    mov qword ptr [rsp + 8], r8
a_11994d:
    mov rdx, rbx
a_119950:
    mov rsi, r14
a_119953:
    add r15, rbx
a_119956:
    call qword ptr [rip + d_18a658]
a_11995c:
    mov r8, qword ptr [rsp + 8]
a_119961:
    lea rax, [r8 + 2]
a_119965:
    mov qword ptr [rsp + 8], rax
a_11996a:
    .byte 0xeb
    .byte (a_119971 - . - 1) & 0xff
a_11996c:
    mov byte ptr [rdi], al
a_11996e:
    inc r15
a_119971:
    mov r8, qword ptr [rsp + 8]
a_119976:
    .byte 0xe9
    .long a_1198f4 - . - 4
a_11997b:
    mov byte ptr [rdi], 0
a_11997e:
    add rsp, 0x18
a_119982:
    mov rax, r12
a_119985:
    pop rbx
a_119986:
    pop rbp
a_119987:
    pop r12
a_119989:
    pop r13
a_11998b:
    pop r14
a_11998d:
    pop r15
a_11998f:
    ret
