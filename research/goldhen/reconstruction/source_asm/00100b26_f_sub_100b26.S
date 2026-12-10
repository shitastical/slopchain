/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_100b26, "ax"
    .globl f_sub_100b26
f_sub_100b26:
    .globl a_100b26
a_100b26:
    push r12
a_100b28:
    xor r12d, r12d
a_100b2b:
    sub rsp, 0x10
a_100b2f:
    test rdi, rdi
a_100b32:
    .byte 0x74
    .byte (a_100b59 - . - 1) & 0xff
a_100b34:
    cmp dword ptr [rdi], 2
a_100b37:
    .byte 0x75
    .byte (a_100b59 - . - 1) & 0xff
a_100b39:
    lea rsi, [rsp + 8]
a_100b3e:
    call qword ptr [rip + 0x9bcdc]
a_100b44:
    test eax, eax
a_100b46:
    .byte 0x75
    .byte (a_100b59 - . - 1) & 0xff
a_100b48:
    mov rax, qword ptr [rsp + 8]
a_100b4d:
    xor r12d, r12d
a_100b50:
    cmp qword ptr [rax + 8], 1
a_100b55:
    sete r12b
a_100b59:
    add rsp, 0x10
a_100b5d:
    mov eax, r12d
a_100b60:
    pop r12
a_100b62:
    ret
