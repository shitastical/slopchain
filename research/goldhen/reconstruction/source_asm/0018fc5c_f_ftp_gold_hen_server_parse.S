/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_18fc5c, "ax"
    .globl f_ftp_gold_hen_server_parse
f_ftp_gold_hen_server_parse:
a_18fc5c:
    endbr64
a_18fc60:
    push r15
a_18fc62:
    push r14
a_18fc64:
    push r13
a_18fc66:
    push r12
a_18fc68:
    push rbp
a_18fc69:
    push rbx
a_18fc6a:
    sub rsp, 0x18
a_18fc6e:
    lea rdx, [rip + 0x43c7]
a_18fc75:
    lea rax, [rip + 0x4228]
a_18fc7c:
    mov r13, rdi
a_18fc7f:
    lea rbp, [rip + d_193252]
a_18fc86:
    lea r15, [rip + d_193334]
a_18fc8d:
    lea r12, [rip + d_19365c]
a_18fc94:
    mov rbx, qword ptr [rax]
a_18fc97:
    xor eax, eax
a_18fc99:
    call qword ptr [rdx]
a_18fc9b:
    mov rdi, rax
a_18fc9e:
    call rbx
a_18fca0:
    lea rax, [rip + 0x4295]
a_18fca7:
    mov rdi, rbp
a_18fcaa:
    mov rbx, qword ptr [rax]
a_18fcad:
    lea rax, [rip + 0x43a8]
a_18fcb4:
    call qword ptr [rax]
a_18fcb6:
    mov edi, dword ptr [r13 + 8]
a_18fcba:
    mov rsi, rbp
a_18fcbd:
    mov rdx, rax
a_18fcc0:
    mov ecx, 0x20000
a_18fcc5:
    call rbx
a_18fcc7:
    lea rax, [rip + 0x42ee]
a_18fcce:
    mov qword ptr [rsp + 8], 0
a_18fcd7:
    mov edi, dword ptr [r13 + 8]
a_18fcdb:
    mov qword ptr [rsp], 0x12c
a_18fce3:
    mov rcx, rsp
a_18fce6:
    mov r8d, 0x10
a_18fcec:
    mov edx, 0x1006
a_18fcf1:
    mov esi, 0xffff
a_18fcf6:
    lea rbx, [r13 + 0x38]
a_18fcfa:
    call qword ptr [rax]
a_18fcfc:
    lea rbp, [rip + 0x42f1]
a_18fd03:
    nop
a_18fd04:
    mov edi, dword ptr [r13 + 8]
a_18fd08:
    xor ecx, ecx
a_18fd0a:
    mov edx, 0x4fe
a_18fd0f:
    mov rsi, rbx
a_18fd12:
    call qword ptr [rbp]
a_18fd15:
    cdqe
a_18fd17:
    test rax, rax
a_18fd1a:
    .byte 0x0f, 0x8e
    .long a_18fec0 - . - 4
a_18fd20:
    mov byte ptr [r13 + rax + 0x38], 0
a_18fd26:
    lea rax, [rip + 0x41df]
a_18fd2d:
    mov esi, 0xa
a_18fd32:
    mov rdi, rbx
a_18fd35:
    call qword ptr [rax]
a_18fd37:
    test rax, rax
a_18fd3a:
    .byte 0x0f, 0x84
    .long a_18fe92 - . - 4
a_18fd40:
    cmp byte ptr [rax - 1], 0xd
a_18fd44:
    mov byte ptr [rax], 0
a_18fd47:
    .byte 0x75
    .byte (a_18fd4d - . - 1) & 0xff
a_18fd49:
    mov byte ptr [rax - 1], 0
a_18fd4d:
    lea rax, [rip + 0x4318]
a_18fd54:
    mov esi, 0x20
a_18fd59:
    mov rdi, rbx
a_18fd5c:
    call qword ptr [rax]
a_18fd5e:
    test rax, rax
a_18fd61:
    mov qword ptr [r13 + 0x538], rax
a_18fd68:
    mov r9, rax
a_18fd6b:
    .byte 0x74
    .byte (a_18fd96 - . - 1) & 0xff
a_18fd6d:
    mov byte ptr [rax], 0
a_18fd70:
    mov rax, qword ptr [r13 + 0x538]
a_18fd77:
    lea r9, [rax + 1]
a_18fd7b:
    mov qword ptr [r13 + 0x538], r9
a_18fd82:
    cmp byte ptr [rax + 1], 0
a_18fd86:
    .byte 0x75
    .byte (a_18fd96 - . - 1) & 0xff
a_18fd88:
    mov qword ptr [r13 + 0x538], 0
a_18fd93:
    xor r9d, r9d
a_18fd96:
    mov r14, qword ptr [rip + d_193e44]
a_18fd9d:
    mov r8, qword ptr [r14]
a_18fda0:
    test r8, r8
a_18fda3:
    .byte 0x74
    .byte (a_18fdf8 - . - 1) & 0xff
a_18fda5:
    .byte 0x0f, 0x1f, 0x80, 0x00, 0x00, 0x00, 0x00
a_18fdac:
    xor ecx, ecx
a_18fdae:
    .byte 0xeb
    .byte (a_18fdbc - . - 1) & 0xff
    .byte 0x0f, 0x1f, 0x40, 0x00
a_18fdb4:
    inc rcx
a_18fdb7:
    test sil, sil
a_18fdba:
    .byte 0x74
    .byte (a_18fe2c - . - 1) & 0xff
a_18fdbc:
    movsx eax, byte ptr [r13 + rcx + 0x38]
a_18fdc2:
    lea edx, [rax - 0x41]
a_18fdc5:
    cmp edx, 0x19
a_18fdc8:
    .byte 0x77
    .byte (a_18fdcd - . - 1) & 0xff
a_18fdca:
    add eax, 0x20
a_18fdcd:
    movsx edx, byte ptr [r8 + rcx]
a_18fdd2:
    lea edi, [rdx - 0x41]
a_18fdd5:
    mov esi, edx
a_18fdd7:
    cmp edi, 0x19
a_18fdda:
    .byte 0x77
    .byte (a_18fddf - . - 1) & 0xff
a_18fddc:
    add edx, 0x20
a_18fddf:
    cmp edx, eax
a_18fde1:
    .byte 0x74
    .byte (a_18fdb4 - . - 1) & 0xff
a_18fde3:
    mov r8, qword ptr [r14 + 0x18]
a_18fde7:
    add r14, 0x18
a_18fdeb:
    prefetcht0 byte ptr [r14 + 0xf0]
a_18fdf3:
    test r8, r8
a_18fdf6:
    .byte 0x75
    .byte (a_18fdac - . - 1) & 0xff
a_18fdf8:
    lea rax, [rip + 0x413d]
a_18fdff:
    mov rdi, r12
a_18fe02:
    mov r14, qword ptr [rax]
a_18fe05:
    lea rax, [rip + 0x4250]
a_18fe0c:
    call qword ptr [rax]
a_18fe0e:
    mov edi, dword ptr [r13 + 8]
a_18fe12:
    mov ecx, 0x20000
a_18fe17:
    mov rdx, rax
a_18fe1a:
    mov rsi, r12
a_18fe1d:
    call r14
a_18fe20:
    .byte 0xe9
    .long a_18fd04 - . - 4
    .byte 0x0f, 0x1f, 0x80, 0x00, 0x00, 0x00, 0x00
a_18fe2c:
    test r9, r9
a_18fe2f:
    mov eax, dword ptr [r14 + 0x10]
a_18fe33:
    .byte 0x74
    .byte (a_18fe66 - . - 1) & 0xff
a_18fe35:
    test eax, eax
a_18fe37:
    .byte 0x75
    .byte (a_18fe6a - . - 1) & 0xff
a_18fe39:
    lea rax, [rip + 0x40fc]
a_18fe40:
    mov rdi, r15
a_18fe43:
    mov r14, qword ptr [rax]
a_18fe46:
    lea rax, [rip + 0x420f]
a_18fe4d:
    call qword ptr [rax]
a_18fe4f:
    mov edi, dword ptr [r13 + 8]
a_18fe53:
    mov ecx, 0x20000
a_18fe58:
    mov rdx, rax
a_18fe5b:
    mov rsi, r15
a_18fe5e:
    call r14
a_18fe61:
    .byte 0xe9
    .long a_18fd04 - . - 4
a_18fe66:
    dec eax
a_18fe68:
    .byte 0x74
    .byte (a_18fe39 - . - 1) & 0xff
a_18fe6a:
    mov rdi, r13
a_18fe6d:
    call qword ptr [r14 + 8]
a_18fe71:
    lea rax, [rip - 0x2e1c]
a_18fe78:
    cmp qword ptr [r14 + 8], rax
a_18fe7c:
    .byte 0x0f, 0x84
    .long a_18fd04 - . - 4
a_18fe82:
    mov qword ptr [r13 + 0xd40], 0
a_18fe8d:
    .byte 0xe9
    .long a_18fd04 - . - 4
a_18fe92:
    lea rax, [rip + 0x40a3]
a_18fe99:
    lea rbp, [rip + d_19362c]
a_18fea0:
    mov rdi, rbp
a_18fea3:
    mov rbx, qword ptr [rax]
a_18fea6:
    lea rax, [rip + 0x41af]
a_18fead:
    call qword ptr [rax]
a_18feaf:
    mov edi, dword ptr [r13 + 8]
a_18feb3:
    mov ecx, 0x20000
a_18feb8:
    mov rdx, rax
a_18febb:
    mov rsi, rbp
a_18febe:
    call rbx
a_18fec0:
    lea rax, [rip + 0x418d]
a_18fec7:
    lea rbp, [rip + d_193e4c]
a_18fece:
    mov rdi, rbp
a_18fed1:
    call qword ptr [rax]
a_18fed3:
    mov rdx, qword ptr [r13 + 0xd78]
a_18feda:
    test rdx, rdx
a_18fedd:
    .byte 0x74
    .byte (a_18feed - . - 1) & 0xff
a_18fedf:
    mov rax, qword ptr [r13 + 0xd70]
a_18fee6:
    mov qword ptr [rdx + 0xd70], rax
a_18feed:
    mov rax, qword ptr [r13 + 0xd70]
a_18fef4:
    test rax, rax
a_18fef7:
    .byte 0x74
    .byte (a_18ff00 - . - 1) & 0xff
a_18fef9:
    mov qword ptr [rax + 0xd78], rdx
a_18ff00:
    cmp r13, qword ptr [rip + 0x3f4d]
a_18ff07:
    .byte 0x74
    .byte (a_18ff64 - . - 1) & 0xff
a_18ff09:
    lea rax, [rip + 0x40c4]
a_18ff10:
    mov rdi, rbp
a_18ff13:
    call qword ptr [rax]
a_18ff15:
    lea rbx, [rip + 0x40a8]
a_18ff1c:
    mov edi, dword ptr [r13 + 8]
a_18ff20:
    call qword ptr [rbx]
a_18ff22:
    mov eax, dword ptr [r13 + 0x34]
a_18ff26:
    test eax, eax
a_18ff28:
    .byte 0x74
    .byte (a_18ff3f - . - 1) & 0xff
a_18ff2a:
    mov edi, dword ptr [r13 + 0xc]
a_18ff2e:
    call qword ptr [rbx]
a_18ff30:
    cmp dword ptr [r13 + 0x34], 2
a_18ff35:
    .byte 0x74
    .byte (a_18ff5c - . - 1) & 0xff
a_18ff37:
    mov dword ptr [r13 + 0x34], 0
a_18ff3f:
    lea rax, [rip + 0x4156]
a_18ff46:
    mov rdi, r13
a_18ff49:
    call qword ptr [rax]
a_18ff4b:
    add rsp, 0x18
a_18ff4f:
    xor eax, eax
a_18ff51:
    pop rbx
a_18ff52:
    pop rbp
a_18ff53:
    pop r12
a_18ff55:
    pop r13
a_18ff57:
    pop r14
a_18ff59:
    pop r15
a_18ff5b:
    ret
a_18ff5c:
    mov edi, dword ptr [r13 + 0x10]
a_18ff60:
    call qword ptr [rbx]
a_18ff62:
    .byte 0xeb
    .byte (a_18ff37 - . - 1) & 0xff
a_18ff64:
    mov qword ptr [rip + 0x3ee9], rax
a_18ff6b:
    .byte 0xeb
    .byte (a_18ff09 - . - 1) & 0xff
