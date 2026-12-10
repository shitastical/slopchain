/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_117aa0, "ax"
    .globl f_sub_117aa0
f_sub_117aa0:
    .globl a_117aa0
a_117aa0:
    push r13
a_117aa2:
    push r12
a_117aa4:
    mov r13, rsi
a_117aa7:
    push rbp
a_117aa8:
    xor r12d, r12d
a_117aab:
    push rbx
a_117aac:
    mov rbp, rdi
a_117aaf:
    push rcx
a_117ab0:
    cmp dword ptr [rbp + 0x10], r12d
a_117ab4:
    .byte 0x7e
    .byte (a_117ade - . - 1) & 0xff
a_117ab6:
    mov rax, qword ptr [rbp + 8]
a_117aba:
    mov rbx, r12
a_117abd:
    shl rbx, 4
a_117ac1:
    mov rsi, r13
a_117ac4:
    inc r12
a_117ac7:
    mov rdi, qword ptr [rax + rbx]
a_117acb:
    call qword ptr [rip + d_18a638]
a_117ad1:
    test eax, eax
a_117ad3:
    .byte 0x75
    .byte (a_117ab0 - . - 1) & 0xff
a_117ad5:
    mov rax, qword ptr [rbp + 8]
a_117ad9:
    add rax, rbx
a_117adc:
    .byte 0xeb
    .byte (a_117ae0 - . - 1) & 0xff
a_117ade:
    xor eax, eax
a_117ae0:
    pop rdx
a_117ae1:
    pop rbx
a_117ae2:
    pop rbp
a_117ae3:
    pop r12
a_117ae5:
    pop r13
a_117ae7:
    ret
