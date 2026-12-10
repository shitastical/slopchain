/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_12bbc5, "ax"
    .globl f_sub_12bbc5
f_sub_12bbc5:
    .globl a_12bbc5
a_12bbc5:
    test rdi, rdi
a_12bbc8:
    push r12
a_12bbca:
    push rbp
a_12bbcb:
    push rbx
a_12bbcc:
    .byte 0x0f, 0x84
    .long a_12bcf0 - . - 4
a_12bbd2:
    mov rbp, qword ptr [rdi + 0x68]
a_12bbd6:
    mov rbx, rdi
a_12bbd9:
    mov r12d, esi
a_12bbdc:
    test rbp, rbp
a_12bbdf:
    .byte 0x0f, 0x84
    .long a_12bce4 - . - 4
a_12bbe5:
    cmp qword ptr [rdi + 0x28], 0
a_12bbea:
    .byte 0x0f, 0x84
    .long a_12bce4 - . - 4
a_12bbf0:
    mov rdx, qword ptr [rdi + 0x30]
a_12bbf4:
    test rdx, rdx
a_12bbf7:
    .byte 0x0f, 0x84
    .long a_12bce4 - . - 4
a_12bbfd:
    mov eax, dword ptr [rdi + 0x14]
a_12bc00:
    sub eax, 2
a_12bc03:
    cmp eax, 1
a_12bc06:
    .byte 0x0f, 0x87
    .long a_12bce4 - . - 4
a_12bc0c:
    mov qword ptr [rdi + 0x68], 0
a_12bc14:
    mov rsi, qword ptr [rbp]
a_12bc18:
    mov rdi, qword ptr [rdi + 0x40]
a_12bc1c:
    call rdx
a_12bc1e:
    mov edx, 0x20
a_12bc23:
    xor esi, esi
a_12bc25:
    mov rdi, rbp
a_12bc28:
    call qword ptr [rip + d_18a650]
a_12bc2e:
    mov rsi, qword ptr [rbp + 0x20]
a_12bc32:
    mov rdi, qword ptr [rbx + 0x40]
a_12bc36:
    call qword ptr [rbx + 0x30]
a_12bc39:
    mov edx, 0x20
a_12bc3e:
    xor esi, esi
a_12bc40:
    lea rdi, [rbp + 0x20]
a_12bc44:
    call qword ptr [rip + d_18a650]
a_12bc4a:
    mov rsi, qword ptr [rbp + 0x40]
a_12bc4e:
    mov rdi, qword ptr [rbx + 0x40]
a_12bc52:
    call qword ptr [rbx + 0x30]
a_12bc55:
    lea rdi, [rbp + 0x40]
a_12bc59:
    xor esi, esi
a_12bc5b:
    mov edx, 0x20
a_12bc60:
    call qword ptr [rip + d_18a650]
a_12bc66:
    mov rdi, qword ptr [rbp + 0x70]
a_12bc6a:
    test rdi, rdi
a_12bc6d:
    .byte 0x74
    .byte (a_12bca0 - . - 1) & 0xff
a_12bc6f:
    cmp dword ptr [rbx + 0x18], 4
a_12bc73:
    .byte 0x74
    .byte (a_12bc7d - . - 1) & 0xff
a_12bc75:
    mov r12d, 1
a_12bc7b:
    .byte 0xeb
    .byte (a_12bc96 - . - 1) & 0xff
a_12bc7d:
    call qword ptr [rip + d_18a568]
a_12bc83:
    inc eax
a_12bc85:
    .byte 0x75
    .byte (a_12bc75 - . - 1) & 0xff
a_12bc87:
    test r12d, r12d
a_12bc8a:
    .byte 0x74
    .byte (a_12bc96 - . - 1) & 0xff
a_12bc8c:
    mov dword ptr [rbx + 0x1c], 0x15
a_12bc93:
    xor r12d, r12d
a_12bc96:
    mov qword ptr [rbp + 0x70], 0
a_12bc9e:
    .byte 0xeb
    .byte (a_12bca6 - . - 1) & 0xff
a_12bca0:
    mov r12d, 1
a_12bca6:
    lea rax, [rip + d_12baf6]
a_12bcad:
    cmp qword ptr [rbx + 0x50], rax
a_12bcb1:
    .byte 0x75
    .byte (a_12bcd1 - . - 1) & 0xff
a_12bcb3:
    mov rsi, qword ptr [rbp + 0x80]
a_12bcba:
    test rsi, rsi
a_12bcbd:
    .byte 0x74
    .byte (a_12bcd1 - . - 1) & 0xff
a_12bcbf:
    mov rdi, qword ptr [rbx + 0x40]
a_12bcc3:
    call qword ptr [rbx + 0x30]
a_12bcc6:
    mov qword ptr [rbp + 0x80], 0
a_12bcd1:
    mov rdi, qword ptr [rbx + 0x40]
a_12bcd5:
    mov rsi, rbp
a_12bcd8:
    call qword ptr [rbx + 0x30]
a_12bcdb:
    mov dword ptr [rbx + 0x14], 0
a_12bce2:
    .byte 0xeb
    .byte (a_12bcf3 - . - 1) & 0xff
a_12bce4:
    test r12d, r12d
a_12bce7:
    .byte 0x74
    .byte (a_12bcf3 - . - 1) & 0xff
a_12bce9:
    mov dword ptr [rbx + 0x1c], 0x18
a_12bcf0:
    xor r12d, r12d
a_12bcf3:
    pop rbx
a_12bcf4:
    mov eax, r12d
a_12bcf7:
    pop rbp
a_12bcf8:
    pop r12
a_12bcfa:
    ret
