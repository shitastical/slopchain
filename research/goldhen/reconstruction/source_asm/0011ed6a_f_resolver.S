/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11ed6a, "ax"
    .globl f_resolver
f_resolver:
    .globl a_11ed6a
a_11ed6a:
    endbr64
a_11ed6e:
    push r14
a_11ed70:
    mov rdx, rsi
a_11ed73:
    push r13
a_11ed75:
    mov r14, rsi
a_11ed78:
    push r12
a_11ed7a:
    mov rsi, rdi
a_11ed7d:
    push rbp
a_11ed7e:
    mov r12, rdi
a_11ed81:
    mov edi, 2
a_11ed86:
    push rcx
a_11ed87:
    call qword ptr [rip + d_18a740]
a_11ed8d:
    dec eax
a_11ed8f:
    .byte 0x75
    .byte (a_11ed99 - . - 1) & 0xff
a_11ed91:
    xor r12d, r12d
a_11ed94:
    .byte 0xe9
    .long a_11ee28 - . - 4
a_11ed99:
    lea rbp, [rip + d_1872ee]
a_11eda0:
    xor edx, edx
a_11eda2:
    mov esi, 0x1000
a_11eda7:
    mov rdi, rbp
a_11edaa:
    call qword ptr [rip + d_18a718]
a_11edb0:
    test eax, eax
a_11edb2:
    mov r13d, eax
a_11edb5:
    .byte 0x78
    .byte (a_11ee08 - . - 1) & 0xff
a_11edb7:
    xor edx, edx
a_11edb9:
    mov rdi, rbp
a_11edbc:
    mov esi, eax
a_11edbe:
    call qword ptr [rip + d_18a730]
a_11edc4:
    test eax, eax
a_11edc6:
    mov ebp, eax
a_11edc8:
    .byte 0x78
    .byte (a_11ee11 - . - 1) & 0xff
a_11edca:
    xor r9d, r9d
a_11edcd:
    xor r8d, r8d
a_11edd0:
    xor ecx, ecx
a_11edd2:
    mov rsi, r12
a_11edd5:
    mov rdx, r14
a_11edd8:
    mov edi, eax
a_11edda:
    call qword ptr [rip + d_18a728]
a_11ede0:
    test eax, eax
a_11ede2:
    mov r12d, eax
a_11ede5:
    .byte 0x78
    .byte (a_11ee17 - . - 1) & 0xff
a_11ede7:
    mov edi, ebp
a_11ede9:
    call qword ptr [rip + d_18a720]
a_11edef:
    test eax, eax
a_11edf1:
    mov r12d, eax
a_11edf4:
    .byte 0x78
    .byte (a_11ee17 - . - 1) & 0xff
a_11edf6:
    mov edi, r13d
a_11edf9:
    call qword ptr [rip + d_18a710]
a_11edff:
    test eax, eax
a_11ee01:
    mov r12d, eax
a_11ee04:
    .byte 0x79
    .byte (a_11ed91 - . - 1) & 0xff
a_11ee06:
    .byte 0xeb
    .byte (a_11ee17 - . - 1) & 0xff
a_11ee08:
    mov r12d, eax
a_11ee0b:
    or r13d, 0xffffffff
a_11ee0f:
    .byte 0xeb
    .byte (a_11ee14 - . - 1) & 0xff
a_11ee11:
    mov r12d, eax
a_11ee14:
    or ebp, 0xffffffff
a_11ee17:
    mov edi, ebp
a_11ee19:
    call qword ptr [rip + d_18a720]
a_11ee1f:
    mov edi, r13d
a_11ee22:
    call qword ptr [rip + d_18a710]
a_11ee28:
    pop rdx
a_11ee29:
    mov eax, r12d
a_11ee2c:
    pop rbp
a_11ee2d:
    pop r12
a_11ee2f:
    pop r13
a_11ee31:
    pop r14
a_11ee33:
    ret
