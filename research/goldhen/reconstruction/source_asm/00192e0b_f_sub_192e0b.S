/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_192e0b, "ax"
    .globl f_sub_192e0b
f_sub_192e0b:
    .globl a_192e0b
a_192e0b:
    xor rax, rax
    .globl a_192e0e
a_192e0e:
    mov r10, rcx
a_192e11:
    syscall
a_192e13:
    .byte 0x72
    .byte (a_192e16 - . - 1) & 0xff
a_192e15:
    ret
a_192e16:
    cmp qword ptr [rip + 0x114e], 0
a_192e1e:
    .byte 0x74
    .byte (a_192e38 - . - 1) & 0xff
a_192e20:
    push rax
a_192e21:
    call qword ptr [rip + 0x1145]
a_192e27:
    pop rcx
a_192e28:
    mov dword ptr [rax], ecx
a_192e2a:
    mov rax, 0xffffffffffffffff
a_192e31:
    mov rdx, 0xffffffffffffffff
a_192e38:
    ret
