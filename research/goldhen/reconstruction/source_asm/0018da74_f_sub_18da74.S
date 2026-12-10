/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_18da74, "ax"
    .globl f_sub_18da74
f_sub_18da74:
    .globl a_18da74
a_18da74:
    push r13
a_18da76:
    push r12
a_18da78:
    push rbp
a_18da79:
    push rbx
a_18da7a:
    sub rsp, 8
a_18da7e:
    lea r13, [rip + 0x65d7]
a_18da85:
    mov rbp, rsi
a_18da88:
    mov rbx, rdi
a_18da8b:
    call qword ptr [r13]
a_18da8f:
    mov rdi, rbp
a_18da92:
    mov r12, rax
a_18da95:
    call qword ptr [r13]
a_18da99:
    cmp r12, rax
a_18da9c:
    .byte 0x0f, 0x82
    .long a_18db24 - . - 4
a_18daa2:
    movsx r8d, byte ptr [rbp]
a_18daa7:
    sub r12, rax
a_18daaa:
    lea r9, [rbx + r12 + 1]
a_18daaf:
    lea edx, [r8 - 0x41]
a_18dab3:
    lea eax, [r8 + 0x20]
a_18dab7:
    cmp edx, 0x19
a_18daba:
    cmovbe r8d, eax
a_18dabe:
    mov rax, rbx
a_18dac1:
    .byte 0xeb
    .byte (a_18dacc - . - 1) & 0xff
    .byte 0x90
a_18dac4:
    inc rax
a_18dac7:
    cmp rax, r9
a_18daca:
    .byte 0x74
    .byte (a_18db24 - . - 1) & 0xff
a_18dacc:
    movsx edx, byte ptr [rax]
a_18dacf:
    lea ecx, [rdx - 0x41]
a_18dad2:
    cmp ecx, 0x19
a_18dad5:
    .byte 0x77
    .byte (a_18dada - . - 1) & 0xff
a_18dad7:
    add edx, 0x20
a_18dada:
    cmp r8d, edx
a_18dadd:
    .byte 0x75
    .byte (a_18dac4 - . - 1) & 0xff
a_18dadf:
    mov ecx, 1
a_18dae4:
    .byte 0xeb
    .byte (a_18db0d - . - 1) & 0xff
    .byte 0x66, 0x0f, 0x1f, 0x44, 0x00, 0x00
a_18daec:
    movsx esi, byte ptr [rax + rcx]
a_18daf0:
    lea edi, [rsi - 0x41]
a_18daf3:
    cmp edi, 0x19
a_18daf6:
    .byte 0x77
    .byte (a_18dafb - . - 1) & 0xff
a_18daf8:
    add esi, 0x20
a_18dafb:
    lea edi, [rdx - 0x41]
a_18dafe:
    cmp edi, 0x19
a_18db01:
    .byte 0x77
    .byte (a_18db06 - . - 1) & 0xff
a_18db03:
    add edx, 0x20
a_18db06:
    inc rcx
a_18db09:
    cmp edx, esi
a_18db0b:
    .byte 0x75
    .byte (a_18dac4 - . - 1) & 0xff
a_18db0d:
    movsx edx, byte ptr [rbp + rcx]
a_18db12:
    test dl, dl
a_18db14:
    .byte 0x75
    .byte (a_18daec - . - 1) & 0xff
a_18db16:
    add rsp, 8
a_18db1a:
    pop rbx
a_18db1b:
    pop rbp
a_18db1c:
    pop r12
a_18db1e:
    pop r13
a_18db20:
    ret
    .byte 0x0f, 0x1f, 0x00
a_18db24:
    add rsp, 8
a_18db28:
    xor eax, eax
a_18db2a:
    pop rbx
a_18db2b:
    pop rbp
a_18db2c:
    pop r12
a_18db2e:
    pop r13
a_18db30:
    ret
