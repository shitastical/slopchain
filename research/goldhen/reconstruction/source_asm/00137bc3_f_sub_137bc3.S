/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_137bc3, "ax"
    .globl f_sub_137bc3
f_sub_137bc3:
    .globl a_137bc3
a_137bc3:
    endbr64
a_137bc7:
    push r15
a_137bc9:
    push r14
a_137bcb:
    push r13
a_137bcd:
    push r12
a_137bcf:
    push rbp
a_137bd0:
    push rbx
a_137bd1:
    sub rsp, 0xf8
a_137bd8:
    test rdi, rdi
a_137bdb:
    mov qword ptr [rsp + 8], r8
a_137be0:
    .byte 0x0f, 0x84
    .long a_137c9f - . - 4
a_137be6:
    test rsi, rsi
a_137be9:
    mov r13, rsi
a_137bec:
    .byte 0x0f, 0x84
    .long a_137c9f - . - 4
a_137bf2:
    mov r12, rdi
a_137bf5:
    lea rbp, [rsp + 0x80]
a_137bfd:
    xor esi, esi
a_137bff:
    mov r15, rcx
a_137c02:
    mov ebx, r9d
a_137c05:
    mov rdi, rbp
a_137c08:
    mov r14, rdx
a_137c0b:
    mov edx, 0x70
a_137c10:
    call qword ptr [rip + d_18a650]
a_137c16:
    xor edx, edx
a_137c18:
    mov rsi, r12
a_137c1b:
    mov rdi, rbp
a_137c1e:
    or r12d, 0xffffffff
a_137c22:
    call a_130c52
a_137c27:
    test eax, eax
a_137c29:
    .byte 0x74
    .byte (a_137ca5 - . - 1) & 0xff
a_137c2b:
    xor eax, eax
a_137c2d:
    lea rdi, [rsp + 0x18]
a_137c32:
    lea rsi, [rip + d_1899c8]
a_137c39:
    mov ecx, 0xc
a_137c3e:
    .byte 0xf3, 0xa5
a_137c40:
    lea rdi, [rsp + 0x50]
a_137c45:
    mov ecx, 0xc
a_137c4a:
    .byte 0xf3, 0xab
a_137c4c:
    mov r8, qword ptr [rsp + 8]
a_137c51:
    lea rax, [rsp + 0x18]
a_137c56:
    mov rcx, r15
a_137c59:
    mov rdx, r14
a_137c5c:
    mov rsi, r13
a_137c5f:
    mov rdi, rbp
a_137c62:
    mov qword ptr [rsp + 0x48], rax
a_137c67:
    mov qword ptr [rsp + 0x68], r8
a_137c6c:
    lea r8, [rsp + 0x48]
a_137c71:
    mov dword ptr [rsp + 0x50], 6
a_137c79:
    mov byte ptr [rsp + 0x60], 1
a_137c7e:
    mov dword ptr [rsp + 0x70], ebx
a_137c82:
    call a_136100
a_137c87:
    mov rdi, rbp
a_137c8a:
    mov r12d, eax
a_137c8d:
    call a_1309f9
a_137c92:
    test eax, eax
a_137c94:
    mov eax, 0xffffffe7
a_137c99:
    cmove r12d, eax
a_137c9d:
    .byte 0xeb
    .byte (a_137ca5 - . - 1) & 0xff
a_137c9f:
    mov r12d, 0xffffffea
a_137ca5:
    add rsp, 0xf8
a_137cac:
    mov eax, r12d
a_137caf:
    pop rbx
a_137cb0:
    pop rbp
a_137cb1:
    pop r12
a_137cb3:
    pop r13
a_137cb5:
    pop r14
a_137cb7:
    pop r15
a_137cb9:
    ret
