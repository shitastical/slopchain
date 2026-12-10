/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_103965, "ax"
    .globl f_shellui_sub_103965
f_shellui_sub_103965:
    .globl a_103965
a_103965:
    endbr64
a_103969:
    test rdi, rdi
a_10396c:
    push r14
a_10396e:
    push r13
a_103970:
    push r12
a_103972:
    push rbp
a_103973:
    push rbx
a_103974:
    .byte 0x74
    .byte (a_1039c1 - . - 1) & 0xff
a_103976:
    xor eax, eax
a_103978:
    mov rbx, rdi
a_10397b:
    call a_113620
a_103980:
    movzx edi, ax
a_103983:
    call a_1067b7
a_103988:
    mov rax, qword ptr [rip + 0x98df9]
a_10398f:
    mov ebp, edx
a_103991:
    mov r12, qword ptr [rax]
a_103994:
    mov r13, qword ptr [rip + 0x98fc5]
a_10399b:
    mov rdi, rbx
a_10399e:
    call qword ptr [rip + 0x98fac]
a_1039a4:
    lea r14, [r12 + rbp]
a_1039a8:
    mov rsi, rbx
a_1039ab:
    mov rdx, rax
a_1039ae:
    mov rdi, r14
a_1039b1:
    call r13
a_1039b4:
    test eax, eax
a_1039b6:
    .byte 0x74
    .byte (a_1039c4 - . - 1) & 0xff
a_1039b8:
    mov r12, qword ptr [r12]
a_1039bc:
    test r12, r12
a_1039bf:
    .byte 0x75
    .byte (a_103994 - . - 1) & 0xff
a_1039c1:
    xor r12d, r12d
a_1039c4:
    pop rbx
a_1039c5:
    mov rax, r12
a_1039c8:
    pop rbp
a_1039c9:
    pop r12
a_1039cb:
    pop r13
a_1039cd:
    pop r14
a_1039cf:
    ret
