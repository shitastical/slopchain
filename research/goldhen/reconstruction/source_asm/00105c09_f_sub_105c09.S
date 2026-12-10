/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_105c09, "ax"
    .globl f_sub_105c09
f_sub_105c09:
    .globl a_105c09
a_105c09:
    endbr64
a_105c0d:
    push rbx
a_105c0e:
    movsxd rdi, edi
a_105c11:
    sub rsp, 0x20
a_105c15:
    movsxd rdx, edx
a_105c18:
    test rcx, rcx
a_105c1b:
    mov qword ptr [rsp + 8], rdi
a_105c20:
    mov qword ptr [rsp + 0x10], rsi
a_105c25:
    mov rbx, rcx
a_105c28:
    mov qword ptr [rsp + 0x18], rdx
a_105c2d:
    .byte 0x75
    .byte (a_105c38 - . - 1) & 0xff
a_105c2f:
    mov rbx, qword ptr gs:[0]
a_105c38:
    mov qword ptr [rbx + 0x398], 0
a_105c43:
    lea rsi, [rsp + 8]
a_105c48:
    mov rdi, rbx
a_105c4b:
    call qword ptr [rip + 0x96a8f]
a_105c51:
    test eax, eax
a_105c53:
    .byte 0x74
    .byte (a_105c5b - . - 1) & 0xff
a_105c55:
    neg eax
a_105c57:
    cdqe
a_105c59:
    .byte 0xeb
    .byte (a_105c62 - . - 1) & 0xff
a_105c5b:
    mov rax, qword ptr [rbx + 0x398]
a_105c62:
    add rsp, 0x20
a_105c66:
    pop rbx
a_105c67:
    ret
