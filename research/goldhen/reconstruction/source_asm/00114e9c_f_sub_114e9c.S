/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_114e9c, "ax"
    .globl f_sub_114e9c
f_sub_114e9c:
    .globl a_114e9c
a_114e9c:
    endbr64
a_114ea0:
    cmp qword ptr [rip + d_189d88], 0x400000
a_114eab:
    .byte 0x75
    .byte (a_114f14 - . - 1) & 0xff
a_114ead:
    test rdi, rdi
a_114eb0:
    push r12
a_114eb2:
    mov r12, rdi
a_114eb5:
    push rbp
a_114eb6:
    push rbx
a_114eb7:
    .byte 0x74
    .byte (a_114f0a - . - 1) & 0xff
a_114eb9:
    movzx eax, byte ptr [rip + d_18a2a0]
a_114ec0:
    lea rdx, [rip + d_189d48]
a_114ec7:
    imul rax, rax, 0xa0
a_114ece:
    mov rax, qword ptr [rdx + rax + 0xe0]
a_114ed6:
    test rax, rax
a_114ed9:
    .byte 0x74
    .byte (a_114f0a - . - 1) & 0xff
a_114edb:
    mov rbp, qword ptr [rax]
a_114ede:
    xor ebx, ebx
a_114ee0:
    test rbp, rbp
a_114ee3:
    .byte 0x74
    .byte (a_114ef6 - . - 1) & 0xff
a_114ee5:
    mov rdi, qword ptr [rbp + 0x10]
a_114ee9:
    mov rsi, r12
a_114eec:
    call qword ptr [rip + d_18a638]
a_114ef2:
    test eax, eax
a_114ef4:
    .byte 0x75
    .byte (a_114f02 - . - 1) & 0xff
a_114ef6:
    movzx edi, bl
a_114ef9:
    pop rbx
a_114efa:
    pop rbp
a_114efb:
    pop r12
a_114efd:
    jmp a_114e4e
a_114f02:
    mov rbp, qword ptr [rbp]
a_114f06:
    inc ebx
a_114f08:
    .byte 0xeb
    .byte (a_114ee0 - . - 1) & 0xff
a_114f0a:
    pop rbx
a_114f0b:
    mov eax, 1
a_114f10:
    pop rbp
a_114f11:
    pop r12
a_114f13:
    ret
a_114f14:
    mov eax, 1
a_114f19:
    ret
