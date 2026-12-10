/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_127c32, "ax"
    .globl f_mount_sub_127c32
f_mount_sub_127c32:
    .globl a_127c32
a_127c32:
    endbr64
a_127c36:
    push r13
a_127c38:
    push r12
a_127c3a:
    push rbp
a_127c3b:
    push rbx
a_127c3c:
    sub rsp, 0x58
a_127c40:
    test dl, dl
a_127c42:
    mov rbp, rdi
a_127c45:
    mov r12, rsi
a_127c48:
    mov ebx, edx
a_127c4a:
    .byte 0x74
    .byte (a_127c5b - . - 1) & 0xff
a_127c4c:
    lea rsi, [rsp + 8]
a_127c51:
    mov edi, 3
a_127c56:
    call a_11b1fb
a_127c5b:
    xor esi, esi
a_127c5d:
    mov rdi, rbp
a_127c60:
    mov edx, 0x1ff
a_127c65:
    call qword ptr [rip + d_18a8b8]
a_127c6b:
    test eax, eax
a_127c6d:
    mov ebp, eax
a_127c6f:
    .byte 0x79
    .byte (a_127c8c - . - 1) & 0xff
a_127c71:
    test bl, bl
a_127c73:
    .byte 0x74
    .byte (a_127c84 - . - 1) & 0xff
a_127c75:
    lea rsi, [rsp + 8]
a_127c7a:
    mov edi, 8
a_127c7f:
    call a_11b1fb
a_127c84:
    xor r12d, r12d
a_127c87:
    .byte 0xe9
    .long a_127d1c - . - 4
a_127c8c:
    mov edx, 0x1ff
a_127c91:
    mov esi, 0x202
a_127c96:
    mov rdi, r12
a_127c99:
    call qword ptr [rip + d_18a8b8]
a_127c9f:
    test eax, eax
a_127ca1:
    mov r13d, eax
a_127ca4:
    .byte 0x79
    .byte (a_127cb0 - . - 1) & 0xff
a_127ca6:
    mov edi, ebp
a_127ca8:
    call qword ptr [rip + d_18a8a0]
a_127cae:
    .byte 0xeb
    .byte (a_127c71 - . - 1) & 0xff
a_127cb0:
    mov edi, 0xffff
a_127cb5:
    call qword ptr [rip + d_18a698]
a_127cbb:
    mov r12, rax
a_127cbe:
    mov edx, 0xffff
a_127cc3:
    mov rsi, r12
a_127cc6:
    mov edi, ebp
a_127cc8:
    call qword ptr [rip + d_18a8b0]
a_127cce:
    movsxd rdx, eax
a_127cd1:
    test rdx, rdx
a_127cd4:
    .byte 0x74
    .byte (a_127ce4 - . - 1) & 0xff
a_127cd6:
    mov rsi, r12
a_127cd9:
    mov edi, r13d
a_127cdc:
    call qword ptr [rip + d_18a8a8]
a_127ce2:
    .byte 0xeb
    .byte (a_127cbe - . - 1) & 0xff
a_127ce4:
    test r12, r12
a_127ce7:
    .byte 0x74
    .byte (a_127cf2 - . - 1) & 0xff
a_127ce9:
    mov rdi, r12
a_127cec:
    call qword ptr [rip + d_18a690]
a_127cf2:
    mov edi, ebp
a_127cf4:
    mov r12d, 1
a_127cfa:
    call qword ptr [rip + d_18a8a0]
a_127d00:
    mov edi, r13d
a_127d03:
    call qword ptr [rip + d_18a8a0]
a_127d09:
    test bl, bl
a_127d0b:
    .byte 0x74
    .byte (a_127d1c - . - 1) & 0xff
a_127d0d:
    lea rsi, [rsp + 8]
a_127d12:
    mov edi, 8
a_127d17:
    call a_11b1fb
a_127d1c:
    add rsp, 0x58
a_127d20:
    mov eax, r12d
a_127d23:
    pop rbx
a_127d24:
    pop rbp
a_127d25:
    pop r12
a_127d27:
    pop r13
a_127d29:
    ret
