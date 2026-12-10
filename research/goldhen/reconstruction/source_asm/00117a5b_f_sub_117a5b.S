/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_117a5b, "ax"
    .globl f_sub_117a5b
f_sub_117a5b:
    .globl a_117a5b
a_117a5b:
    push r13
a_117a5d:
    push r12
a_117a5f:
    mov r13, rsi
a_117a62:
    push rbp
a_117a63:
    xor r12d, r12d
a_117a66:
    push rbx
a_117a67:
    mov rbp, rdi
a_117a6a:
    push rcx
a_117a6b:
    cmp dword ptr [rbp + 8], r12d
a_117a6f:
    .byte 0x7e
    .byte (a_117a96 - . - 1) & 0xff
a_117a71:
    imul rbx, r12, 0x18
a_117a75:
    mov rax, qword ptr [rbp]
a_117a79:
    mov rsi, r13
a_117a7c:
    inc r12
a_117a7f:
    mov rdi, qword ptr [rax + rbx]
a_117a83:
    call qword ptr [rip + d_18a638]
a_117a89:
    test eax, eax
a_117a8b:
    .byte 0x75
    .byte (a_117a6b - . - 1) & 0xff
a_117a8d:
    mov rax, qword ptr [rbp]
a_117a91:
    add rax, rbx
a_117a94:
    .byte 0xeb
    .byte (a_117a98 - . - 1) & 0xff
a_117a96:
    xor eax, eax
a_117a98:
    pop rdx
a_117a99:
    pop rbx
a_117a9a:
    pop rbp
a_117a9b:
    pop r12
a_117a9d:
    pop r13
a_117a9f:
    ret
