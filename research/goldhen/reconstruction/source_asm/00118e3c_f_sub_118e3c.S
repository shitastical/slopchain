/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_118e3c, "ax"
    .globl f_sub_118e3c
f_sub_118e3c:
    .globl a_118e3c
a_118e3c:
    endbr64
a_118e40:
    cmp qword ptr [rdi + 8], 0
a_118e45:
    .byte 0x74
    .byte (a_118ea6 - . - 1) & 0xff
a_118e47:
    push rbx
a_118e48:
    mov eax, dword ptr [rdi]
a_118e4a:
    mov rbx, rdi
a_118e4d:
    test eax, eax
a_118e4f:
    .byte 0x74
    .byte (a_118e76 - . - 1) & 0xff
a_118e51:
    dec eax
a_118e53:
    .byte 0x75
    .byte (a_118ea4 - . - 1) & 0xff
a_118e55:
    mov rax, qword ptr [rdi + 0x10]
a_118e59:
    mov edx, 7
a_118e5e:
    mov rdi, qword ptr [rdi + 0x18]
a_118e62:
    lea rsi, [rax - 5]
a_118e66:
    call qword ptr [rip + d_18a900]
a_118e6c:
    mov rax, qword ptr [rbx + 0x10]
a_118e70:
    lea rdx, [rax - 5]
a_118e74:
    .byte 0xeb
    .byte (a_118e95 - . - 1) & 0xff
a_118e76:
    mov rax, qword ptr [rdi + 0x10]
a_118e7a:
    mov edx, 7
a_118e7f:
    mov rdi, qword ptr [rdi + 0x18]
a_118e83:
    lea rsi, [rax - 0xe]
a_118e87:
    call qword ptr [rip + d_18a900]
a_118e8d:
    mov rax, qword ptr [rbx + 0x10]
a_118e91:
    lea rdx, [rax - 0xe]
a_118e95:
    mov rsi, qword ptr [rbx + 8]
a_118e99:
    mov rdi, qword ptr [rbx + 0x18]
a_118e9d:
    pop rbx
a_118e9e:
    jmp qword ptr [rip + d_18a658]
a_118ea4:
    pop rbx
a_118ea5:
    ret
a_118ea6:
    ret
