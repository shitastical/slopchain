/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_132683, "ax"
    .globl f_sub_132683
f_sub_132683:
    .globl a_132683
a_132683:
    endbr64
a_132687:
    push r15
a_132689:
    push r14
a_13268b:
    push r13
a_13268d:
    push r12
a_13268f:
    push rbp
a_132690:
    push rbx
a_132691:
    sub rsp, 0xd8
a_132698:
    mov rbx, rdi
a_13269b:
    mov eax, dword ptr [rsp + 0x118]
a_1326a2:
    mov qword ptr [rsp + 0x20], rsi
a_1326a7:
    mov qword ptr [rsp + 0x38], rdx
a_1326ac:
    mov rbp, qword ptr [rdi]
a_1326af:
    mov qword ptr [rsp + 0x40], rcx
a_1326b4:
    mov qword ptr [rsp + 0x18], r8
a_1326b9:
    mov r12, r9
a_1326bc:
    mov dword ptr [rsp + 0x34], eax
a_1326c0:
    mov eax, dword ptr [rsp + 0x120]
a_1326c7:
    mov word ptr [rsp + 0x5c], 0
a_1326ce:
    mov word ptr [rsp + 0x5e], 0
a_1326d5:
    mov qword ptr [rsp + 0x68], 0
a_1326de:
    test eax, eax
a_1326e0:
    mov qword ptr [rsp + 0x70], 0
a_1326e9:
    .byte 0x79
    .byte (a_1326f0 - . - 1) & 0xff
a_1326eb:
    mov eax, 6
a_1326f0:
    mov ecx, eax
a_1326f2:
    and ecx, 0x20000
a_1326f8:
    sete dl
a_1326fb:
    mov dword ptr [rsp + 0x30], ecx
a_1326ff:
    movzx edx, dl
a_132702:
    bt eax, 0x10
a_132706:
    lea ecx, [rdx*8]
a_13270d:
    mov word ptr [rsp + 0x2c], cx
a_132712:
    .byte 0x72
    .byte (a_13271b - . - 1) & 0xff
a_132714:
    or word ptr [rsp + 0x2c], 0x800
a_13271b:
    mov r15, qword ptr [rbx + 0x68]
a_13271f:
    test r15, r15
a_132722:
    .byte 0x74
    .byte (a_13275b - . - 1) & 0xff
a_132724:
    cmp dword ptr [rbx + 0x14], 2
a_132728:
    .byte 0x75
    .byte (a_13275b - . - 1) & 0xff
a_13272a:
    cmp qword ptr [rsp + 0x20], 0
a_132730:
    .byte 0x74
    .byte (a_13275b - . - 1) & 0xff
a_132732:
    mov ecx, eax
a_132734:
    and ecx, 0xf
a_132737:
    cmp word ptr [rsp + 0x34], 0
a_13273d:
    mov dword ptr [rsp + 0x14], ecx
a_132741:
    setne cl
a_132744:
    cmp qword ptr [rsp + 0x110], 0
a_13274d:
    sete dl
a_132750:
    test cl, dl
a_132752:
    .byte 0x75
    .byte (a_13275b - . - 1) & 0xff
a_132754:
    cmp dword ptr [rsp + 0x14], 0xa
a_132759:
    .byte 0x76
    .byte (a_132767 - . - 1) & 0xff
a_13275b:
    mov dword ptr [rbx + 0x1c], 0x18
a_132762:
    .byte 0xe9
    .long a_132e02 - . - 4
a_132767:
    cmp dword ptr [r15 + 0x64], 0
a_13276c:
    .byte 0x75
    .byte (a_132782 - . - 1) & 0xff
a_13276e:
    mov edx, 0xffffffff
a_132773:
    cmp qword ptr [rsp + 0x18], rdx
a_132778:
    .byte 0x76
    .byte (a_132782 - . - 1) & 0xff
a_13277a:
    mov dword ptr [r15 + 0x64], 1
a_132782:
    and eax, 0x400
a_132787:
    mov r13d, eax
a_13278a:
    .byte 0x75
    .byte (a_13275b - . - 1) & 0xff
a_13278c:
    mov rax, qword ptr [rsp + 0x20]
a_132791:
    cmp byte ptr [rax], 0x2f
a_132794:
    .byte 0x74
    .byte (a_1327c7 - . - 1) & 0xff
a_132796:
    cmp dword ptr [r15 + 0x64], 0
a_13279b:
    mov eax, dword ptr [rbx + 0x10]
a_13279e:
    .byte 0x75
    .byte (a_1327d3 - . - 1) & 0xff
a_1327a0:
    cmp eax, 0xffff
a_1327a5:
    .byte 0x75
    .byte (a_1327af - . - 1) & 0xff
a_1327a7:
    mov dword ptr [r15 + 0x64], 1
a_1327af:
    mov rdi, qword ptr [rsp + 0x20]
a_1327b4:
    call qword ptr [rip + d_18a628]
a_1327ba:
    cmp rax, 0xffff
a_1327c0:
    mov qword ptr [rsp + 8], rax
a_1327c5:
    .byte 0x76
    .byte (a_1327e3 - . - 1) & 0xff
a_1327c7:
    mov dword ptr [rbx + 0x1c], 0x19
a_1327ce:
    .byte 0xe9
    .long a_132e02 - . - 4
a_1327d3:
    inc eax
a_1327d5:
    .byte 0x75
    .byte (a_1327af - . - 1) & 0xff
a_1327d7:
    mov dword ptr [rbx + 0x1c], 2
a_1327de:
    .byte 0xe9
    .long a_132e02 - . - 4
a_1327e3:
    mov rdi, rbx
a_1327e6:
    mov esi, 0xfffffffe
a_1327eb:
    call a_12be06
a_1327f0:
    mov rdx, qword ptr [r15 + 8]
a_1327f4:
    movzx ecx, word ptr [rsp + 0x34]
a_1327f9:
    mov r14d, eax
a_1327fc:
    lea rax, [rdx + rcx + 0x4a]
a_132801:
    add rax, qword ptr [rsp + 8]
a_132806:
    cmp rax, rsi
a_132809:
    .byte 0x76
    .byte (a_132817 - . - 1) & 0xff
a_13280b:
    mov dword ptr [rbx + 0x1c], 0xf
a_132812:
    .byte 0xe9
    .long a_132e02 - . - 4
a_132817:
    cmp dword ptr [r15 + 0x64], 0
a_13281c:
    .byte 0x75
    .byte (a_132860 - . - 1) & 0xff
a_13281e:
    mov esi, dword ptr [rsp + 0x148]
a_132825:
    mov eax, dword ptr [rsp + 0x138]
a_13282c:
    lea rax, [rsi + rax + 0x472]
a_132834:
    add rax, rcx
a_132837:
    add rax, qword ptr [rbx]
a_13283a:
    add rax, rdx
a_13283d:
    mov rdx, qword ptr [rsp + 8]
a_132842:
    add rdx, rdx
a_132845:
    add rax, rdx
a_132848:
    mov edx, r14d
a_13284b:
    add rax, rdx
a_13284e:
    mov edx, 0xffffffff
a_132853:
    cmp rax, rdx
a_132856:
    .byte 0x76
    .byte (a_132860 - . - 1) & 0xff
a_132858:
    mov dword ptr [r15 + 0x64], 1
a_132860:
    test r12, r12
a_132863:
    .byte 0x74
    .byte (a_132878 - . - 1) & 0xff
a_132865:
    mov rdi, qword ptr [r12]
a_132869:
    lea rdx, [rsp + 0x5e]
a_13286e:
    lea rsi, [rsp + 0x5c]
a_132873:
    call a_12ce37
a_132878:
    xor eax, eax
a_13287a:
    cmp qword ptr [rsp + 0x18], 3
a_132880:
    cmova eax, dword ptr [rsp + 0x14]
a_132885:
    mov edx, r14d
a_132888:
    mov rsi, rbp
a_13288b:
    mov rdi, rbx
a_13288e:
    mov dword ptr [rsp + 0x14], eax
a_132892:
    call a_12be1d
a_132897:
    test eax, eax
a_132899:
    .byte 0x0f, 0x84
    .long a_132b9c - . - 4
a_13289f:
    add r14, rbp
a_1328a2:
    cmp qword ptr [rsp + 0x18], 0
a_1328a8:
    mov qword ptr [rsp + 0x60], r14
a_1328ad:
    lea r12, [rsp + 0xb2]
a_1328b5:
    mov rdi, r12
a_1328b8:
    setne dl
a_1328bb:
    xor eax, eax
a_1328bd:
    cmp dword ptr [rsp + 0x14], 0
a_1328c2:
    setne al
a_1328c5:
    xor esi, esi
a_1328c7:
    and eax, edx
a_1328c9:
    mov edx, 0x1e
a_1328ce:
    shl eax, 3
a_1328d1:
    mov word ptr [rsp + 0x2e], ax
a_1328d6:
    call qword ptr [rip + d_18a650]
a_1328dc:
    mov eax, dword ptr [r15 + 0x64]
a_1328e0:
    test eax, eax
a_1328e2:
    .byte 0x0f, 0x84
    .long a_132a1d - . - 4
a_1328e8:
    mov eax, 0xfffffffe
a_1328ed:
    cmp qword ptr [rsp + 0x18], rax
a_1328f2:
    mov rdx, qword ptr [rsp + 0x60]
a_1328f7:
    .byte 0x77
    .byte (a_13290b - . - 1) & 0xff
a_1328f9:
    cmp rdx, rax
a_1328fc:
    .byte 0x77
    .byte (a_13292f - . - 1) & 0xff
a_1328fe:
    mov dword ptr [rsp + 0x28], 0
a_132906:
    xor r12d, r12d
a_132909:
    .byte 0xeb
    .byte (a_132961 - . - 1) & 0xff
a_13290b:
    cmp rdx, rax
a_13290e:
    lea rcx, [rsp + 0x60]
a_132913:
    mov eax, 0
a_132918:
    cmovbe rcx, rax
a_13291c:
    cmp dword ptr [rsp + 0x30], 0
a_132921:
    .byte 0x74
    .byte (a_132949 - . - 1) & 0xff
a_132923:
    lea rdx, [rsp + 0x70]
a_132928:
    lea rsi, [rsp + 0x68]
a_13292d:
    .byte 0xeb
    .byte (a_13293f - . - 1) & 0xff
a_13292f:
    cmp dword ptr [rsp + 0x30], 0
a_132934:
    lea rcx, [rsp + 0x60]
a_132939:
    .byte 0x74
    .byte (a_132949 - . - 1) & 0xff
a_13293b:
    xor edx, edx
a_13293d:
    xor esi, esi
a_13293f:
    lea r12, [rsp + 0x96]
a_132947:
    .byte 0xeb
    .byte (a_132955 - . - 1) & 0xff
a_132949:
    lea r12, [rsp + 0x96]
a_132951:
    xor edx, edx
a_132953:
    xor esi, esi
a_132955:
    mov rdi, r12
a_132958:
    call a_12bdb6
a_13295d:
    mov dword ptr [rsp + 0x28], eax
a_132961:
    movzx eax, word ptr [rsp + 0x5e]
a_132966:
    lea r15, [rsp + 0xb2]
a_13296e:
    mov edx, dword ptr [rsp + 0x28]
a_132972:
    xor r9d, r9d
a_132975:
    add edx, dword ptr [rsp + 0x138]
a_13297c:
    xor r8d, r8d
a_13297f:
    xor ecx, ecx
a_132981:
    push rax
a_132982:
    movzx eax, word ptr [rsp + 0x64]
a_132987:
    mov rdi, r15
a_13298a:
    movzx edx, dx
a_13298d:
    push rax
a_13298e:
    movzx eax, word ptr [rsp + 0x3c]
a_132993:
    push rax
a_132994:
    movzx eax, word ptr [rsp + 0x46]
a_132999:
    push rax
a_13299a:
    mov esi, dword ptr [rsp + 0x28]
a_13299e:
    call a_12c0a8
a_1329a3:
    add rsp, 0x20
a_1329a7:
    test eax, eax
a_1329a9:
    .byte 0x0f, 0x84
    .long a_132c5b - . - 4
a_1329af:
    mov rdi, qword ptr [rbx + 0x60]
a_1329b3:
    mov ecx, 0x1e
a_1329b8:
    mov rdx, r15
a_1329bb:
    mov rsi, r14
a_1329be:
    call qword ptr [rbx + 0x50]
a_1329c1:
    cmp rax, 0x1e
a_1329c5:
    .byte 0x0f, 0x85
    .long a_132b9c - . - 4
a_1329cb:
    add r14, 0x1e
a_1329cf:
    mov rdi, qword ptr [rbx + 0x60]
a_1329d3:
    mov rcx, qword ptr [rsp + 8]
a_1329d8:
    mov rsi, r14
a_1329db:
    mov rdx, qword ptr [rsp + 0x20]
a_1329e0:
    call qword ptr [rbx + 0x50]
a_1329e3:
    cmp rax, qword ptr [rsp + 8]
a_1329e8:
    .byte 0x0f, 0x85
    .long a_132b9c - . - 4
a_1329ee:
    add r14, qword ptr [rsp + 8]
a_1329f3:
    lea rdx, [rsp + 0x96]
a_1329fb:
    mov ebp, dword ptr [rsp + 0x28]
a_1329ff:
    mov rdi, qword ptr [rbx + 0x60]
a_132a03:
    mov rsi, r14
a_132a06:
    mov rcx, rbp
a_132a09:
    add r14, rbp
a_132a0c:
    call qword ptr [rbx + 0x50]
a_132a0f:
    cmp rbp, rax
a_132a12:
    .byte 0x0f, 0x85
    .long a_132b9c - . - 4
a_132a18:
    .byte 0xe9
    .long a_132aca - . - 4
a_132a1d:
    mov rcx, qword ptr [rsp + 0x70]
a_132a22:
    mov edx, 0xffffffff
a_132a27:
    or rcx, r14
a_132a2a:
    cmp rcx, rdx
a_132a2d:
    .byte 0x76
    .byte (a_132a3b - . - 1) & 0xff
a_132a2f:
    mov dword ptr [rbx + 0x1c], 0x1d
a_132a36:
    .byte 0xe9
    .long a_132fea - . - 4
a_132a3b:
    movzx eax, word ptr [rsp + 0x5e]
a_132a40:
    xor r9d, r9d
a_132a43:
    movzx edx, word ptr [rsp + 0x138]
a_132a4b:
    xor r8d, r8d
a_132a4e:
    xor ecx, ecx
a_132a50:
    mov rdi, r12
a_132a53:
    push rax
a_132a54:
    movzx eax, word ptr [rsp + 0x64]
a_132a59:
    push rax
a_132a5a:
    movzx eax, word ptr [rsp + 0x3c]
a_132a5f:
    push rax
a_132a60:
    movzx eax, word ptr [rsp + 0x46]
a_132a65:
    push rax
a_132a66:
    mov esi, dword ptr [rsp + 0x28]
a_132a6a:
    call a_12c0a8
a_132a6f:
    add rsp, 0x20
a_132a73:
    test eax, eax
a_132a75:
    .byte 0x0f, 0x84
    .long a_132c5b - . - 4
a_132a7b:
    mov rdi, qword ptr [rbx + 0x60]
a_132a7f:
    mov ecx, 0x1e
a_132a84:
    mov rdx, r12
a_132a87:
    mov rsi, r14
a_132a8a:
    call qword ptr [rbx + 0x50]
a_132a8d:
    cmp rax, 0x1e
a_132a91:
    .byte 0x0f, 0x85
    .long a_132b9c - . - 4
a_132a97:
    add r14, 0x1e
a_132a9b:
    mov rdi, qword ptr [rbx + 0x60]
a_132a9f:
    mov rcx, qword ptr [rsp + 8]
a_132aa4:
    mov rsi, r14
a_132aa7:
    mov rdx, qword ptr [rsp + 0x20]
a_132aac:
    call qword ptr [rbx + 0x50]
a_132aaf:
    cmp rax, qword ptr [rsp + 8]
a_132ab4:
    .byte 0x0f, 0x85
    .long a_132b9c - . - 4
a_132aba:
    add r14, qword ptr [rsp + 8]
a_132abf:
    mov dword ptr [rsp + 0x28], 0
a_132ac7:
    xor r12d, r12d
a_132aca:
    cmp dword ptr [rsp + 0x138], 0
a_132ad2:
    .byte 0x74
    .byte (a_132afc - . - 1) & 0xff
a_132ad4:
    mov ebp, dword ptr [rsp + 0x138]
a_132adb:
    mov rsi, r14
a_132ade:
    mov rdi, qword ptr [rbx + 0x60]
a_132ae2:
    mov rdx, qword ptr [rsp + 0x130]
a_132aea:
    mov rcx, rbp
a_132aed:
    call qword ptr [rbx + 0x50]
a_132af0:
    cmp rbp, rax
a_132af3:
    .byte 0x0f, 0x85
    .long a_132b9c - . - 4
a_132af9:
    add r14, rbp
a_132afc:
    cmp qword ptr [rsp + 0x18], 0
a_132b02:
    .byte 0x0f, 0x84
    .long a_132d6e - . - 4
a_132b08:
    mov rdi, qword ptr [rbx + 0x40]
a_132b0c:
    mov edx, 0x10000
a_132b11:
    mov esi, 1
a_132b16:
    call qword ptr [rbx + 0x28]
a_132b19:
    test rax, rax
a_132b1c:
    mov rbp, rax
a_132b1f:
    .byte 0x0f, 0x84
    .long a_132bf5 - . - 4
a_132b25:
    cmp dword ptr [rsp + 0x14], 0
a_132b2a:
    .byte 0x0f, 0x85
    .long a_132bd2 - . - 4
a_132b30:
    xor r13d, r13d
a_132b33:
    mov rdi, qword ptr [rsp + 0x40]
a_132b38:
    mov ecx, 0x10000
a_132b3d:
    mov rax, qword ptr [rsp + 0x38]
a_132b42:
    mov rdx, rbp
a_132b45:
    mov rsi, r13
a_132b48:
    call rax
a_132b4a:
    test rax, rax
a_132b4d:
    mov r15, rax
a_132b50:
    .byte 0x74
    .byte (a_132bc3 - . - 1) & 0xff
a_132b52:
    cmp rax, 0x10000
a_132b58:
    .byte 0x77
    .byte (a_132b64 - . - 1) & 0xff
a_132b5a:
    add r13, rax
a_132b5d:
    cmp r13, qword ptr [rsp + 0x18]
a_132b62:
    .byte 0x76
    .byte (a_132b7a - . - 1) & 0xff
a_132b64:
    mov rdi, qword ptr [rbx + 0x40]
a_132b68:
    mov rsi, rbp
a_132b6b:
    call qword ptr [rbx + 0x30]
a_132b6e:
    mov dword ptr [rbx + 0x1c], 0x14
a_132b75:
    .byte 0xe9
    .long a_132e02 - . - 4
a_132b7a:
    mov rdi, qword ptr [rbx + 0x60]
a_132b7e:
    mov rcx, rax
a_132b81:
    mov rdx, rbp
a_132b84:
    mov rsi, r14
a_132b87:
    call qword ptr [rbx + 0x50]
a_132b8a:
    cmp rax, r15
a_132b8d:
    mov r11, rax
a_132b90:
    .byte 0x74
    .byte (a_132ba8 - . - 1) & 0xff
a_132b92:
    mov rdi, qword ptr [rbx + 0x40]
a_132b96:
    mov rsi, rbp
a_132b99:
    call qword ptr [rbx + 0x30]
a_132b9c:
    mov dword ptr [rbx + 0x1c], 0x13
a_132ba3:
    .byte 0xe9
    .long a_132e02 - . - 4
a_132ba8:
    mov edi, dword ptr [rsp + 0x14]
a_132bac:
    mov rdx, rax
a_132baf:
    mov rsi, rbp
a_132bb2:
    add r14, r11
a_132bb5:
    call a_12d66b
a_132bba:
    mov dword ptr [rsp + 0x14], eax
a_132bbe:
    .byte 0xe9
    .long a_132b33 - . - 4
a_132bc3:
    mov qword ptr [rsp + 0x68], r13
a_132bc8:
    mov qword ptr [rsp + 0x70], r13
a_132bcd:
    .byte 0xe9
    .long a_132d5f - . - 4
a_132bd2:
    mov rdi, qword ptr [rbx + 0x40]
a_132bd6:
    mov edx, 0x4df78
a_132bdb:
    mov esi, 1
a_132be0:
    call qword ptr [rbx + 0x28]
a_132be3:
    test rax, rax
a_132be6:
    mov r13, rax
a_132be9:
    .byte 0x75
    .byte (a_132c01 - . - 1) & 0xff
a_132beb:
    mov rdi, qword ptr [rbx + 0x40]
a_132bef:
    mov rsi, rbp
a_132bf2:
    call qword ptr [rbx + 0x30]
a_132bf5:
    mov dword ptr [rbx + 0x1c], 0x10
a_132bfc:
    .byte 0xe9
    .long a_132e02 - . - 4
a_132c01:
    mov edi, dword ptr [rsp + 0x14]
a_132c05:
    xor edx, edx
a_132c07:
    mov esi, 0xfffffff1
a_132c0c:
    mov qword ptr [rsp + 0x80], r14
a_132c14:
    mov qword ptr [rsp + 0x78], rbx
a_132c19:
    mov qword ptr [rsp + 0x88], 0
a_132c25:
    call a_12e7eb
a_132c2a:
    lea rdx, [rsp + 0x78]
a_132c2f:
    lea rsi, [rip + d_12bd75]
a_132c36:
    mov ecx, eax
a_132c38:
    mov rdi, r13
a_132c3b:
    call a_12e478
a_132c40:
    test eax, eax
a_132c42:
    mov r14d, eax
a_132c45:
    .byte 0x74
    .byte (a_132c67 - . - 1) & 0xff
a_132c47:
    mov rdi, qword ptr [rbx + 0x40]
a_132c4b:
    mov rsi, r13
a_132c4e:
    call qword ptr [rbx + 0x30]
a_132c51:
    mov rdi, qword ptr [rbx + 0x40]
a_132c55:
    mov rsi, rbp
a_132c58:
    call qword ptr [rbx + 0x30]
a_132c5b:
    mov dword ptr [rbx + 0x1c], 0x1b
a_132c62:
    .byte 0xe9
    .long a_132e02 - . - 4
a_132c67:
    mov dword ptr [rsp + 0x14], 0
a_132c6f:
    xor esi, esi
a_132c71:
    mov qword ptr [rsp + 0x48], rsi
a_132c76:
    mov rdi, qword ptr [rsp + 0x40]
a_132c7b:
    mov rax, qword ptr [rsp + 0x38]
a_132c80:
    mov rdx, rbp
a_132c83:
    mov ecx, 0x10000
a_132c88:
    call rax
a_132c8a:
    mov rsi, qword ptr [rsp + 0x48]
a_132c8f:
    cmp rax, 0x10000
a_132c95:
    mov rdx, rax
a_132c98:
    .byte 0x77
    .byte (a_132ca5 - . - 1) & 0xff
a_132c9a:
    lea r15, [rsi + rax]
a_132c9e:
    cmp r15, qword ptr [rsp + 0x18]
a_132ca3:
    .byte 0x76
    .byte (a_132cb1 - . - 1) & 0xff
a_132ca5:
    mov dword ptr [rbx + 0x1c], 0x14
a_132cac:
    mov r15, rsi
a_132caf:
    .byte 0xeb
    .byte (a_132d27 - . - 1) & 0xff
a_132cb1:
    mov edi, dword ptr [rsp + 0x14]
a_132cb5:
    mov rsi, rbp
a_132cb8:
    mov qword ptr [rsp + 0x48], rax
a_132cbd:
    call a_12d66b
a_132cc2:
    mov rdx, qword ptr [rsp + 0x48]
a_132cc7:
    mov dword ptr [rsp + 0x14], eax
a_132ccb:
    mov rax, qword ptr [rbx + 0x58]
a_132ccf:
    test rax, rax
a_132cd2:
    .byte 0x75
    .byte (a_132cd8 - . - 1) & 0xff
a_132cd4:
    xor ecx, ecx
a_132cd6:
    .byte 0xeb
    .byte (a_132cf1 - . - 1) & 0xff
a_132cd8:
    mov rdi, qword ptr [rbx + 0x60]
a_132cdc:
    mov qword ptr [rsp + 0x48], rdx
a_132ce1:
    call rax
a_132ce3:
    mov rdx, qword ptr [rsp + 0x48]
a_132ce8:
    test eax, eax
a_132cea:
    .byte 0x74
    .byte (a_132cd4 - . - 1) & 0xff
a_132cec:
    mov ecx, 3
a_132cf1:
    test rdx, rdx
a_132cf4:
    mov eax, 4
a_132cf9:
    cmove ecx, eax
a_132cfc:
    mov rsi, rbp
a_132cff:
    mov rdi, r13
a_132d02:
    call a_12e454
a_132d07:
    cmp eax, 1
a_132d0a:
    .byte 0x74
    .byte (a_132d21 - . - 1) & 0xff
a_132d0c:
    test eax, eax
a_132d0e:
    .byte 0x75
    .byte (a_132d18 - . - 1) & 0xff
a_132d10:
    mov rsi, r15
a_132d13:
    .byte 0xe9
    .long a_132c71 - . - 4
a_132d18:
    mov dword ptr [rbx + 0x1c], 0xc
a_132d1f:
    .byte 0xeb
    .byte (a_132d27 - . - 1) & 0xff
a_132d21:
    mov r14d, 1
a_132d27:
    mov rdi, qword ptr [rbx + 0x40]
a_132d2b:
    mov rsi, r13
a_132d2e:
    call qword ptr [rbx + 0x30]
a_132d31:
    test r14d, r14d
a_132d34:
    .byte 0x75
    .byte (a_132d45 - . - 1) & 0xff
a_132d36:
    mov rdi, qword ptr [rbx + 0x40]
a_132d3a:
    mov rsi, rbp
a_132d3d:
    call qword ptr [rbx + 0x30]
a_132d40:
    .byte 0xe9
    .long a_132e02 - . - 4
a_132d45:
    mov rax, qword ptr [rsp + 0x88]
a_132d4d:
    mov qword ptr [rsp + 0x68], r15
a_132d52:
    mov r14, qword ptr [rsp + 0x80]
a_132d5a:
    mov qword ptr [rsp + 0x70], rax
a_132d5f:
    mov rdi, qword ptr [rbx + 0x40]
a_132d63:
    mov rsi, rbp
a_132d66:
    call qword ptr [rbx + 0x30]
a_132d69:
    mov r13d, dword ptr [rsp + 0x14]
a_132d6e:
    cmp dword ptr [rsp + 0x30], 0
a_132d73:
    .byte 0x0f, 0x85
    .long a_132e09 - . - 4
a_132d79:
    test r12, r12
a_132d7c:
    mov dword ptr [rsp + 0x78], 0x8074b50
a_132d84:
    mov dword ptr [rsp + 0x7c], r13d
a_132d89:
    mov edx, dword ptr [rsp + 0x70]
a_132d8d:
    mov rax, qword ptr [rsp + 0x70]
a_132d92:
    .byte 0x75
    .byte (a_132dc0 - . - 1) & 0xff
a_132d94:
    mov ecx, 0xffffffff
a_132d99:
    cmp rax, rcx
a_132d9c:
    .byte 0x76
    .byte (a_132da7 - . - 1) & 0xff
a_132d9e:
    mov dword ptr [rbx + 0x1c], 0x1d
a_132da5:
    .byte 0xeb
    .byte (a_132e02 - . - 1) & 0xff
a_132da7:
    mov eax, dword ptr [rsp + 0x68]
a_132dab:
    mov dword ptr [rsp + 0x80], edx
a_132db2:
    mov ebp, 0x10
a_132db7:
    mov dword ptr [rsp + 0x84], eax
a_132dbe:
    .byte 0xeb
    .byte (a_132dda - . - 1) & 0xff
a_132dc0:
    mov qword ptr [rsp + 0x80], rax
a_132dc8:
    mov rax, qword ptr [rsp + 0x68]
a_132dcd:
    mov ebp, 0x18
a_132dd2:
    mov qword ptr [rsp + 0x88], rax
a_132dda:
    mov rdi, qword ptr [rbx + 0x60]
a_132dde:
    lea rdx, [rsp + 0x78]
a_132de3:
    mov rcx, rbp
a_132de6:
    mov rsi, r14
a_132de9:
    call qword ptr [rbx + 0x50]
a_132dec:
    cmp rbp, rax
a_132def:
    .byte 0x75
    .byte (a_132e02 - . - 1) & 0xff
a_132df1:
    add r14, rbp
a_132df4:
    test r12, r12
a_132df7:
    .byte 0x0f, 0x85
    .long a_132f27 - . - 4
a_132dfd:
    .byte 0xe9
    .long a_132f60 - . - 4
a_132e02:
    xor eax, eax
a_132e04:
    .byte 0xe9
    .long a_132fea - . - 4
a_132e09:
    test r12, r12
a_132e0c:
    .byte 0x74
    .byte (a_132e47 - . - 1) & 0xff
a_132e0e:
    mov eax, 0xfffffffe
a_132e13:
    xor edx, edx
a_132e15:
    cmp qword ptr [rsp + 0x60], rax
a_132e1a:
    lea rcx, [rsp + 0x60]
a_132e1f:
    cmovbe rcx, rdx
a_132e23:
    xor esi, esi
a_132e25:
    cmp qword ptr [rsp + 0x18], rax
a_132e2a:
    .byte 0x76
    .byte (a_132e36 - . - 1) & 0xff
a_132e2c:
    lea rdx, [rsp + 0x70]
a_132e31:
    lea rsi, [rsp + 0x68]
a_132e36:
    lea rdi, [rsp + 0x96]
a_132e3e:
    call a_12bdb6
a_132e43:
    mov dword ptr [rsp + 0x28], eax
a_132e47:
    mov edx, 0xfffffffe
a_132e4c:
    cmp qword ptr [rsp + 0x18], rdx
a_132e51:
    mov r8d, 0xffffffff
a_132e57:
    movzx r9d, word ptr [rsp + 0x5e]
a_132e5d:
    movzx edi, word ptr [rsp + 0x5c]
a_132e62:
    mov rcx, r8
a_132e65:
    movzx esi, word ptr [rsp + 0x2c]
a_132e6a:
    movzx eax, word ptr [rsp + 0x2e]
a_132e6f:
    .byte 0x77
    .byte (a_132e7b - . - 1) & 0xff
a_132e71:
    mov r8, qword ptr [rsp + 0x70]
a_132e76:
    mov rcx, qword ptr [rsp + 0x68]
a_132e7b:
    mov edx, dword ptr [rsp + 0x28]
a_132e7f:
    lea r15, [rsp + 0xb2]
a_132e87:
    add edx, dword ptr [rsp + 0x138]
a_132e8e:
    push r9
a_132e90:
    push rdi
a_132e91:
    push rsi
a_132e92:
    push rax
a_132e93:
    mov esi, dword ptr [rsp + 0x28]
a_132e97:
    mov r9d, r13d
a_132e9a:
    movzx edx, dx
a_132e9d:
    mov rdi, r15
a_132ea0:
    call a_12c0a8
a_132ea5:
    add rsp, 0x20
a_132ea9:
    test eax, eax
a_132eab:
    .byte 0x0f, 0x84
    .long a_132c5b - . - 4
a_132eb1:
    mov rbp, qword ptr [rsp + 0x60]
a_132eb6:
    mov ecx, 0x1e
a_132ebb:
    mov rdi, qword ptr [rbx + 0x60]
a_132ebf:
    mov rdx, r15
a_132ec2:
    mov rsi, rbp
a_132ec5:
    call qword ptr [rbx + 0x50]
a_132ec8:
    cmp rax, 0x1e
a_132ecc:
    .byte 0x0f, 0x85
    .long a_132b9c - . - 4
a_132ed2:
    test r12, r12
a_132ed5:
    .byte 0x0f, 0x84
    .long a_132f60 - . - 4
a_132edb:
    add rbp, 0x1e
a_132edf:
    mov rdi, qword ptr [rbx + 0x60]
a_132ee3:
    mov rcx, qword ptr [rsp + 8]
a_132ee8:
    mov rsi, rbp
a_132eeb:
    mov rdx, qword ptr [rsp + 0x20]
a_132ef0:
    call qword ptr [rbx + 0x50]
a_132ef3:
    cmp rax, qword ptr [rsp + 8]
a_132ef8:
    .byte 0x0f, 0x85
    .long a_132b9c - . - 4
a_132efe:
    mov r15d, dword ptr [rsp + 0x28]
a_132f03:
    lea rdx, [rsp + 0x96]
a_132f0b:
    mov rax, qword ptr [rsp + 8]
a_132f10:
    mov rdi, qword ptr [rbx + 0x60]
a_132f14:
    mov rcx, r15
a_132f17:
    lea rsi, [rax + rbp]
a_132f1b:
    call qword ptr [rbx + 0x50]
a_132f1e:
    cmp r15, rax
a_132f21:
    .byte 0x0f, 0x85
    .long a_132b9c - . - 4
a_132f27:
    mov eax, 0xfffffffe
a_132f2c:
    xor edx, edx
a_132f2e:
    cmp qword ptr [rsp + 0x60], rax
a_132f33:
    lea rcx, [rsp + 0x60]
a_132f38:
    cmovbe rcx, rdx
a_132f3c:
    xor esi, esi
a_132f3e:
    cmp qword ptr [rsp + 0x68], rax
a_132f43:
    .byte 0x76
    .byte (a_132f4f - . - 1) & 0xff
a_132f45:
    lea rdx, [rsp + 0x70]
a_132f4a:
    lea rsi, [rsp + 0x68]
a_132f4f:
    lea rdi, [rsp + 0x96]
a_132f57:
    call a_12bdb6
a_132f5c:
    mov dword ptr [rsp + 0x28], eax
a_132f60:
    mov eax, dword ptr [rsp + 0x148]
a_132f67:
    mov rcx, r12
a_132f6a:
    mov rdi, rbx
a_132f6d:
    push rax
a_132f6e:
    push qword ptr [rsp + 0x148]
a_132f75:
    mov eax, dword ptr [rsp + 0x138]
a_132f7c:
    push rax
a_132f7d:
    push qword ptr [rsp + 0x78]
a_132f81:
    movzx eax, word ptr [rsp + 0x7e]
a_132f86:
    push rax
a_132f87:
    movzx eax, word ptr [rsp + 0x84]
a_132f8f:
    push rax
a_132f90:
    movzx eax, word ptr [rsp + 0x5c]
a_132f95:
    push rax
a_132f96:
    movzx eax, word ptr [rsp + 0x66]
a_132f9b:
    push rax
a_132f9c:
    push r13
a_132f9e:
    push qword ptr [rsp + 0xb8]
a_132fa5:
    push qword ptr [rsp + 0xb8]
a_132fac:
    movzx eax, word ptr [rsp + 0x8c]
a_132fb4:
    push rax
a_132fb5:
    mov r9, qword ptr [rsp + 0x170]
a_132fbd:
    movzx r8d, word ptr [rsp + 0x88]
a_132fc6:
    mov edx, dword ptr [rsp + 0x68]
a_132fca:
    mov rsi, qword ptr [rsp + 0x80]
a_132fd2:
    call a_12c172
a_132fd7:
    add rsp, 0x60
a_132fdb:
    test eax, eax
a_132fdd:
    .byte 0x74
    .byte (a_132fea - . - 1) & 0xff
a_132fdf:
    inc dword ptr [rbx + 0x10]
a_132fe2:
    mov qword ptr [rbx], r14
a_132fe5:
    mov eax, 1
a_132fea:
    add rsp, 0xd8
a_132ff1:
    pop rbx
a_132ff2:
    pop rbp
a_132ff3:
    pop r12
a_132ff5:
    pop r13
a_132ff7:
    pop r14
a_132ff9:
    pop r15
a_132ffb:
    ret
