/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_120930, "ax"
    .globl f_binloader_pay_loader_launch_pad_load
f_binloader_pay_loader_launch_pad_load:
a_120930:
    endbr64
a_120934:
    push r15
a_120936:
    push r14
a_120938:
    push r13
a_12093a:
    push r12
a_12093c:
    push rbp
a_12093d:
    push rbx
a_12093e:
    sub rsp, 0x758
a_120945:
    lea rsi, [rip + d_1878a5]
a_12094c:
    mov qword ptr [rsp + 0x18], rdi
a_120951:
    mov edx, 0x1e
a_120956:
    lea rdi, [rip + d_1878b9]
a_12095d:
    xor ebx, ebx
a_12095f:
    call a_1276ce
a_120964:
    xor ebp, ebp
a_120966:
    mov rdi, rax
a_120969:
    call a_127450
a_12096e:
    lea rdi, [rsp + 0x28]
a_120973:
    lea rsi, [rip + d_189988]
a_12097a:
    mov ecx, 0xa
a_12097f:
    mov qword ptr [rsp + 8], 0
a_120988:
    mov dword ptr [rsp + 4], 0
a_120990:
    .byte 0xf3, 0xa5
a_120992:
    mov rax, qword ptr [rsp + 8]
a_120997:
    mov rax, qword ptr [rsp + rax*8 + 0x28]
a_12099c:
    mov qword ptr [rsp + 0x10], rax
a_1209a1:
    mov rdi, rax
a_1209a4:
    call qword ptr [rip + d_18a500]
a_1209aa:
    test rax, rax
a_1209ad:
    mov r15, rax
a_1209b0:
    .byte 0x0f, 0x84
    .long a_120b30 - . - 4
a_1209b6:
    mov rdi, r15
a_1209b9:
    call qword ptr [rip + d_18a4f8]
a_1209bf:
    test rax, rax
a_1209c2:
    mov r12, rax
a_1209c5:
    .byte 0x0f, 0x84
    .long a_120b27 - . - 4
a_1209cb:
    cmp byte ptr [r12 + 8], 0
a_1209d1:
    .byte 0x74
    .byte (a_1209b6 - . - 1) & 0xff
a_1209d3:
    lea r13, [r12 + 8]
a_1209d8:
    lea rsi, [rip + d_187aad]
a_1209df:
    mov rdi, r13
a_1209e2:
    call qword ptr [rip + d_18a638]
a_1209e8:
    test eax, eax
a_1209ea:
    .byte 0x74
    .byte (a_1209b6 - . - 1) & 0xff
a_1209ec:
    lea rsi, [rip + d_1874f7]
a_1209f3:
    mov rdi, r13
a_1209f6:
    call qword ptr [rip + d_18a638]
a_1209fc:
    test eax, eax
a_1209fe:
    .byte 0x74
    .byte (a_1209b6 - . - 1) & 0xff
a_120a00:
    mov rcx, qword ptr [rsp + 0x10]
a_120a05:
    lea r14, [rsp + 0x450]
a_120a0d:
    xor eax, eax
a_120a0f:
    mov r8, r13
a_120a12:
    lea rdx, [rip + d_185051]
a_120a19:
    mov esi, 0x200
a_120a1e:
    mov rdi, r14
a_120a21:
    call qword ptr [rip + d_18a668]
a_120a27:
    mov al, byte ptr [r12 + 6]
a_120a2c:
    test al, al
a_120a2e:
    .byte 0x75
    .byte (a_120a59 - . - 1) & 0xff
a_120a30:
    lea rsi, [rsp + 0x250]
a_120a38:
    mov rdi, r14
a_120a3b:
    call a_11c054
a_120a40:
    test eax, eax
a_120a42:
    .byte 0x0f, 0x85
    .long a_1209b6 - . - 4
a_120a48:
    mov eax, dword ptr [rsp + 0x258]
a_120a4f:
    and ax, 0xf000
a_120a53:
    cmp ax, 0x8000
a_120a57:
    .byte 0xeb
    .byte (a_120a5b - . - 1) & 0xff
a_120a59:
    cmp al, 8
a_120a5b:
    .byte 0x0f, 0x85
    .long a_1209b6 - . - 4
a_120a61:
    mov rdi, r13
a_120a64:
    call qword ptr [rip + d_18a628]
a_120a6a:
    cmp rax, 4
a_120a6e:
    .byte 0x0f, 0x86
    .long a_1209b6 - . - 4
a_120a74:
    lea r12, [r13 + rax - 4]
a_120a79:
    lea rsi, [rip + d_184fb8]
a_120a80:
    mov rdi, r12
a_120a83:
    call qword ptr [rip + d_18a608]
a_120a89:
    test eax, eax
a_120a8b:
    .byte 0x75
    .byte (a_120a95 - . - 1) & 0xff
a_120a8d:
    cmp dword ptr [rsp + 4], ebx
a_120a91:
    .byte 0x7d
    .byte (a_120aae - . - 1) & 0xff
a_120a93:
    .byte 0xeb
    .byte (a_120ad6 - . - 1) & 0xff
a_120a95:
    lea rsi, [rip + d_184fa6]
a_120a9c:
    mov rdi, r12
a_120a9f:
    call qword ptr [rip + d_18a608]
a_120aa5:
    test eax, eax
a_120aa7:
    .byte 0x74
    .byte (a_120a8d - . - 1) & 0xff
a_120aa9:
    .byte 0xe9
    .long a_1209b6 - . - 4
a_120aae:
    test ebx, ebx
a_120ab0:
    .byte 0x74
    .byte (a_120ab6 - . - 1) & 0xff
a_120ab2:
    add ebx, ebx
a_120ab4:
    .byte 0xeb
    .byte (a_120abb - . - 1) & 0xff
a_120ab6:
    mov ebx, 0xa
a_120abb:
    movsxd rsi, ebx
a_120abe:
    mov rdi, rbp
a_120ac1:
    imul rsi, rsi, 0x300
a_120ac8:
    call qword ptr [rip + d_18a680]
a_120ace:
    test rax, rax
a_120ad1:
    .byte 0x74
    .byte (a_120b27 - . - 1) & 0xff
a_120ad3:
    mov rbp, rax
a_120ad6:
    movsxd r12, dword ptr [rsp + 4]
a_120adb:
    mov edx, 0xff
a_120ae0:
    mov rsi, r13
a_120ae3:
    imul r12, r12, 0x300
a_120aea:
    add r12, rbp
a_120aed:
    mov rdi, r12
a_120af0:
    call qword ptr [rip + d_18a618]
a_120af6:
    mov byte ptr [r12 + 0xff], 0
a_120aff:
    lea rdi, [r12 + 0x100]
a_120b07:
    mov edx, 0x1ff
a_120b0c:
    mov rsi, r14
a_120b0f:
    call qword ptr [rip + d_18a618]
a_120b15:
    mov byte ptr [r12 + 0x2ff], 0
a_120b1e:
    inc dword ptr [rsp + 4]
a_120b22:
    .byte 0xe9
    .long a_1209b6 - . - 4
a_120b27:
    mov rdi, r15
a_120b2a:
    call qword ptr [rip + d_18a4f0]
a_120b30:
    inc qword ptr [rsp + 8]
a_120b35:
    cmp qword ptr [rsp + 8], 5
a_120b3b:
    .byte 0x0f, 0x85
    .long a_120992 - . - 4
a_120b41:
    test rbp, rbp
a_120b44:
    .byte 0x0f, 0x84
    .long a_120cef - . - 4
a_120b4a:
    mov eax, dword ptr [rsp + 4]
a_120b4e:
    mov r15d, 1
a_120b54:
    test eax, eax
a_120b56:
    lea r13d, [rax - 1]
a_120b5a:
    .byte 0x0f, 0x8e
    .long a_120cef - . - 4
a_120b60:
    lea eax, [r15 - 1]
a_120b64:
    cmp r13d, eax
a_120b67:
    .byte 0x7e
    .byte (a_120bd4 - . - 1) & 0xff
a_120b69:
    mov eax, dword ptr [rsp + 4]
a_120b6d:
    mov r12, rbp
a_120b70:
    xor ebx, ebx
a_120b72:
    sub eax, r15d
a_120b75:
    mov dword ptr [rsp + 8], eax
a_120b79:
    cmp ebx, dword ptr [rsp + 8]
a_120b7d:
    .byte 0x7d
    .byte (a_120bcf - . - 1) & 0xff
a_120b7f:
    lea r14, [r12 + 0x300]
a_120b87:
    mov rdi, r12
a_120b8a:
    mov rsi, r14
a_120b8d:
    call qword ptr [rip + d_18a608]
a_120b93:
    test eax, eax
a_120b95:
    .byte 0x7e
    .byte (a_120bc8 - . - 1) & 0xff
a_120b97:
    lea rdi, [rsp + 0x450]
a_120b9f:
    mov ecx, 0xc0
a_120ba4:
    mov rsi, r12
a_120ba7:
    .byte 0xf3, 0xa5
a_120ba9:
    mov ecx, 0xc0
a_120bae:
    mov rdi, r12
a_120bb1:
    mov rsi, r14
a_120bb4:
    .byte 0xf3, 0xa5
a_120bb6:
    lea rsi, [rsp + 0x450]
a_120bbe:
    mov ecx, 0xc0
a_120bc3:
    mov rdi, r14
a_120bc6:
    .byte 0xf3, 0xa5
a_120bc8:
    inc ebx
a_120bca:
    mov r12, r14
a_120bcd:
    .byte 0xeb
    .byte (a_120b79 - . - 1) & 0xff
a_120bcf:
    inc r15d
a_120bd2:
    .byte 0xeb
    .byte (a_120b60 - . - 1) & 0xff
a_120bd4:
    lea rbx, [rbp + 0x100]
a_120bdb:
    xor r13d, r13d
a_120bde:
    lea r15, [rip + d_185706]
a_120be5:
    mov edx, 6
a_120bea:
    mov rsi, r15
a_120bed:
    mov rdi, rbx
a_120bf0:
    lea r14, [rsp + 0x250]
a_120bf8:
    call qword ptr [rip + d_18a630]
a_120bfe:
    lea r12, [rsp + 0x50]
a_120c03:
    mov r8, qword ptr [rip + d_18a668]
a_120c0a:
    test eax, eax
a_120c0c:
    mov rcx, rbx
a_120c0f:
    .byte 0x75
    .byte (a_120c29 - . - 1) & 0xff
a_120c11:
    lea rdx, [rip + d_18529b]
a_120c18:
    mov esi, 0x200
a_120c1d:
    mov rdi, r12
a_120c20:
    call r8
a_120c23:
    lea rcx, [rbx + 5]
a_120c27:
    .byte 0xeb
    .byte (a_120c40 - . - 1) & 0xff
a_120c29:
    lea rdx, [rip + d_1878d7]
a_120c30:
    mov esi, 0x200
a_120c35:
    mov rdi, r12
a_120c38:
    xor eax, eax
a_120c3a:
    call r8
a_120c3d:
    mov rcx, rbx
a_120c40:
    lea rdx, [rip + d_18529b]
a_120c47:
    mov esi, 0x200
a_120c4c:
    mov rdi, r14
a_120c4f:
    xor eax, eax
a_120c51:
    call qword ptr [rip + d_18a668]
a_120c57:
    lea rcx, [rsp + 0x450]
a_120c5f:
    mov rdi, rbx
a_120c62:
    mov rsi, rcx
a_120c65:
    mov qword ptr [rsp + 8], rcx
a_120c6a:
    call a_120752
a_120c6f:
    mov rcx, qword ptr [rsp + 8]
a_120c74:
    lea rsi, [rbx - 0x100]
a_120c7b:
    mov rdx, r14
a_120c7e:
    mov rdi, r12
a_120c81:
    inc r13d
a_120c84:
    add rbx, 0x300
a_120c8b:
    call a_126c58
a_120c90:
    mov rdi, rax
a_120c93:
    call a_127450
a_120c98:
    mov edi, 0x30
a_120c9d:
    call a_11c085
a_120ca2:
    mov rdi, qword ptr [rip + d_18a948]
a_120ca9:
    mov rsi, r12
a_120cac:
    mov dword ptr [rax], 0
a_120cb2:
    mov byte ptr [rax + 0x10], 1
a_120cb6:
    mov rdx, rax
a_120cb9:
    mov qword ptr [rax + 0x18], 0
a_120cc1:
    mov qword ptr [rax + 0x20], 0
a_120cc9:
    lea rax, [rip + d_1206b9]
a_120cd0:
    mov qword ptr [rdx + 0x28], rax
a_120cd4:
    call a_11bd1f
a_120cd9:
    cmp dword ptr [rsp + 4], r13d
a_120cde:
    .byte 0x0f, 0x8f
    .long a_120be5 - . - 4
a_120ce4:
    mov rdi, rbp
a_120ce7:
    call qword ptr [rip + d_18a690]
a_120ced:
    .byte 0xeb
    .byte (a_120d22 - . - 1) & 0xff
a_120cef:
    cmp dword ptr [rsp + 4], 0
a_120cf4:
    .byte 0x75
    .byte (a_120d22 - . - 1) & 0xff
a_120cf6:
    lea rdi, [rip + d_1878fc]
a_120cfd:
    lea rsi, [rip + d_1878de]
a_120d04:
    call a_126ffe
a_120d09:
    add rsp, 0x758
a_120d10:
    pop rbx
a_120d11:
    mov rdi, rax
a_120d14:
    pop rbp
a_120d15:
    pop r12
a_120d17:
    pop r13
a_120d19:
    pop r14
a_120d1b:
    pop r15
a_120d1d:
    jmp a_127450
a_120d22:
    mov rdi, qword ptr [rsp + 0x18]
a_120d27:
    add rsp, 0x758
a_120d2e:
    pop rbx
a_120d2f:
    mov esi, 1
a_120d34:
    pop rbp
a_120d35:
    pop r12
a_120d37:
    pop r13
a_120d39:
    pop r14
a_120d3b:
    pop r15
a_120d3d:
    jmp a_12081e
