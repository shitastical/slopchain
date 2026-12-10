/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_13794c, "ax"
    .globl f_sub_13794c
f_sub_13794c:
a_13794c:
    endbr64
a_137950:
    push r15
a_137952:
    push r14
a_137954:
    push r13
a_137956:
    push r12
a_137958:
    push rbp
a_137959:
    push rbx
a_13795a:
    sub rsp, 0x108
a_137961:
    test rdi, rdi
a_137964:
    .byte 0x75
    .byte (a_137971 - . - 1) & 0xff
a_137966:
    mov r14d, 0xffffffea
a_13796c:
    .byte 0xe9
    .long a_137b2e - . - 4
a_137971:
    mov r14, rdi
a_137974:
    mov r13, rsi
a_137977:
    mov r12, rdx
a_13797a:
    call qword ptr [rip + d_18a628]
a_137980:
    test rax, rax
a_137983:
    .byte 0x74
    .byte (a_137966 - . - 1) & 0xff
a_137985:
    lea rbp, [rsp + 0x18]
a_13798a:
    xor esi, esi
a_13798c:
    mov edx, 0x70
a_137991:
    mov rdi, rbp
a_137994:
    call qword ptr [rip + d_18a650]
a_13799a:
    xor edx, edx
a_13799c:
    mov rsi, r14
a_13799f:
    mov rdi, rbp
a_1379a2:
    or r14d, 0xffffffff
a_1379a6:
    call a_134093
a_1379ab:
    test eax, eax
a_1379ad:
    .byte 0x0f, 0x84
    .long a_137b2e - . - 4
a_1379b3:
    lea r14, [rsp + 0x88]
a_1379bb:
    mov edx, 0x78
a_1379c0:
    xor esi, esi
a_1379c2:
    mov rdi, r14
a_1379c5:
    call qword ptr [rip + d_18a650]
a_1379cb:
    xor ebx, ebx
a_1379cd:
    lea r15, [rip + d_188e82]
a_1379d4:
    cmp rbx, r12
a_1379d7:
    .byte 0x0f, 0x84
    .long a_137b13 - . - 4
a_1379dd:
    mov rdx, qword ptr [r13 + rbx*8]
a_1379e2:
    test rdx, rdx
a_1379e5:
    .byte 0x0f, 0x84
    .long a_137b18 - . - 4
a_1379eb:
    mov rdi, rdx
a_1379ee:
    mov rsi, r14
a_1379f1:
    mov qword ptr [rsp + 8], rdx
a_1379f6:
    call a_11c054
a_1379fb:
    mov rdx, qword ptr [rsp + 8]
a_137a00:
    test eax, eax
a_137a02:
    .byte 0x74
    .byte (a_137a0f - . - 1) & 0xff
a_137a04:
    mov r14d, 0xffffffed
a_137a0a:
    .byte 0xe9
    .long a_137b1e - . - 4
a_137a0f:
    mov ecx, dword ptr [rsp + 0x90]
a_137a16:
    mov esi, ecx
a_137a18:
    mov eax, ecx
a_137a1a:
    and si, 0xf000
a_137a1f:
    and ax, 0xfff
a_137a23:
    cmp si, 0x4000
a_137a28:
    .byte 0x75
    .byte (a_137a2f - . - 1) & 0xff
a_137a2a:
    or ah, 0x40
a_137a2d:
    .byte 0xeb
    .byte (a_137a80 - . - 1) & 0xff
a_137a2f:
    cmp si, 0x8000
a_137a34:
    .byte 0x74
    .byte (a_137a3f - . - 1) & 0xff
a_137a36:
    cmp si, 0xa000
a_137a3b:
    .byte 0x74
    .byte (a_137a4e - . - 1) & 0xff
a_137a3d:
    .byte 0xeb
    .byte (a_137a45 - . - 1) & 0xff
a_137a3f:
    or ax, 0x8000
a_137a43:
    .byte 0xeb
    .byte (a_137a80 - . - 1) & 0xff
a_137a45:
    cmp si, 0x6000
a_137a4a:
    .byte 0x74
    .byte (a_137a5d - . - 1) & 0xff
a_137a4c:
    .byte 0xeb
    .byte (a_137a54 - . - 1) & 0xff
a_137a4e:
    or ax, 0xa000
a_137a52:
    .byte 0xeb
    .byte (a_137a80 - . - 1) & 0xff
a_137a54:
    cmp si, 0x2000
a_137a59:
    .byte 0x74
    .byte (a_137a6b - . - 1) & 0xff
a_137a5b:
    .byte 0xeb
    .byte (a_137a62 - . - 1) & 0xff
a_137a5d:
    or ah, 0x60
a_137a60:
    .byte 0xeb
    .byte (a_137a80 - . - 1) & 0xff
a_137a62:
    cmp si, 0x1000
a_137a67:
    .byte 0x74
    .byte (a_137a7d - . - 1) & 0xff
a_137a69:
    .byte 0xeb
    .byte (a_137a70 - . - 1) & 0xff
a_137a6b:
    or ah, 0x20
a_137a6e:
    .byte 0xeb
    .byte (a_137a80 - . - 1) & 0xff
a_137a70:
    cmp si, 0xc000
a_137a75:
    .byte 0x75
    .byte (a_137a80 - . - 1) & 0xff
a_137a77:
    or ax, 0xc000
a_137a7b:
    .byte 0xeb
    .byte (a_137a80 - . - 1) & 0xff
a_137a7d:
    or ah, 0x10
a_137a80:
    shr cx, 7
a_137a84:
    shl eax, 0x10
a_137a87:
    xor ecx, 1
a_137a8a:
    and ecx, 1
a_137a8d:
    or eax, ecx
a_137a8f:
    cmp si, 0x4000
a_137a94:
    .byte 0x75
    .byte (a_137a99 - . - 1) & 0xff
a_137a96:
    or eax, 0x10
a_137a99:
    mov rsi, rdx
a_137a9c:
    mov rdi, rdx
a_137a9f:
    mov ecx, 1
a_137aa4:
    mov r8b, byte ptr [rdi]
a_137aa7:
    test r8b, r8b
a_137aaa:
    .byte 0x74
    .byte (a_137ac4 - . - 1) & 0xff
a_137aac:
    inc rdi
a_137aaf:
    cmp r8b, 0x5c
a_137ab3:
    .byte 0x74
    .byte (a_137abb - . - 1) & 0xff
a_137ab5:
    cmp r8b, 0x2f
a_137ab9:
    .byte 0x75
    .byte (a_137ac0 - . - 1) & 0xff
a_137abb:
    mov rsi, rdi
a_137abe:
    .byte 0xeb
    .byte (a_137aa4 - . - 1) & 0xff
a_137ac0:
    xor ecx, ecx
a_137ac2:
    .byte 0xeb
    .byte (a_137aa4 - . - 1) & 0xff
a_137ac4:
    cmp byte ptr [rsi], 0
a_137ac7:
    .byte 0x75
    .byte (a_137aeb - . - 1) & 0xff
a_137ac9:
    mov r8b, byte ptr [rdx]
a_137acc:
    cmp r8b, 0x2f
a_137ad0:
    sete dil
a_137ad4:
    cmp r8b, 0x5c
a_137ad8:
    sete r8b
a_137adc:
    or dil, r8b
a_137adf:
    .byte 0x74
    .byte (a_137aeb - . - 1) & 0xff
a_137ae1:
    and ecx, 1
a_137ae4:
    cmp cl, 1
a_137ae7:
    adc rsi, -1
a_137aeb:
    xor r8d, r8d
a_137aee:
    mov rdi, rbp
a_137af1:
    mov r9d, 6
a_137af7:
    push rcx
a_137af8:
    mov rcx, r15
a_137afb:
    push rax
a_137afc:
    call a_13303f
a_137b01:
    pop rsi
a_137b02:
    test eax, eax
a_137b04:
    pop rdi
a_137b05:
    .byte 0x0f, 0x84
    .long a_137a04 - . - 4
a_137b0b:
    inc rbx
a_137b0e:
    .byte 0xe9
    .long a_1379d4 - . - 4
a_137b13:
    xor r14d, r14d
a_137b16:
    .byte 0xeb
    .byte (a_137b1e - . - 1) & 0xff
a_137b18:
    mov r14d, 0xfffffffe
a_137b1e:
    mov rdi, rbp
a_137b21:
    call a_133c98
a_137b26:
    mov rdi, rbp
a_137b29:
    call a_133f6c
a_137b2e:
    add rsp, 0x108
a_137b35:
    mov eax, r14d
a_137b38:
    pop rbx
a_137b39:
    pop rbp
a_137b3a:
    pop r12
a_137b3c:
    pop r13
a_137b3e:
    pop r14
a_137b40:
    pop r15
a_137b42:
    ret
