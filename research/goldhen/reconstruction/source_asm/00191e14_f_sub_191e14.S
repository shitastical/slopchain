/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_191e14, "ax"
    .globl f_sub_191e14
f_sub_191e14:
    .globl a_191e14
a_191e14:
    endbr64
a_191e18:
    mov eax, dword ptr [rip + 0x2056]
a_191e1e:
    test eax, eax
a_191e20:
    .byte 0x0f, 0x85
    .long a_191ebf - . - 4
a_191e26:
    lea rax, [rip + 0x20c7]
a_191e2d:
    push r12
a_191e2f:
    mov word ptr [rip + 0x2036], si
a_191e36:
    push rbp
a_191e37:
    mov rsi, rdi
a_191e3a:
    push rbx
a_191e3b:
    mov r12, rdx
a_191e3e:
    mov edi, 2
a_191e43:
    lea rdx, [rip + 0x2026]
a_191e4a:
    call qword ptr [rax]
a_191e4c:
    test eax, eax
a_191e4e:
    .byte 0x74
    .byte (a_191eb8 - . - 1) & 0xff
a_191e50:
    lea rax, [rip + 0x2105]
a_191e57:
    lea rbx, [rip + d_19320d]
a_191e5e:
    lea rbp, [rip + d_193e4c]
a_191e65:
    xor esi, esi
a_191e67:
    mov rdx, rbx
a_191e6a:
    mov rdi, rbp
a_191e6d:
    call qword ptr [rax]
a_191e6f:
    test eax, eax
a_191e71:
    .byte 0x75
    .byte (a_191eb8 - . - 1) & 0xff
a_191e73:
    lea rax, [rip + 0x21d2]
a_191e7a:
    xor esi, esi
a_191e7c:
    mov r8, rbx
a_191e7f:
    mov rcx, r12
a_191e82:
    lea rdx, [rip - 0x3b25]
a_191e89:
    lea rdi, [rip + 0x1fd4]
a_191e90:
    call qword ptr [rax]
a_191e92:
    test eax, eax
a_191e94:
    .byte 0x75
    .byte (a_191eac - . - 1) & 0xff
a_191e96:
    mov dword ptr [rip + 0x1fd4], 1
a_191ea0:
    pop rbx
a_191ea1:
    pop rbp
a_191ea2:
    pop r12
a_191ea4:
    ret
    .byte 0x0f, 0x1f, 0x80, 0x00, 0x00, 0x00, 0x00
a_191eac:
    lea rax, [rip + 0x1fd1]
a_191eb3:
    mov rdi, rbp
a_191eb6:
    call qword ptr [rax]
a_191eb8:
    mov eax, 0xffffffff
a_191ebd:
    .byte 0xeb
    .byte (a_191ea0 - . - 1) & 0xff
a_191ebf:
    or eax, 0xffffffff
a_191ec2:
    ret
