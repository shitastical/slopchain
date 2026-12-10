/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11bca6, "ax"
    .globl f_sub_11bca6
f_sub_11bca6:
    .globl a_11bca6
a_11bca6:
    endbr64
a_11bcaa:
    push r13
a_11bcac:
    push r12
a_11bcae:
    push rbp
a_11bcaf:
    push rbx
a_11bcb0:
    push rcx
a_11bcb1:
    mov eax, dword ptr [rdi]
a_11bcb3:
    mov ecx, 2
a_11bcb8:
    cdq
a_11bcb9:
    idiv ecx
a_11bcbb:
    cmp dword ptr [rdi + 4], eax
a_11bcbe:
    .byte 0x7d
    .byte (a_11bd0e - . - 1) & 0xff
a_11bcc0:
    mov rbx, rdi
a_11bcc3:
    mov rbp, rsi
a_11bcc6:
    call a_11bc2a
a_11bccb:
    mov r13d, 8
a_11bcd1:
    mov r12d, eax
a_11bcd4:
    movsxd rax, r12d
a_11bcd7:
    imul rax, rax, 0x18
a_11bcdb:
    add rax, qword ptr [rbx + 8]
a_11bcdf:
    mov edx, dword ptr [rax + 8]
a_11bce2:
    test edx, edx
a_11bce4:
    .byte 0x74
    .byte (a_11bd14 - . - 1) & 0xff
a_11bce6:
    dec edx
a_11bce8:
    .byte 0x74
    .byte (a_11bcfc - . - 1) & 0xff
a_11bcea:
    lea eax, [r12 + 1]
a_11bcef:
    cdq
a_11bcf0:
    idiv dword ptr [rbx]
a_11bcf2:
    dec r13d
a_11bcf5:
    mov r12d, edx
a_11bcf8:
    .byte 0x75
    .byte (a_11bcd4 - . - 1) & 0xff
a_11bcfa:
    .byte 0xeb
    .byte (a_11bd0e - . - 1) & 0xff
a_11bcfc:
    mov rdi, qword ptr [rax]
a_11bcff:
    mov rsi, rbp
a_11bd02:
    call qword ptr [rip + d_18a638]
a_11bd08:
    test eax, eax
a_11bd0a:
    .byte 0x75
    .byte (a_11bcea - . - 1) & 0xff
a_11bd0c:
    .byte 0xeb
    .byte (a_11bd14 - . - 1) & 0xff
a_11bd0e:
    mov r12d, 0xfffffffe
a_11bd14:
    pop rdx
a_11bd15:
    mov eax, r12d
a_11bd18:
    pop rbx
a_11bd19:
    pop rbp
a_11bd1a:
    pop r12
a_11bd1c:
    pop r13
a_11bd1e:
    ret
