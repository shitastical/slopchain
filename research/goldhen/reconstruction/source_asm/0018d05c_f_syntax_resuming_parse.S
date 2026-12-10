/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_18d05c, "ax"
    .globl f_syntax_resuming_parse
f_syntax_resuming_parse:
a_18d05c:
    endbr64
a_18d060:
    push r12
a_18d062:
    push rbp
a_18d063:
    push rbx
a_18d064:
    mov rbx, rdi
a_18d067:
    sub rsp, 0x510
a_18d06e:
    lea rcx, [rip + 0x6f27]
a_18d075:
    mov rdi, qword ptr [rdi + 0x538]
a_18d07c:
    xor eax, eax
a_18d07e:
    lea rdx, [rsp + 8]
a_18d083:
    lea rsi, [rip + d_192f65]
a_18d08a:
    call qword ptr [rcx]
a_18d08c:
    dec eax
a_18d08e:
    .byte 0x74
    .byte (a_18d0cc - . - 1) & 0xff
a_18d090:
    lea rax, [rip + 0x6ea5]
a_18d097:
    lea rbp, [rip + d_193334]
a_18d09e:
    mov r12, qword ptr [rax]
a_18d0a1:
    lea rax, [rip + 0x6fb4]
a_18d0a8:
    mov rdi, rbp
a_18d0ab:
    call qword ptr [rax]
a_18d0ad:
    mov edi, dword ptr [rbx + 8]
a_18d0b0:
    mov rsi, rbp
a_18d0b3:
    mov rdx, rax
a_18d0b6:
    mov ecx, 0x20000
a_18d0bb:
    call r12
a_18d0be:
    add rsp, 0x510
a_18d0c5:
    pop rbx
a_18d0c6:
    pop rbp
a_18d0c7:
    pop r12
a_18d0c9:
    ret
    .byte 0x66, 0x90
a_18d0cc:
    mov rcx, qword ptr [rsp + 8]
a_18d0d1:
    lea rbp, [rsp + 0x10]
a_18d0d6:
    lea r8, [rip + 0x6dcf]
a_18d0dd:
    lea rdx, [rip + d_192f6a]
a_18d0e4:
    mov esi, 0x4ff
a_18d0e9:
    mov rdi, rbp
a_18d0ec:
    xor eax, eax
a_18d0ee:
    mov qword ptr [rbx + 0xd40], rcx
a_18d0f5:
    call qword ptr [r8]
a_18d0f8:
    lea rax, [rip + 0x6e3d]
a_18d0ff:
    mov r12, qword ptr [rax]
a_18d102:
    .byte 0xeb
    .byte (a_18d0a1 - . - 1) & 0xff
