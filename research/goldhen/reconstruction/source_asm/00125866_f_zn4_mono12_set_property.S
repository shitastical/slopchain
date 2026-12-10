/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_125866, "ax"
    .globl f_zn4_mono12_set_property
f_zn4_mono12_set_property:
a_125866:
    endbr64
a_12586a:
    push r13
a_12586c:
    push r12
a_12586e:
    push rbp
a_12586f:
    push rbx
a_125870:
    sub rsp, 0x78
a_125874:
    lea rbx, [rip + 0xa136d]
a_12587b:
    mov dword ptr [rsp + 8], 0xc00
a_125883:
    lea rsi, [rsp + 8]
a_125888:
    mov rdi, rbx
a_12588b:
    call qword ptr [rip + d_18a800]
a_125891:
    test eax, eax
a_125893:
    .byte 0x75
    .byte (a_1258f4 - . - 1) & 0xff
a_125895:
    cmp dword ptr [rsp + 8], 0
a_12589a:
    .byte 0x7e
    .byte (a_1258f4 - . - 1) & 0xff
a_12589c:
    mov dword ptr [rsp + 0xc], 0
a_1258a4:
    mov ebp, eax
a_1258a6:
    lea r13, [rip + d_188788]
a_1258ad:
    mov edi, dword ptr [rbx + 4]
a_1258b0:
    lea r12, [rsp + 0x30]
a_1258b5:
    mov rsi, r12
a_1258b8:
    call qword ptr [rip + d_18a7e8]
a_1258be:
    test eax, eax
a_1258c0:
    .byte 0x75
    .byte (a_1258e8 - . - 1) & 0xff
a_1258c2:
    lea rdx, [rsp + 0xc]
a_1258c7:
    mov rsi, r13
a_1258ca:
    mov rdi, r12
a_1258cd:
    call qword ptr [rip + d_18a588]
a_1258d3:
    dec eax
a_1258d5:
    .byte 0x75
    .byte (a_1258e8 - . - 1) & 0xff
a_1258d7:
    movsxd rax, dword ptr [rsp + 0xc]
a_1258dc:
    cmp eax, 7
a_1258df:
    .byte 0x7f
    .byte (a_1258e8 - . - 1) & 0xff
a_1258e1:
    mov edx, dword ptr [rbx + 4]
a_1258e4:
    mov dword ptr [rsp + rax*4 + 0x10], edx
a_1258e8:
    inc ebp
a_1258ea:
    add rbx, 0x28
a_1258ee:
    cmp dword ptr [rsp + 8], ebp
a_1258f2:
    .byte 0x7f
    .byte (a_1258ad - . - 1) & 0xff
a_1258f4:
    xor ebp, ebp
a_1258f6:
    lea r12, [rip + 0xbf3ff]
a_1258fd:
    mov al, byte ptr [rip + d_1899b0]
a_125903:
    test al, al
a_125905:
    .byte 0x0f, 0x84
    .long a_125ae5 - . - 4
a_12590b:
    cmp byte ptr [rip + d_18a2e8], 0
a_125912:
    .byte 0x75
    .byte (a_12592a - . - 1) & 0xff
a_125914:
    cmp byte ptr [rip + d_18a2e7], 0
a_12591b:
    .byte 0x75
    .byte (a_12592a - . - 1) & 0xff
a_12591d:
    cmp byte ptr [rip + d_18a2e4], 0
a_125924:
    .byte 0x0f, 0x84
    .long a_125a02 - . - 4
a_12592a:
    movsxd rax, ebp
a_12592d:
    lea rbx, [rip + d_18aba8]
a_125934:
    imul rax, rax, 0x1e018
a_12593b:
    lea r13, [rbx + rax]
a_12593f:
    lea rsi, [rbx + rax + 0x10]
a_125944:
    mov dword ptr [r13 + 0x10], 0xc00
a_12594c:
    lea rdi, [rbx + rax + 0x18]
a_125951:
    call qword ptr [rip + d_18a800]
a_125957:
    test eax, eax
a_125959:
    .byte 0x0f, 0x85
    .long a_125a02 - . - 4
a_12595f:
    mov eax, dword ptr [r13 + 0x10]
a_125963:
    xor ebp, 1
a_125966:
    mov rsi, r13
a_125969:
    mov edi, 4
a_12596e:
    mov dword ptr [rip + 0xbf3d4], eax
a_125974:
    call qword ptr [rip + d_18a808]
a_12597a:
    movsxd rax, ebp
a_12597d:
    imul rax, rax, 0x1e018
a_125984:
    lea rdx, [rbx + rax]
a_125988:
    cmp dword ptr [rdx + 0x10], 0
a_12598c:
    .byte 0x0f, 0x8e
    .long a_1258fd - . - 4
a_125992:
    lea rdi, [rsp + 0x10]
a_125997:
    lea rcx, [rip + 0xbf38a]
a_12599e:
    mov rsi, r13
a_1259a1:
    call a_1256d6
a_1259a6:
    vmovss xmm0, dword ptr [rip + 0xbf37a]
a_1259ae:
    vaddss xmm0, xmm0, dword ptr [rip + 0xbf376]
a_1259b6:
    vaddss xmm0, xmm0, dword ptr [rip + 0xbf372]
a_1259be:
    vaddss xmm0, xmm0, dword ptr [rip + 0xbf36e]
a_1259c6:
    vaddss xmm0, xmm0, dword ptr [rip + 0xbf36a]
a_1259ce:
    vaddss xmm0, xmm0, dword ptr [rip + 0xbf366]
a_1259d6:
    vaddss xmm0, xmm0, dword ptr [rip + 0xbf362]
a_1259de:
    vaddss xmm0, xmm0, dword ptr [rip + 0xbf35e]
a_1259e6:
    vmulss xmm0, xmm0, dword ptr [rip + d_1887c0]
a_1259ee:
    vmovss dword ptr [rip + 0xbf32a], xmm0
a_1259f6:
    call qword ptr [rip + d_18a7e0]
a_1259fc:
    mov dword ptr [rip + 0xbf2ea], eax
a_125a02:
    cmp byte ptr [rip + d_18a2e6], 0
a_125a09:
    .byte 0x74
    .byte (a_125a18 - . - 1) & 0xff
a_125a0b:
    lea rdi, [rip + 0xbf30a]
a_125a12:
    call qword ptr [rip + d_18a7f8]
a_125a18:
    cmp byte ptr [rip + d_18a2e5], 0
a_125a1f:
    .byte 0x74
    .byte (a_125a30 - . - 1) & 0xff
a_125a21:
    lea rsi, [rip + 0xbf2f0]
a_125a28:
    xor edi, edi
a_125a2a:
    call qword ptr [rip + d_18a7f0]
a_125a30:
    cmp byte ptr [rip + d_18a2ea], 0
a_125a37:
    .byte 0x74
    .byte (a_125a7b - . - 1) & 0xff
a_125a39:
    lea r8, [rip + 0xbf2d0]
a_125a40:
    mov esi, 1
a_125a45:
    lea rcx, [r8 - 4]
a_125a49:
    mov edi, 1
a_125a4e:
    lea rdx, [rcx - 4]
a_125a52:
    call a_125668
a_125a57:
    vcvtsi2ss xmm0, xmm0, dword ptr [rip + 0xbf2a9]
a_125a5f:
    vcvtsi2ss xmm1, xmm1, dword ptr [rip + 0xbf2a9]
a_125a67:
    vdivss xmm0, xmm0, xmm1
a_125a6b:
    vmulss xmm0, xmm0, dword ptr [rip + d_1887bc]
a_125a73:
    vmovss dword ptr [rip + 0xbf299], xmm0
a_125a7b:
    cmp byte ptr [rip + d_18a2e9], 0
a_125a82:
    .byte 0x74
    .byte (a_125ac6 - . - 1) & 0xff
a_125a84:
    lea r8, [rip + 0xbf275]
a_125a8b:
    mov rcx, r12
a_125a8e:
    lea rdx, [r12 - 4]
a_125a93:
    mov esi, 2
a_125a98:
    mov edi, 1
a_125a9d:
    call a_125668
a_125aa2:
    vcvtsi2ss xmm0, xmm0, dword ptr [rip + 0xbf24e]
a_125aaa:
    vcvtsi2ss xmm1, xmm1, dword ptr [rip + 0xbf24e]
a_125ab2:
    vdivss xmm0, xmm0, xmm1
a_125ab6:
    vmulss xmm0, xmm0, dword ptr [rip + d_1887bc]
a_125abe:
    vmovss dword ptr [rip + 0xbf23e], xmm0
a_125ac6:
    cmp byte ptr [rip + d_18974c], 0
a_125acd:
    .byte 0x74
    .byte (a_125ad5 - . - 1) & 0xff
a_125acf:
    call qword ptr [rip + d_18a6e0]
a_125ad5:
    mov edi, 2
a_125ada:
    call qword ptr [rip + d_18a898]
a_125ae0:
    .byte 0xe9
    .long a_1258fd - . - 4
a_125ae5:
    mov edi, dword ptr [rip + 0xbf1fd]
a_125aeb:
    test edi, edi
a_125aed:
    .byte 0x74
    .byte (a_125af5 - . - 1) & 0xff
a_125aef:
    call qword ptr [rip + d_18a6e8]
a_125af5:
    xor r12d, r12d
a_125af8:
    mov rdi, r12
a_125afb:
    call qword ptr [rip + d_18a7a8]
a_125b01:
    add rsp, 0x78
a_125b05:
    mov rax, r12
a_125b08:
    pop rbx
a_125b09:
    pop rbp
a_125b0a:
    pop r12
a_125b0c:
    pop r13
a_125b0e:
    ret
