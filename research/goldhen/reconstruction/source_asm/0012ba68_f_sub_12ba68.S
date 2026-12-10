/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_12ba68, "ax"
    .globl f_sub_12ba68
f_sub_12ba68:
a_12ba68:
    endbr64
a_12ba6c:
    push r13
a_12ba6e:
    push r12
a_12ba70:
    push rbp
a_12ba71:
    push rbx
a_12ba72:
    push r9
a_12ba74:
    mov rax, qword ptr [rdi + 0x68]
a_12ba78:
    mov rbp, rdi
a_12ba7b:
    mov rbx, rsi
a_12ba7e:
    mov r12, rdx
a_12ba81:
    mov r13, rcx
a_12ba84:
    mov rdi, qword ptr [rax + 0x70]
a_12ba88:
    call qword ptr [rip + d_18a538]
a_12ba8e:
    mov rdx, qword ptr [rbp + 0x68]
a_12ba92:
    add rbx, qword ptr [rdx + 0x78]
a_12ba96:
    .byte 0x78
    .byte (a_12bad1 - . - 1) & 0xff
a_12ba98:
    cmp rbx, rax
a_12ba9b:
    mov rdi, qword ptr [rdx + 0x70]
a_12ba9f:
    mov rsi, rbx
a_12baa2:
    .byte 0x75
    .byte (a_12bac5 - . - 1) & 0xff
a_12baa4:
    mov rax, qword ptr [rbp + 0x68]
a_12baa8:
    mov rdx, r13
a_12baab:
    mov rdi, r12
a_12baae:
    mov esi, 1
a_12bab3:
    mov rcx, qword ptr [rax + 0x70]
a_12bab7:
    pop r8
a_12bab9:
    pop rbx
a_12baba:
    pop rbp
a_12babb:
    pop r12
a_12babd:
    pop r13
a_12babf:
    jmp qword ptr [rip + d_18a570]
a_12bac5:
    xor edx, edx
a_12bac7:
    call qword ptr [rip + d_18a528]
a_12bacd:
    test eax, eax
a_12bacf:
    .byte 0x74
    .byte (a_12baa4 - . - 1) & 0xff
a_12bad1:
    pop rdx
a_12bad2:
    xor eax, eax
a_12bad4:
    pop rbx
a_12bad5:
    pop rbp
a_12bad6:
    pop r12
a_12bad8:
    pop r13
a_12bada:
    ret
