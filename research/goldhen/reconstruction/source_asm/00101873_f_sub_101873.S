/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_101873, "ax"
    .globl f_sub_101873
f_sub_101873:
a_101873:
    endbr64
a_101877:
    push r15
a_101879:
    push r14
a_10187b:
    push r13
a_10187d:
    push r12
a_10187f:
    push rbp
a_101880:
    push rbx
a_101881:
    sub rsp, 0x18
a_101885:
    cmp qword ptr [rsi + 8], 0
a_10188a:
    mov r13, rdi
a_10188d:
    mov eax, 1
a_101892:
    .byte 0x0f, 0x84
    .long a_10193d - . - 4
a_101898:
    xor eax, eax
a_10189a:
    mov rbx, rsi
a_10189d:
    call a_113620
a_1018a2:
    movzx edi, ax
a_1018a5:
    call a_1067b7
a_1018aa:
    cmp qword ptr [rbx], 0
a_1018ae:
    mov rax, qword ptr [rip + 0x9aed3]
a_1018b5:
    .byte 0x75
    .byte (a_1018d1 - . - 1) & 0xff
a_1018b7:
    mov rdx, qword ptr [rax]
a_1018ba:
    xor eax, eax
a_1018bc:
    mov rdx, qword ptr [rdx]
a_1018bf:
    inc eax
a_1018c1:
    test rdx, rdx
a_1018c4:
    .byte 0x75
    .byte (a_1018bc - . - 1) & 0xff
a_1018c6:
    mov rdx, qword ptr [rbx + 8]
a_1018ca:
    cdqe
a_1018cc:
    mov qword ptr [rdx], rax
a_1018cf:
    .byte 0xeb
    .byte (a_10193b - . - 1) & 0xff
a_1018d1:
    mov rcx, qword ptr [rbx + 8]
a_1018d5:
    xor r15d, r15d
a_1018d8:
    mov rbp, qword ptr [rax]
a_1018db:
    mov r12d, edx
a_1018de:
    mov ecx, dword ptr [rcx]
a_1018e0:
    mov dword ptr [rsp + 0xc], ecx
a_1018e4:
    cmp dword ptr [rsp + 0xc], r15d
a_1018e9:
    .byte 0x7e
    .byte (a_10193b - . - 1) & 0xff
a_1018eb:
    imul r14, r15, 0x34
a_1018ef:
    mov rdi, qword ptr [rbx]
a_1018f2:
    lea rsi, [rbp + r12]
a_1018f7:
    mov edx, 0x20
a_1018fc:
    inc r15
a_1018ff:
    add rdi, r14
a_101902:
    call qword ptr [rip + 0x9b068]
a_101908:
    mov rdi, qword ptr [rbx]
a_10190b:
    lea rsi, [rbp + 0x390]
a_101912:
    mov edx, 0x10
a_101917:
    add rdi, r14
a_10191a:
    add rdi, 0x24
a_10191e:
    call qword ptr [rip + 0x9b04c]
a_101924:
    mov edx, dword ptr [rbp + 0xb0]
a_10192a:
    mov rbp, qword ptr [rbp]
a_10192e:
    mov rax, qword ptr [rbx]
a_101931:
    test rbp, rbp
a_101934:
    mov dword ptr [rax + r14 + 0x20], edx
a_101939:
    .byte 0x75
    .byte (a_1018e4 - . - 1) & 0xff
a_10193b:
    xor eax, eax
a_10193d:
    movsxd rdx, eax
a_101940:
    mov qword ptr [r13 + 0x398], rdx
a_101947:
    add rsp, 0x18
a_10194b:
    pop rbx
a_10194c:
    pop rbp
a_10194d:
    pop r12
a_10194f:
    pop r13
a_101951:
    pop r14
a_101953:
    pop r15
a_101955:
    ret
