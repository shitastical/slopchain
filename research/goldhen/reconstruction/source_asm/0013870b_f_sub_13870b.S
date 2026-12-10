/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_13870b, "ax"
    .globl f_sub_13870b
f_sub_13870b:
    .globl a_13870b
a_13870b:
    endbr64
a_13870f:
    test rdi, rdi
a_138712:
    .byte 0x74
    .byte (a_13876c - . - 1) & 0xff
a_138714:
    push r12
a_138716:
    push rbp
a_138717:
    mov r12, rsi
a_13871a:
    push r8
a_13871c:
    mov rsi, rdx
a_13871f:
    mov ebp, ecx
a_138721:
    call qword ptr [rip + d_18a4a0]
a_138727:
    test rax, rax
a_13872a:
    mov rdi, rax
a_13872d:
    .byte 0x74
    .byte (a_138767 - . - 1) & 0xff
a_13872f:
    call qword ptr [rip + d_18a488]
a_138735:
    test rax, rax
a_138738:
    mov rsi, rax
a_13873b:
    .byte 0x74
    .byte (a_138767 - . - 1) & 0xff
a_13873d:
    mov rdi, qword ptr [rip + d_18a9d0]
a_138744:
    call qword ptr [rip + d_18a4c8]
a_13874a:
    test rax, rax
a_13874d:
    .byte 0x74
    .byte (a_138767 - . - 1) & 0xff
a_13874f:
    test r12, r12
a_138752:
    .byte 0x74
    .byte (a_13875f - . - 1) & 0xff
a_138754:
    pop rcx
a_138755:
    mov esi, ebp
a_138757:
    mov rdi, r12
a_13875a:
    pop rbp
a_13875b:
    pop r12
a_13875d:
    jmp rax
a_13875f:
    pop rdx
a_138760:
    mov edi, ebp
a_138762:
    pop rbp
a_138763:
    pop r12
a_138765:
    jmp rax
a_138767:
    pop rax
a_138768:
    pop rbp
a_138769:
    pop r12
a_13876b:
    ret
a_13876c:
    ret
