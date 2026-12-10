/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_196db4, "ax"
    .globl f_binloader_gold_hen_bin_loader_load_196db4
f_binloader_gold_hen_bin_loader_load_196db4:
a_196db4:
    push r13
a_196db6:
    push r12
a_196db8:
    push rbp
a_196db9:
    push rbx
a_196dba:
    sub rsp, 0x118
a_196dc1:
    xor edx, edx
a_196dc3:
    lea rbp, [rsp + 0x10]
a_196dc8:
    mov dword ptr [rip + d_1992ec], 1
a_196dd2:
    mov ecx, 0x100
a_196dd7:
    mov esi, 0x100
a_196ddc:
    mfence
a_196ddf:
    mov r13d, edi
a_196de2:
    mov rdi, rbp
a_196de5:
    call a_1987e4
a_196dea:
    call qword ptr [rip + 0x2524]
a_196df0:
    test eax, eax
a_196df2:
    .byte 0x0f, 0x88
    .long a_196e8f - . - 4
a_196df8:
    mov rsi, rbp
a_196dfb:
    mov edi, 0xe
a_196e00:
    call qword ptr [rip + 0x251e]
a_196e06:
    test eax, eax
a_196e08:
    .byte 0x0f, 0x88
    .long a_196e8f - . - 4
a_196e0e:
    .byte 0x66, 0x0f, 0x1f, 0x44, 0x00, 0x00
a_196e14:
    mov r12, rsp
a_196e17:
    mov edx, 0x10
a_196e1c:
    mov rsi, rbp
a_196e1f:
    mov rdi, r12
a_196e22:
    call qword ptr [rip + 0x24f4]
a_196e28:
    call qword ptr [rip + d_199404]
a_196e2e:
    mov eax, dword ptr [rip + d_1994a0]
a_196e34:
    test eax, eax
a_196e36:
    .byte 0x75
    .byte (a_196e64 - . - 1) & 0xff
a_196e38:
    xor esi, esi
a_196e3a:
    lea r8, [rip + d_198a61]
a_196e41:
    mov ecx, 1
a_196e46:
    lea rdx, [rip + d_197b14]
a_196e4d:
    lea rdi, [rip + d_199494]
a_196e54:
    call qword ptr [rip + 0x25c2]
a_196e5a:
    test eax, eax
a_196e5c:
    .byte 0x0f, 0x84
    .long a_196f54 - . - 4
a_196e62:
    .byte 0x66, 0x90
a_196e64:
    test r13d, r13d
a_196e67:
    .byte 0x0f, 0x84
    .long a_196f1c - . - 4
a_196e6d:
    mov rdi, qword ptr [rip + d_199474]
a_196e74:
    mov esi, 0x1000000
a_196e79:
    call qword ptr [rip + d_19936c]
a_196e7f:
    xor eax, eax
a_196e81:
    add rsp, 0x118
a_196e88:
    pop rbx
a_196e89:
    pop rbp
a_196e8a:
    pop r12
a_196e8c:
    pop r13
a_196e8e:
    ret
a_196e8f:
    mov ebx, 5
a_196e94:
    mov edi, 1
a_196e99:
    call qword ptr [rip + 0x249d]
a_196e9f:
    xor edx, edx
a_196ea1:
    mov ecx, 0x100
a_196ea6:
    mov esi, 0x100
a_196eab:
    mov rdi, rbp
a_196eae:
    call a_1987e4
a_196eb3:
    call qword ptr [rip + 0x245b]
a_196eb9:
    test eax, eax
a_196ebb:
    .byte 0x78
    .byte (a_196ed3 - . - 1) & 0xff
a_196ebd:
    mov rsi, rbp
a_196ec0:
    mov edi, 0xe
a_196ec5:
    call qword ptr [rip + 0x2459]
a_196ecb:
    test eax, eax
a_196ecd:
    .byte 0x0f, 0x89
    .long a_196e14 - . - 4
a_196ed3:
    dec ebx
a_196ed5:
    .byte 0x75
    .byte (a_196e94 - . - 1) & 0xff
a_196ed7:
    test r13d, r13d
a_196eda:
    .byte 0x75
    .byte (a_196f00 - . - 1) & 0xff
a_196edc:
    mov esi, 0x100
a_196ee1:
    mov rdi, rbp
a_196ee4:
    lea rdx, [rip + d_198a14]
a_196eeb:
    xor eax, eax
a_196eed:
    call qword ptr [rip + 0x2419]
a_196ef3:
    mov rsi, rbp
a_196ef6:
    mov edi, 4
a_196efb:
    call a_198034
a_196f00:
    mov dword ptr [rip + d_1992ec], 0
a_196f0a:
    mfence
a_196f0d:
    mov eax, 0xffffffff
a_196f12:
    .byte 0xe9
    .long a_196e81 - . - 4
    .byte 0x0f, 0x1f, 0x44, 0x00, 0x00
a_196f1c:
    mov rdi, rbp
a_196f1f:
    mov r8d, 0x2382
a_196f25:
    mov rcx, r12
a_196f28:
    lea rdx, [rip + d_198a3c]
a_196f2f:
    mov esi, 0x100
a_196f34:
    xor eax, eax
a_196f36:
    call qword ptr [rip + 0x23d0]
a_196f3c:
    mov rsi, rbp
a_196f3f:
    mov edi, 4
a_196f44:
    call a_198034
a_196f49:
    .byte 0xe9
    .long a_196e6d - . - 4
    .byte 0x66, 0x0f, 0x1f, 0x44, 0x00, 0x00
a_196f54:
    test r13d, r13d
a_196f57:
    mov dword ptr [rip + d_1994a0], 1
a_196f61:
    .byte 0x0f, 0x85
    .long a_196e6d - . - 4
a_196f67:
    .byte 0xeb
    .byte (a_196f1c - . - 1) & 0xff
