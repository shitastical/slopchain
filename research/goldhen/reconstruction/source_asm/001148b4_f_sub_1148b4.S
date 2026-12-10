/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1148b4, "ax"
    .globl f_sub_1148b4
f_sub_1148b4:
    .globl a_1148b4
a_1148b4:
    endbr64
a_1148b8:
    push r15
a_1148ba:
    push r14
a_1148bc:
    xor r14d, r14d
a_1148bf:
    push r13
a_1148c1:
    lea r13, [rip + d_189d48]
a_1148c8:
    push r12
a_1148ca:
    push rbp
a_1148cb:
    push rbx
a_1148cc:
    push rdx
a_1148cd:
    cmp byte ptr [rip + d_18a2a1], r14b
a_1148d4:
    .byte 0x0f, 0x86
    .long a_114a90 - . - 4
a_1148da:
    movzx ebp, r14b
a_1148de:
    imul rax, rbp, 0xa0
a_1148e5:
    mov rax, qword ptr [r13 + rax + 0xe0]
a_1148ed:
    test rax, rax
a_1148f0:
    .byte 0x0f, 0x84
    .long a_114a0b - . - 4
a_1148f6:
    mov rbx, qword ptr [rax]
a_1148f9:
    test rbx, rbx
a_1148fc:
    .byte 0x0f, 0x84
    .long a_1149c6 - . - 4
a_114902:
    mov rax, qword ptr [rbx + 0x30]
a_114906:
    test rax, rax
a_114909:
    .byte 0x74
    .byte (a_114979 - . - 1) & 0xff
a_11490b:
    mov r12, qword ptr [rax]
a_11490e:
    test r12, r12
a_114911:
    .byte 0x74
    .byte (a_11494b - . - 1) & 0xff
a_114913:
    mov rdi, qword ptr [r12 + 0x28]
a_114918:
    test rdi, rdi
a_11491b:
    .byte 0x74
    .byte (a_11492c - . - 1) & 0xff
a_11491d:
    call qword ptr [rip + d_18a690]
a_114923:
    mov qword ptr [r12 + 0x28], 0
a_11492c:
    mov rdi, qword ptr [r12 + 0x38]
a_114931:
    test rdi, rdi
a_114934:
    .byte 0x74
    .byte (a_114945 - . - 1) & 0xff
a_114936:
    call qword ptr [rip + d_18a690]
a_11493c:
    mov qword ptr [r12 + 0x38], 0
a_114945:
    mov r12, qword ptr [r12]
a_114949:
    .byte 0xeb
    .byte (a_11490e - . - 1) & 0xff
a_11494b:
    mov r15, qword ptr [rbx + 0x30]
a_11494f:
    test r15, r15
a_114952:
    .byte 0x74
    .byte (a_114971 - . - 1) & 0xff
a_114954:
    mov rdi, qword ptr [r15]
a_114957:
    test rdi, rdi
a_11495a:
    .byte 0x74
    .byte (a_114969 - . - 1) & 0xff
a_11495c:
    mov r12, qword ptr [rdi]
a_11495f:
    call a_11c095
a_114964:
    mov rdi, r12
a_114967:
    .byte 0xeb
    .byte (a_114957 - . - 1) & 0xff
a_114969:
    mov rdi, r15
a_11496c:
    call a_11c095
a_114971:
    mov qword ptr [rbx + 0x30], 0
a_114979:
    mov rdi, qword ptr [rbx + 0x10]
a_11497d:
    test rdi, rdi
a_114980:
    .byte 0x74
    .byte (a_114990 - . - 1) & 0xff
a_114982:
    call qword ptr [rip + d_18a690]
a_114988:
    mov qword ptr [rbx + 0x10], 0
a_114990:
    mov rdi, qword ptr [rbx + 0x18]
a_114994:
    test rdi, rdi
a_114997:
    .byte 0x74
    .byte (a_1149a7 - . - 1) & 0xff
a_114999:
    call qword ptr [rip + d_18a690]
a_11499f:
    mov qword ptr [rbx + 0x18], 0
a_1149a7:
    mov rdi, qword ptr [rbx + 0x20]
a_1149ab:
    test rdi, rdi
a_1149ae:
    .byte 0x74
    .byte (a_1149be - . - 1) & 0xff
a_1149b0:
    call qword ptr [rip + d_18a690]
a_1149b6:
    mov qword ptr [rbx + 0x20], 0
a_1149be:
    mov rbx, qword ptr [rbx]
a_1149c1:
    .byte 0xe9
    .long a_1148f9 - . - 4
a_1149c6:
    imul rax, rbp, 0xa0
a_1149cd:
    mov r12, qword ptr [r13 + rax + 0xe0]
a_1149d5:
    test r12, r12
a_1149d8:
    .byte 0x74
    .byte (a_1149f8 - . - 1) & 0xff
a_1149da:
    mov rdi, qword ptr [r12]
a_1149de:
    test rdi, rdi
a_1149e1:
    .byte 0x74
    .byte (a_1149f0 - . - 1) & 0xff
a_1149e3:
    mov rbx, qword ptr [rdi]
a_1149e6:
    call a_11c095
a_1149eb:
    mov rdi, rbx
a_1149ee:
    .byte 0xeb
    .byte (a_1149de - . - 1) & 0xff
a_1149f0:
    mov rdi, r12
a_1149f3:
    call a_11c095
a_1149f8:
    imul rax, rbp, 0xa0
a_1149ff:
    mov qword ptr [r13 + rax + 0xe0], 0
a_114a0b:
    imul rax, rbp, 0xa0
a_114a12:
    mov rax, qword ptr [r13 + rax + 0xe8]
a_114a1a:
    test rax, rax
a_114a1d:
    .byte 0x74
    .byte (a_114a88 - . - 1) & 0xff
a_114a1f:
    mov rbx, qword ptr [rax]
a_114a22:
    test rbx, rbx
a_114a25:
    .byte 0x74
    .byte (a_114a43 - . - 1) & 0xff
a_114a27:
    mov rdi, qword ptr [rbx + 0x10]
a_114a2b:
    test rdi, rdi
a_114a2e:
    .byte 0x74
    .byte (a_114a3e - . - 1) & 0xff
a_114a30:
    call qword ptr [rip + d_18a690]
a_114a36:
    mov qword ptr [rbx + 0x10], 0
a_114a3e:
    mov rbx, qword ptr [rbx]
a_114a41:
    .byte 0xeb
    .byte (a_114a22 - . - 1) & 0xff
a_114a43:
    imul rax, rbp, 0xa0
a_114a4a:
    mov r12, qword ptr [r13 + rax + 0xe8]
a_114a52:
    test r12, r12
a_114a55:
    .byte 0x74
    .byte (a_114a75 - . - 1) & 0xff
a_114a57:
    mov rdi, qword ptr [r12]
a_114a5b:
    test rdi, rdi
a_114a5e:
    .byte 0x74
    .byte (a_114a6d - . - 1) & 0xff
a_114a60:
    mov rbx, qword ptr [rdi]
a_114a63:
    call a_11c095
a_114a68:
    mov rdi, rbx
a_114a6b:
    .byte 0xeb
    .byte (a_114a5b - . - 1) & 0xff
a_114a6d:
    mov rdi, r12
a_114a70:
    call a_11c095
a_114a75:
    imul rbp, rbp, 0xa0
a_114a7c:
    mov qword ptr [r13 + rbp + 0xe8], 0
a_114a88:
    inc r14d
a_114a8b:
    .byte 0xe9
    .long a_1148cd - . - 4
a_114a90:
    mov rdi, qword ptr [rip + d_189d70]
a_114a97:
    mov word ptr [rip + d_18a2a0], 0
a_114aa0:
    mov byte ptr [rip + d_18a2a2], 0
a_114aa7:
    test rdi, rdi
a_114aaa:
    .byte 0x74
    .byte (a_114abd - . - 1) & 0xff
a_114aac:
    call qword ptr [rip + d_18a690]
a_114ab2:
    mov qword ptr [rip + d_189d70], 0
a_114abd:
    mov rdi, qword ptr [rip + d_189d78]
a_114ac4:
    test rdi, rdi
a_114ac7:
    .byte 0x74
    .byte (a_114ada - . - 1) & 0xff
a_114ac9:
    call qword ptr [rip + d_18a690]
a_114acf:
    mov qword ptr [rip + d_189d78], 0
a_114ada:
    mov rdi, qword ptr [rip + d_189d90]
a_114ae1:
    test rdi, rdi
a_114ae4:
    .byte 0x74
    .byte (a_114b01 - . - 1) & 0xff
a_114ae6:
    mov dword ptr [rip + d_189d98], 0
a_114af0:
    call qword ptr [rip + d_18a690]
a_114af6:
    mov qword ptr [rip + d_189d90], 0
a_114b01:
    mov rdi, qword ptr [rip + d_189d78]
a_114b08:
    test rdi, rdi
a_114b0b:
    .byte 0x74
    .byte (a_114b1e - . - 1) & 0xff
a_114b0d:
    call qword ptr [rip + d_18a690]
a_114b13:
    mov qword ptr [rip + d_189d78], 0
a_114b1e:
    mov rdi, qword ptr [rip + d_189d48]
a_114b25:
    test rdi, rdi
a_114b28:
    .byte 0x74
    .byte (a_114b3b - . - 1) & 0xff
a_114b2a:
    call qword ptr [rip + d_18a690]
a_114b30:
    mov qword ptr [rip + d_189d48], 0
a_114b3b:
    mov rdi, qword ptr [rip + d_189d50]
a_114b42:
    test rdi, rdi
a_114b45:
    .byte 0x74
    .byte (a_114b58 - . - 1) & 0xff
a_114b47:
    call qword ptr [rip + d_18a690]
a_114b4d:
    mov qword ptr [rip + d_189d50], 0
a_114b58:
    mov rdi, qword ptr [rip + d_189d58]
a_114b5f:
    test rdi, rdi
a_114b62:
    .byte 0x74
    .byte (a_114b75 - . - 1) & 0xff
a_114b64:
    call qword ptr [rip + d_18a690]
a_114b6a:
    mov qword ptr [rip + d_189d58], 0
a_114b75:
    mov rdi, qword ptr [rip + d_189d60]
a_114b7c:
    test rdi, rdi
a_114b7f:
    .byte 0x74
    .byte (a_114b92 - . - 1) & 0xff
a_114b81:
    call qword ptr [rip + d_18a690]
a_114b87:
    mov qword ptr [rip + d_189d60], 0
a_114b92:
    pop rax
a_114b93:
    pop rbx
a_114b94:
    pop rbp
a_114b95:
    pop r12
a_114b97:
    pop r13
a_114b99:
    pop r14
a_114b9b:
    pop r15
a_114b9d:
    ret
