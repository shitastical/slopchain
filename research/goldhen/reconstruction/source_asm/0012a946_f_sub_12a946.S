/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_12a946, "ax"
    .globl f_sub_12a946
f_sub_12a946:
    .globl a_12a946
a_12a946:
    push r14
a_12a948:
    push r13
a_12a94a:
    push r12
a_12a94c:
    push rbp
a_12a94d:
    push rbx
a_12a94e:
    xor r8d, r8d
a_12a951:
    sub rsp, 0x280
a_12a958:
    mov word ptr [rdi + 0x83ca], 1
a_12a961:
    mov rbx, rdi
a_12a964:
    mov ecx, 0xf
a_12a969:
    mov edx, 0x120
a_12a96e:
    xor esi, esi
a_12a970:
    call a_12a4e0
a_12a975:
    xor r8d, r8d
a_12a978:
    mov ecx, 0xf
a_12a97d:
    mov edx, 0x20
a_12a982:
    mov esi, 1
a_12a987:
    mov rdi, rbx
a_12a98a:
    call a_12a4e0
a_12a98f:
    mov eax, 0x11e
a_12a994:
    cmp byte ptr [rbx + rax + 0x8f49], 0
a_12a99c:
    mov r12d, eax
a_12a99f:
    .byte 0x75
    .byte (a_12a9b2 - . - 1) & 0xff
a_12a9a1:
    dec rax
a_12a9a4:
    cmp rax, 0x101
a_12a9aa:
    .byte 0x75
    .byte (a_12a994 - . - 1) & 0xff
a_12a9ac:
    mov r12d, 0x101
a_12a9b2:
    mov eax, 0x1e
a_12a9b7:
    cmp byte ptr [rbx + rax + 0x9069], 0
a_12a9bf:
    mov ebp, eax
a_12a9c1:
    .byte 0x75
    .byte (a_12a9d1 - . - 1) & 0xff
a_12a9c3:
    dec rax
a_12a9c6:
    cmp rax, 1
a_12a9ca:
    .byte 0x75
    .byte (a_12a9b7 - . - 1) & 0xff
a_12a9cc:
    mov ebp, 1
a_12a9d1:
    movsxd r13, r12d
a_12a9d4:
    mov r14, rsp
a_12a9d7:
    mov rdx, r13
a_12a9da:
    lea rsi, [rbx + 0x8f4a]
a_12a9e1:
    mov rdi, r14
a_12a9e4:
    call qword ptr [rip + d_18a658]
a_12a9ea:
    lea rdi, [r14 + r13]
a_12a9ee:
    movsxd rdx, ebp
a_12a9f1:
    lea rsi, [rbx + 0x906a]
a_12a9f8:
    lea r13d, [r12 + rbp]
a_12a9fc:
    call qword ptr [rip + d_18a658]
a_12aa02:
    lea rdi, [rbx + 0x864a]
a_12aa09:
    mov edx, 0x26
a_12aa0e:
    xor esi, esi
a_12aa10:
    call qword ptr [rip + d_18a650]
a_12aa16:
    xor r9d, r9d
a_12aa19:
    mov dil, 0xff
a_12aa1c:
    xor edx, edx
a_12aa1e:
    xor ecx, ecx
a_12aa20:
    xor eax, eax
a_12aa22:
    mov r8d, edi
a_12aa25:
    mov dil, byte ptr [r14 + r9]
a_12aa29:
    test dil, dil
a_12aa2c:
    .byte 0x0f, 0x85
    .long a_12aab2 - . - 4
a_12aa32:
    test edx, edx
a_12aa34:
    .byte 0x74
    .byte (a_12aa7e - . - 1) & 0xff
a_12aa36:
    cmp edx, 2
a_12aa39:
    .byte 0x77
    .byte (a_12aa5b - . - 1) & 0xff
a_12aa3b:
    movzx esi, r8b
a_12aa3f:
    add word ptr [rbx + rsi*2 + 0x864a], dx
a_12aa47:
    add edx, eax
a_12aa49:
    cmp eax, edx
a_12aa4b:
    .byte 0x74
    .byte (a_12aa7e - . - 1) & 0xff
a_12aa4d:
    mov esi, eax
a_12aa4f:
    inc eax
a_12aa51:
    mov byte ptr [rsp + rsi + 0x140], r8b
a_12aa59:
    .byte 0xeb
    .byte (a_12aa49 - . - 1) & 0xff
a_12aa5b:
    lea esi, [rax + 1]
a_12aa5e:
    mov r8d, eax
a_12aa61:
    sub edx, 3
a_12aa64:
    mov byte ptr [rsp + r8 + 0x140], 0x10
a_12aa6d:
    inc word ptr [rbx + 0x866a]
a_12aa74:
    mov byte ptr [rsp + rsi + 0x140], dl
a_12aa7b:
    add eax, 2
a_12aa7e:
    inc ecx
a_12aa80:
    xor edx, edx
a_12aa82:
    cmp ecx, 0x8a
a_12aa88:
    .byte 0x0f, 0x85
    .long a_12aba7 - . - 4
a_12aa8e:
    lea ecx, [rax + 1]
a_12aa91:
    mov esi, eax
a_12aa93:
    mov byte ptr [rsp + rsi + 0x140], 0x12
a_12aa9b:
    inc word ptr [rbx + 0x866e]
a_12aaa2:
    add eax, 2
a_12aaa5:
    mov byte ptr [rsp + rcx + 0x140], 0x7f
a_12aaad:
    .byte 0xe9
    .long a_12aba5 - . - 4
a_12aab2:
    test ecx, ecx
a_12aab4:
    mov esi, eax
a_12aab6:
    .byte 0x74
    .byte (a_12ab13 - . - 1) & 0xff
a_12aab8:
    cmp ecx, 2
a_12aabb:
    .byte 0x77
    .byte (a_12aad9 - . - 1) & 0xff
a_12aabd:
    add word ptr [rbx + 0x864a], cx
a_12aac4:
    lea esi, [rax + rcx]
a_12aac7:
    cmp eax, esi
a_12aac9:
    .byte 0x74
    .byte (a_12ab13 - . - 1) & 0xff
a_12aacb:
    mov ecx, eax
a_12aacd:
    inc eax
a_12aacf:
    mov byte ptr [rsp + rcx + 0x140], 0
a_12aad7:
    .byte 0xeb
    .byte (a_12aac7 - . - 1) & 0xff
a_12aad9:
    lea r10d, [rsi + 1]
a_12aadd:
    add esi, 2
a_12aae0:
    cmp ecx, 0xa
a_12aae3:
    .byte 0x77
    .byte (a_12aaf9 - . - 1) & 0xff
a_12aae5:
    mov byte ptr [rsp + rax + 0x140], 0x11
a_12aaed:
    inc word ptr [rbx + 0x866c]
a_12aaf4:
    lea eax, [rcx - 3]
a_12aaf7:
    .byte 0xeb
    .byte (a_12ab0b - . - 1) & 0xff
a_12aaf9:
    inc word ptr [rbx + 0x866e]
a_12ab00:
    mov byte ptr [rsp + rax + 0x140], 0x12
a_12ab08:
    lea eax, [rcx - 0xb]
a_12ab0b:
    mov byte ptr [rsp + r10 + 0x140], al
a_12ab13:
    cmp dil, r8b
a_12ab16:
    .byte 0x74
    .byte (a_12ab7b - . - 1) & 0xff
a_12ab18:
    test edx, edx
a_12ab1a:
    .byte 0x74
    .byte (a_12ab62 - . - 1) & 0xff
a_12ab1c:
    cmp edx, 2
a_12ab1f:
    .byte 0x77
    .byte (a_12ab41 - . - 1) & 0xff
a_12ab21:
    movzx eax, r8b
a_12ab25:
    add word ptr [rbx + rax*2 + 0x864a], dx
a_12ab2d:
    add edx, esi
a_12ab2f:
    cmp esi, edx
a_12ab31:
    .byte 0x74
    .byte (a_12ab62 - . - 1) & 0xff
a_12ab33:
    mov eax, esi
a_12ab35:
    inc esi
a_12ab37:
    mov byte ptr [rsp + rax + 0x140], r8b
a_12ab3f:
    .byte 0xeb
    .byte (a_12ab2f - . - 1) & 0xff
a_12ab41:
    mov eax, esi
a_12ab43:
    sub edx, 3
a_12ab46:
    mov byte ptr [rsp + rax + 0x140], 0x10
a_12ab4e:
    lea eax, [rsi + 1]
a_12ab51:
    inc word ptr [rbx + 0x866a]
a_12ab58:
    mov byte ptr [rsp + rax + 0x140], dl
a_12ab5f:
    add esi, 2
a_12ab62:
    movzx eax, dil
a_12ab66:
    mov byte ptr [rsp + rsi + 0x140], dil
a_12ab6e:
    inc word ptr [rbx + rax*2 + 0x864a]
a_12ab76:
    lea eax, [rsi + 1]
a_12ab79:
    .byte 0xeb
    .byte (a_12aba3 - . - 1) & 0xff
a_12ab7b:
    inc edx
a_12ab7d:
    mov eax, esi
a_12ab7f:
    cmp edx, 6
a_12ab82:
    .byte 0x75
    .byte (a_12aba5 - . - 1) & 0xff
a_12ab84:
    mov eax, esi
a_12ab86:
    lea edx, [rsi + 1]
a_12ab89:
    mov byte ptr [rsp + rax + 0x140], 0x10
a_12ab91:
    inc word ptr [rbx + 0x866a]
a_12ab98:
    lea eax, [rsi + 2]
a_12ab9b:
    mov byte ptr [rsp + rdx + 0x140], 3
a_12aba3:
    xor edx, edx
a_12aba5:
    xor ecx, ecx
a_12aba7:
    inc r9
a_12abaa:
    cmp r13d, r9d
a_12abad:
    .byte 0x0f, 0x87
    .long a_12aa22 - . - 4
a_12abb3:
    test edx, edx
a_12abb5:
    .byte 0x74
    .byte (a_12ac06 - . - 1) & 0xff
a_12abb7:
    cmp edx, 2
a_12abba:
    .byte 0x77
    .byte (a_12abe3 - . - 1) & 0xff
a_12abbc:
    movzx ecx, dil
a_12abc0:
    lea r13d, [rax + rdx]
a_12abc4:
    add word ptr [rbx + rcx*2 + 0x864a], dx
a_12abcc:
    cmp eax, r13d
a_12abcf:
    .byte 0x0f, 0x84
    .long a_12ac69 - . - 4
a_12abd5:
    mov edx, eax
a_12abd7:
    inc eax
a_12abd9:
    mov byte ptr [rsp + rdx + 0x140], dil
a_12abe1:
    .byte 0xeb
    .byte (a_12abcc - . - 1) & 0xff
a_12abe3:
    mov ecx, eax
a_12abe5:
    lea r13d, [rax + 2]
a_12abe9:
    sub edx, 3
a_12abec:
    inc eax
a_12abee:
    mov byte ptr [rsp + rcx + 0x140], 0x10
a_12abf6:
    inc word ptr [rbx + 0x866a]
a_12abfd:
    mov byte ptr [rsp + rax + 0x140], dl
a_12ac04:
    .byte 0xeb
    .byte (a_12ac69 - . - 1) & 0xff
a_12ac06:
    test ecx, ecx
a_12ac08:
    mov r13d, eax
a_12ac0b:
    .byte 0x74
    .byte (a_12ac69 - . - 1) & 0xff
a_12ac0d:
    cmp ecx, 2
a_12ac10:
    .byte 0x77
    .byte (a_12ac30 - . - 1) & 0xff
a_12ac12:
    add word ptr [rbx + 0x864a], cx
a_12ac19:
    lea r13d, [rax + rcx]
a_12ac1d:
    cmp eax, r13d
a_12ac20:
    .byte 0x74
    .byte (a_12ac69 - . - 1) & 0xff
a_12ac22:
    mov edx, eax
a_12ac24:
    inc eax
a_12ac26:
    mov byte ptr [rsp + rdx + 0x140], 0
a_12ac2e:
    .byte 0xeb
    .byte (a_12ac1d - . - 1) & 0xff
a_12ac30:
    add r13d, 2
a_12ac34:
    cmp ecx, 0xa
a_12ac37:
    lea edx, [rax + 1]
a_12ac3a:
    .byte 0x77
    .byte (a_12ac50 - . - 1) & 0xff
a_12ac3c:
    mov byte ptr [rsp + rax + 0x140], 0x11
a_12ac44:
    inc word ptr [rbx + 0x866c]
a_12ac4b:
    lea eax, [rcx - 3]
a_12ac4e:
    .byte 0xeb
    .byte (a_12ac62 - . - 1) & 0xff
a_12ac50:
    inc word ptr [rbx + 0x866e]
a_12ac57:
    mov byte ptr [rsp + rax + 0x140], 0x12
a_12ac5f:
    lea eax, [rcx - 0xb]
a_12ac62:
    mov byte ptr [rsp + rdx + 0x140], al
a_12ac69:
    mov ecx, 7
a_12ac6e:
    xor r8d, r8d
a_12ac71:
    mov edx, 0x13
a_12ac76:
    mov esi, 2
a_12ac7b:
    mov rdi, rbx
a_12ac7e:
    call a_12a4e0
a_12ac83:
    mov ecx, dword ptr [rbx + 0x5c]
a_12ac86:
    mov eax, 2
a_12ac8b:
    shl eax, cl
a_12ac8d:
    or dword ptr [rbx + 0x60], eax
a_12ac90:
    add ecx, 2
a_12ac93:
    cmp ecx, 7
a_12ac96:
    mov dword ptr [rbx + 0x5c], ecx
a_12ac99:
    mov edx, dword ptr [rbx + 0x60]
a_12ac9c:
    .byte 0x76
    .byte (a_12acbe - . - 1) & 0xff
a_12ac9e:
    mov rax, qword ptr [rbx + 0x40]
a_12aca2:
    cmp rax, qword ptr [rbx + 0x48]
a_12aca6:
    .byte 0x73
    .byte (a_12acb2 - . - 1) & 0xff
a_12aca8:
    lea rcx, [rax + 1]
a_12acac:
    mov qword ptr [rbx + 0x40], rcx
a_12acb0:
    mov byte ptr [rax], dl
a_12acb2:
    mov eax, dword ptr [rbx + 0x5c]
a_12acb5:
    shr dword ptr [rbx + 0x60], 8
a_12acb9:
    lea ecx, [rax - 8]
a_12acbc:
    .byte 0xeb
    .byte (a_12ac93 - . - 1) & 0xff
a_12acbe:
    sub r12d, 0x101
a_12acc5:
    shl r12d, cl
a_12acc8:
    add ecx, 5
a_12accb:
    or r12d, edx
a_12acce:
    mov dword ptr [rbx + 0x60], r12d
a_12acd2:
    cmp ecx, 7
a_12acd5:
    mov dword ptr [rbx + 0x5c], ecx
a_12acd8:
    mov edx, dword ptr [rbx + 0x60]
a_12acdb:
    .byte 0x76
    .byte (a_12acfd - . - 1) & 0xff
a_12acdd:
    mov rax, qword ptr [rbx + 0x40]
a_12ace1:
    cmp rax, qword ptr [rbx + 0x48]
a_12ace5:
    .byte 0x73
    .byte (a_12acf1 - . - 1) & 0xff
a_12ace7:
    lea rcx, [rax + 1]
a_12aceb:
    mov qword ptr [rbx + 0x40], rcx
a_12acef:
    mov byte ptr [rax], dl
a_12acf1:
    mov eax, dword ptr [rbx + 0x5c]
a_12acf4:
    shr dword ptr [rbx + 0x60], 8
a_12acf8:
    lea ecx, [rax - 8]
a_12acfb:
    .byte 0xeb
    .byte (a_12acd2 - . - 1) & 0xff
a_12acfd:
    dec ebp
a_12acff:
    shl ebp, cl
a_12ad01:
    add ecx, 5
a_12ad04:
    or ebp, edx
a_12ad06:
    mov dword ptr [rbx + 0x60], ebp
a_12ad09:
    cmp ecx, 7
a_12ad0c:
    mov dword ptr [rbx + 0x5c], ecx
a_12ad0f:
    mov esi, dword ptr [rbx + 0x60]
a_12ad12:
    .byte 0x76
    .byte (a_12ad35 - . - 1) & 0xff
a_12ad14:
    mov rax, qword ptr [rbx + 0x40]
a_12ad18:
    cmp rax, qword ptr [rbx + 0x48]
a_12ad1c:
    .byte 0x73
    .byte (a_12ad29 - . - 1) & 0xff
a_12ad1e:
    lea rdx, [rax + 1]
a_12ad22:
    mov qword ptr [rbx + 0x40], rdx
a_12ad26:
    mov byte ptr [rax], sil
a_12ad29:
    mov eax, dword ptr [rbx + 0x5c]
a_12ad2c:
    shr dword ptr [rbx + 0x60], 8
a_12ad30:
    lea ecx, [rax - 8]
a_12ad33:
    .byte 0xeb
    .byte (a_12ad09 - . - 1) & 0xff
a_12ad35:
    mov edx, 0x12
a_12ad3a:
    lea rdi, [rip + d_184098]
a_12ad41:
    movzx r8d, byte ptr [rdi + rdx]
a_12ad46:
    mov eax, edx
a_12ad48:
    cmp byte ptr [rbx + r8 + 0x918a], 0
a_12ad51:
    .byte 0x75
    .byte (a_12ad5c - . - 1) & 0xff
a_12ad53:
    sub rdx, 1
a_12ad57:
    .byte 0x73
    .byte (a_12ad41 - . - 1) & 0xff
a_12ad59:
    or eax, 0xffffffff
a_12ad5c:
    mov edx, 3
a_12ad61:
    cmp eax, edx
a_12ad63:
    cmovl eax, edx
a_12ad66:
    lea edx, [rax - 3]
a_12ad69:
    shl edx, cl
a_12ad6b:
    add ecx, 4
a_12ad6e:
    or edx, esi
a_12ad70:
    mov dword ptr [rbx + 0x60], edx
a_12ad73:
    cmp ecx, 7
a_12ad76:
    mov dword ptr [rbx + 0x5c], ecx
a_12ad79:
    .byte 0x76
    .byte (a_12ad9e - . - 1) & 0xff
a_12ad7b:
    mov rdx, qword ptr [rbx + 0x40]
a_12ad7f:
    cmp rdx, qword ptr [rbx + 0x48]
a_12ad83:
    .byte 0x73
    .byte (a_12ad92 - . - 1) & 0xff
a_12ad85:
    mov ecx, dword ptr [rbx + 0x60]
a_12ad88:
    lea rsi, [rdx + 1]
a_12ad8c:
    mov qword ptr [rbx + 0x40], rsi
a_12ad90:
    mov byte ptr [rdx], cl
a_12ad92:
    mov esi, dword ptr [rbx + 0x5c]
a_12ad95:
    shr dword ptr [rbx + 0x60], 8
a_12ad99:
    lea ecx, [rsi - 8]
a_12ad9c:
    .byte 0xeb
    .byte (a_12ad73 - . - 1) & 0xff
a_12ad9e:
    xor edx, edx
a_12ada0:
    movzx esi, byte ptr [rdi + rdx]
a_12ada4:
    mov ecx, dword ptr [rbx + 0x5c]
a_12ada7:
    movzx esi, byte ptr [rbx + rsi + 0x918a]
a_12adaf:
    shl esi, cl
a_12adb1:
    or dword ptr [rbx + 0x60], esi
a_12adb4:
    add ecx, 3
a_12adb7:
    cmp ecx, 7
a_12adba:
    mov dword ptr [rbx + 0x5c], ecx
a_12adbd:
    .byte 0x76
    .byte (a_12ade3 - . - 1) & 0xff
a_12adbf:
    mov rcx, qword ptr [rbx + 0x40]
a_12adc3:
    cmp rcx, qword ptr [rbx + 0x48]
a_12adc7:
    .byte 0x73
    .byte (a_12add7 - . - 1) & 0xff
a_12adc9:
    mov esi, dword ptr [rbx + 0x60]
a_12adcc:
    lea r8, [rcx + 1]
a_12add0:
    mov qword ptr [rbx + 0x40], r8
a_12add4:
    mov byte ptr [rcx], sil
a_12add7:
    mov esi, dword ptr [rbx + 0x5c]
a_12adda:
    shr dword ptr [rbx + 0x60], 8
a_12adde:
    lea ecx, [rsi - 8]
a_12ade1:
    .byte 0xeb
    .byte (a_12adb7 - . - 1) & 0xff
a_12ade3:
    inc rdx
a_12ade6:
    cmp eax, edx
a_12ade8:
    .byte 0x7d
    .byte (a_12ada0 - . - 1) & 0xff
a_12adea:
    xor edx, edx
a_12adec:
    lea rdi, [rsp + 0x140]
a_12adf4:
    lea r8, [rip + d_188e74]
a_12adfb:
    mov eax, edx
a_12adfd:
    add rax, rdi
a_12ae00:
    cmp r13d, edx
a_12ae03:
    .byte 0x0f, 0x86
    .long a_12aeb7 - . - 4
a_12ae09:
    movzx esi, byte ptr [rax]
a_12ae0c:
    lea r9d, [rdx + 1]
a_12ae10:
    mov ecx, dword ptr [rbx + 0x5c]
a_12ae13:
    movzx r11d, byte ptr [rbx + rsi + 0x918a]
a_12ae1c:
    mov r10, rsi
a_12ae1f:
    movzx esi, word ptr [rbx + rsi*2 + 0x8d0a]
a_12ae27:
    shl esi, cl
a_12ae29:
    or dword ptr [rbx + 0x60], esi
a_12ae2c:
    add ecx, r11d
a_12ae2f:
    cmp ecx, 7
a_12ae32:
    mov dword ptr [rbx + 0x5c], ecx
a_12ae35:
    .byte 0x76
    .byte (a_12ae5b - . - 1) & 0xff
a_12ae37:
    mov rcx, qword ptr [rbx + 0x40]
a_12ae3b:
    cmp rcx, qword ptr [rbx + 0x48]
a_12ae3f:
    .byte 0x73
    .byte (a_12ae4f - . - 1) & 0xff
a_12ae41:
    mov esi, dword ptr [rbx + 0x60]
a_12ae44:
    lea r11, [rcx + 1]
a_12ae48:
    mov qword ptr [rbx + 0x40], r11
a_12ae4c:
    mov byte ptr [rcx], sil
a_12ae4f:
    mov esi, dword ptr [rbx + 0x5c]
a_12ae52:
    shr dword ptr [rbx + 0x60], 8
a_12ae56:
    lea ecx, [rsi - 8]
a_12ae59:
    .byte 0xeb
    .byte (a_12ae2f - . - 1) & 0xff
a_12ae5b:
    inc rax
a_12ae5e:
    cmp r10d, 0xf
a_12ae62:
    .byte 0x76
    .byte (a_12aeaf - . - 1) & 0xff
a_12ae64:
    movzx esi, byte ptr [rsp + r9 + 0x140]
a_12ae6d:
    lea eax, [r10 - 0x10]
a_12ae71:
    movsx eax, byte ptr [r8 + rax]
a_12ae76:
    add edx, 2
a_12ae79:
    shl esi, cl
a_12ae7b:
    or dword ptr [rbx + 0x60], esi
a_12ae7e:
    add eax, ecx
a_12ae80:
    cmp eax, 7
a_12ae83:
    mov dword ptr [rbx + 0x5c], eax
a_12ae86:
    .byte 0x0f, 0x86
    .long a_12adfb - . - 4
a_12ae8c:
    mov rax, qword ptr [rbx + 0x40]
a_12ae90:
    cmp rax, qword ptr [rbx + 0x48]
a_12ae94:
    .byte 0x73
    .byte (a_12aea3 - . - 1) & 0xff
a_12ae96:
    mov ecx, dword ptr [rbx + 0x60]
a_12ae99:
    lea rsi, [rax + 1]
a_12ae9d:
    mov qword ptr [rbx + 0x40], rsi
a_12aea1:
    mov byte ptr [rax], cl
a_12aea3:
    mov eax, dword ptr [rbx + 0x5c]
a_12aea6:
    shr dword ptr [rbx + 0x60], 8
a_12aeaa:
    sub eax, 8
a_12aead:
    .byte 0xeb
    .byte (a_12ae80 - . - 1) & 0xff
a_12aeaf:
    mov edx, r9d
a_12aeb2:
    .byte 0xe9
    .long a_12ae00 - . - 4
a_12aeb7:
    add rsp, 0x280
a_12aebe:
    pop rbx
a_12aebf:
    pop rbp
a_12aec0:
    pop r12
a_12aec2:
    pop r13
a_12aec4:
    pop r14
a_12aec6:
    ret
