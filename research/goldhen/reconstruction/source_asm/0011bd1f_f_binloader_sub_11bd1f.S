/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11bd1f, "ax"
    .globl f_binloader_sub_11bd1f
f_binloader_sub_11bd1f:
    .globl a_11bd1f
a_11bd1f:
    endbr64
a_11bd23:
    push r14
a_11bd25:
    push r13
a_11bd27:
    mov r13, rdi
a_11bd2a:
    push r12
a_11bd2c:
    mov r12, rdx
a_11bd2f:
    push rbp
a_11bd30:
    mov rbp, rsi
a_11bd33:
    push rbx
a_11bd34:
    call a_11bca6
a_11bd39:
    cmp eax, -2
a_11bd3c:
    .byte 0x75
    .byte (a_11bd53 - . - 1) & 0xff
a_11bd3e:
    mov rdi, r13
a_11bd41:
    call a_11bdaf
a_11bd46:
    cmp eax, -1
a_11bd49:
    .byte 0x74
    .byte (a_11bda6 - . - 1) & 0xff
a_11bd4b:
    mov rsi, rbp
a_11bd4e:
    mov rdi, r13
a_11bd51:
    .byte 0xeb
    .byte (a_11bd34 - . - 1) & 0xff
a_11bd53:
    cdqe
a_11bd55:
    mov r14, qword ptr [rip + d_18a698]
a_11bd5c:
    imul rbx, rax, 0x18
a_11bd60:
    mov rax, qword ptr [r13 + 8]
a_11bd64:
    mov rdi, rbp
a_11bd67:
    mov qword ptr [rax + rbx + 0x10], r12
a_11bd6c:
    call qword ptr [rip + d_18a628]
a_11bd72:
    mov r12, qword ptr [r13 + 8]
a_11bd76:
    mov rdi, rax
a_11bd79:
    call r14
a_11bd7c:
    mov rsi, rbp
a_11bd7f:
    add r12, rbx
a_11bd82:
    mov qword ptr [r12], rax
a_11bd86:
    mov rax, qword ptr [r13 + 8]
a_11bd8a:
    mov rdi, qword ptr [rax + rbx]
a_11bd8e:
    call qword ptr [rip + d_18a620]
a_11bd94:
    mov rax, qword ptr [r13 + 8]
a_11bd98:
    mov dword ptr [rax + rbx + 8], 1
a_11bda0:
    inc dword ptr [r13 + 4]
a_11bda4:
    xor eax, eax
a_11bda6:
    pop rbx
a_11bda7:
    pop rbp
a_11bda8:
    pop r12
a_11bdaa:
    pop r13
a_11bdac:
    pop r14
a_11bdae:
    ret
