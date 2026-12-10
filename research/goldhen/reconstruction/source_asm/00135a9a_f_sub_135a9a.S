/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_135a9a, "ax"
    .globl f_sub_135a9a
f_sub_135a9a:
    .globl a_135a9a
a_135a9a:
    endbr64
a_135a9e:
    test rdi, rdi
a_135aa1:
    .byte 0x0f, 0x84
    .long a_135b8c - . - 4
a_135aa7:
    push r13
a_135aa9:
    push r12
a_135aab:
    push rbp
a_135aac:
    push rbx
a_135aad:
    sub rsp, 0x468
a_135ab4:
    mov rax, qword ptr [rdi + 0x68]
a_135ab8:
    mov rbx, rdi
a_135abb:
    test rax, rax
a_135abe:
    .byte 0x74
    .byte (a_135ad5 - . - 1) & 0xff
a_135ac0:
    cmp qword ptr [rdi + 0x28], 0
a_135ac5:
    .byte 0x74
    .byte (a_135ad5 - . - 1) & 0xff
a_135ac7:
    cmp qword ptr [rdi + 0x30], 0
a_135acc:
    .byte 0x74
    .byte (a_135ad5 - . - 1) & 0xff
a_135ace:
    cmp qword ptr [rdi + 0x48], 0
a_135ad3:
    .byte 0x75
    .byte (a_135ade - . - 1) & 0xff
a_135ad5:
    mov dword ptr [rbx + 0x1c], 0x18
a_135adc:
    .byte 0xeb
    .byte (a_135b4c - . - 1) & 0xff
a_135ade:
    cmp dword ptr [rax + 0x64], 0
a_135ae2:
    mov r12d, esi
a_135ae5:
    .byte 0x75
    .byte (a_135b03 - . - 1) & 0xff
a_135ae7:
    cmp dword ptr [rdi + 0x10], 0xffff
a_135aee:
    .byte 0x76
    .byte (a_135af9 - . - 1) & 0xff
a_135af0:
    mov dword ptr [rbx + 0x1c], 0x1d
a_135af7:
    .byte 0xeb
    .byte (a_135b4c - . - 1) & 0xff
a_135af9:
    mov eax, 0xffffffff
a_135afe:
    cmp qword ptr [rdi], rax
a_135b01:
    .byte 0xeb
    .byte (a_135b0c - . - 1) & 0xff
a_135b03:
    mov edx, 0xfffffffe
a_135b08:
    cmp qword ptr [rax + 8], rdx
a_135b0c:
    .byte 0x77
    .byte (a_135af0 - . - 1) & 0xff
a_135b0e:
    mov r13d, r12d
a_135b11:
    xor ebp, ebp
a_135b13:
    and r13d, 0x1000
a_135b1a:
    .byte 0xeb
    .byte (a_135b2f - . - 1) & 0xff
a_135b1c:
    mov edx, r12d
a_135b1f:
    mov esi, ebp
a_135b21:
    mov rdi, rbx
a_135b24:
    call a_1351a6
a_135b29:
    test eax, eax
a_135b2b:
    .byte 0x74
    .byte (a_135b4c - . - 1) & 0xff
a_135b2d:
    inc ebp
a_135b2f:
    cmp dword ptr [rbx + 0x10], ebp
a_135b32:
    .byte 0x76
    .byte (a_135b79 - . - 1) & 0xff
a_135b34:
    test r13d, r13d
a_135b37:
    .byte 0x74
    .byte (a_135b1c - . - 1) & 0xff
a_135b39:
    lea rdx, [rsp + 8]
a_135b3e:
    mov esi, ebp
a_135b40:
    mov rdi, rbx
a_135b43:
    call a_134588
a_135b48:
    test eax, eax
a_135b4a:
    .byte 0x75
    .byte (a_135b50 - . - 1) & 0xff
a_135b4c:
    xor eax, eax
a_135b4e:
    .byte 0xeb
    .byte (a_135b7e - . - 1) & 0xff
a_135b50:
    xor ecx, ecx
a_135b52:
    xor edx, edx
a_135b54:
    lea rsi, [rsp + 0x58]
a_135b59:
    lea r8, [rsp + 4]
a_135b5e:
    mov rdi, rbx
a_135b61:
    call a_131239
a_135b66:
    test eax, eax
a_135b68:
    .byte 0x74
    .byte (a_135b4c - . - 1) & 0xff
a_135b6a:
    cmp dword ptr [rsp + 4], ebp
a_135b6e:
    .byte 0x74
    .byte (a_135b1c - . - 1) & 0xff
a_135b70:
    mov dword ptr [rbx + 0x1c], 0x1e
a_135b77:
    .byte 0xeb
    .byte (a_135b4c - . - 1) & 0xff
a_135b79:
    mov eax, 1
a_135b7e:
    add rsp, 0x468
a_135b85:
    pop rbx
a_135b86:
    pop rbp
a_135b87:
    pop r12
a_135b89:
    pop r13
a_135b8b:
    ret
a_135b8c:
    xor eax, eax
a_135b8e:
    ret
