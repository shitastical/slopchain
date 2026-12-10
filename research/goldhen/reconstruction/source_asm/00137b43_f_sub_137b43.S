/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_137b43, "ax"
    .globl f_sub_137b43
f_sub_137b43:
a_137b43:
    endbr64
a_137b47:
    push r14
a_137b49:
    push r13
a_137b4b:
    push r12
a_137b4d:
    push rbp
a_137b4e:
    sub rsp, 0x88
a_137b55:
    test rdi, rdi
a_137b58:
    mov qword ptr [rsp + 8], rcx
a_137b5d:
    .byte 0x74
    .byte (a_137baf - . - 1) & 0xff
a_137b5f:
    test rsi, rsi
a_137b62:
    mov rbp, rsi
a_137b65:
    .byte 0x74
    .byte (a_137baf - . - 1) & 0xff
a_137b67:
    mov r12, rdi
a_137b6a:
    lea r13, [rsp + 0x10]
a_137b6f:
    xor esi, esi
a_137b71:
    mov rdi, r13
a_137b74:
    mov r14, rdx
a_137b77:
    mov edx, 0x70
a_137b7c:
    call qword ptr [rip + d_18a650]
a_137b82:
    xor edx, edx
a_137b84:
    mov rsi, r12
a_137b87:
    mov rdi, r13
a_137b8a:
    call a_130c52
a_137b8f:
    mov r8d, eax
a_137b92:
    or eax, 0xffffffff
a_137b95:
    test r8d, r8d
a_137b98:
    .byte 0x74
    .byte (a_137bb4 - . - 1) & 0xff
a_137b9a:
    mov rcx, qword ptr [rsp + 8]
a_137b9f:
    mov rdx, r14
a_137ba2:
    mov rsi, rbp
a_137ba5:
    mov rdi, r13
a_137ba8:
    call a_1366bb
a_137bad:
    .byte 0xeb
    .byte (a_137bb4 - . - 1) & 0xff
a_137baf:
    mov eax, 0xffffffea
a_137bb4:
    add rsp, 0x88
a_137bbb:
    pop rbp
a_137bbc:
    pop r12
a_137bbe:
    pop r13
a_137bc0:
    pop r14
a_137bc2:
    ret
