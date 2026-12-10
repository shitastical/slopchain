/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_137e46, "ax"
    .globl f_sub_137e46
f_sub_137e46:
    .globl a_137e46
a_137e46:
    endbr64
a_137e4a:
    push r14
a_137e4c:
    push r13
a_137e4e:
    push r12
a_137e50:
    push rbp
a_137e51:
    sub rsp, 0x98
a_137e58:
    test rdi, rdi
a_137e5b:
    mov qword ptr [rsp + 0x18], rcx
a_137e60:
    mov qword ptr [rsp + 0x10], r8
a_137e65:
    mov dword ptr [rsp + 0xc], r9d
a_137e6a:
    .byte 0x74
    .byte (a_137ec6 - . - 1) & 0xff
a_137e6c:
    test rsi, rsi
a_137e6f:
    mov rbp, rsi
a_137e72:
    .byte 0x74
    .byte (a_137ec6 - . - 1) & 0xff
a_137e74:
    mov r12, rdi
a_137e77:
    lea r13, [rsp + 0x20]
a_137e7c:
    xor esi, esi
a_137e7e:
    mov rdi, r13
a_137e81:
    mov r14, rdx
a_137e84:
    mov edx, 0x70
a_137e89:
    call qword ptr [rip + d_18a650]
a_137e8f:
    xor edx, edx
a_137e91:
    mov rsi, r12
a_137e94:
    mov rdi, r13
a_137e97:
    call a_130c52
a_137e9c:
    mov r10d, eax
a_137e9f:
    or eax, 0xffffffff
a_137ea2:
    test r10d, r10d
a_137ea5:
    .byte 0x74
    .byte (a_137ecb - . - 1) & 0xff
a_137ea7:
    mov r9d, dword ptr [rsp + 0xc]
a_137eac:
    mov rdx, r14
a_137eaf:
    mov r8, qword ptr [rsp + 0x10]
a_137eb4:
    mov rsi, rbp
a_137eb7:
    mov rcx, qword ptr [rsp + 0x18]
a_137ebc:
    mov rdi, r13
a_137ebf:
    call a_137db3
a_137ec4:
    .byte 0xeb
    .byte (a_137ecb - . - 1) & 0xff
a_137ec6:
    mov eax, 0xffffffea
a_137ecb:
    add rsp, 0x98
a_137ed2:
    pop rbp
a_137ed3:
    pop r12
a_137ed5:
    pop r13
a_137ed7:
    pop r14
a_137ed9:
    ret
