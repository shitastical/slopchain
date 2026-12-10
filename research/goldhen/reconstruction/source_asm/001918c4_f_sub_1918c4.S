/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1918c4, "ax"
    .globl f_sub_1918c4
f_sub_1918c4:
    .globl a_1918c4
a_1918c4:
    endbr64
a_1918c8:
    lea rax, [rsi - 1]
a_1918cc:
    push r15
a_1918ce:
    test rax, rax
a_1918d1:
    push r14
a_1918d3:
    push r13
a_1918d5:
    push r12
a_1918d7:
    push rbp
a_1918d8:
    push rbx
a_1918d9:
    mov qword ptr [rsp - 8], rax
a_1918de:
    .byte 0x0f, 0x8e
    .long a_191984 - . - 4
a_1918e4:
    test rsi, rsi
a_1918e7:
    mov r12, rsi
a_1918ea:
    .byte 0x0f, 0x8e
    .long a_191984 - . - 4
a_1918f0:
    mov r13, rdi
a_1918f3:
    mov r14, rdi
a_1918f6:
    xor r15d, r15d
a_1918f9:
    nop dword ptr [rax]
a_1918fc:
    mov rax, qword ptr [r14]
a_1918ff:
    mov r10, r14
a_191902:
    mov r11, r15
a_191905:
    mov rbp, r15
a_191908:
    mov qword ptr [rsp - 0x10], rax
a_19190d:
    mov r9, rax
a_191910:
    .byte 0x0f, 0x1f, 0x40, 0x00
a_191914:
    mov r8, qword ptr [r10]
a_191917:
    mov rbx, r10
a_19191a:
    xor ecx, ecx
a_19191c:
    .byte 0xeb
    .byte (a_19192c - . - 1) & 0xff
    .byte 0x66, 0x0f, 0x1f, 0x44, 0x00, 0x00
a_191924:
    inc rcx
a_191927:
    test sil, sil
a_19192a:
    .byte 0x74
    .byte (a_191952 - . - 1) & 0xff
a_19192c:
    movsx edx, byte ptr [r8 + rcx]
a_191931:
    lea eax, [rdx - 0x41]
a_191934:
    cmp eax, 0x19
a_191937:
    .byte 0x77
    .byte (a_19193c - . - 1) & 0xff
a_191939:
    add edx, 0x20
a_19193c:
    movsx eax, byte ptr [r9 + rcx]
a_191941:
    lea edi, [rax - 0x41]
a_191944:
    mov esi, eax
a_191946:
    cmp edi, 0x19
a_191949:
    .byte 0x77
    .byte (a_19194e - . - 1) & 0xff
a_19194b:
    add eax, 0x20
a_19194e:
    cmp eax, edx
a_191950:
    .byte 0x74
    .byte (a_191924 - . - 1) & 0xff
a_191952:
    cmp edx, eax
a_191954:
    .byte 0x7c
    .byte (a_191994 - . - 1) & 0xff
a_191956:
    lea rbx, [r13 + rbp*8]
a_19195b:
    inc r11
a_19195e:
    add r10, 8
a_191962:
    cmp r12, r11
a_191965:
    .byte 0x7f
    .byte (a_191914 - . - 1) & 0xff
a_191967:
    mov qword ptr [r14], r9
a_19196a:
    mov rax, qword ptr [rsp - 0x10]
a_19196f:
    inc r15
a_191972:
    add r14, 8
a_191976:
    cmp qword ptr [rsp - 8], r15
a_19197b:
    mov qword ptr [rbx], rax
a_19197e:
    .byte 0x0f, 0x85
    .long a_1918fc - . - 4
a_191984:
    pop rbx
a_191985:
    pop rbp
a_191986:
    pop r12
a_191988:
    pop r13
a_19198a:
    pop r14
a_19198c:
    pop r15
a_19198e:
    ret
    .byte 0x0f, 0x1f, 0x44, 0x00, 0x00
a_191994:
    mov r9, r8
a_191997:
    mov rbp, r11
a_19199a:
    .byte 0xeb
    .byte (a_19195b - . - 1) & 0xff
