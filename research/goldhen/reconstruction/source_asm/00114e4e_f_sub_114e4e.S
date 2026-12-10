/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_114e4e, "ax"
    .globl f_sub_114e4e
f_sub_114e4e:
    .globl a_114e4e
a_114e4e:
    endbr64
a_114e52:
    sub rsp, 0x18
a_114e56:
    mov rax, qword ptr [rip + d_189d38]
a_114e5d:
    movzx edi, dil
a_114e61:
    xor r8d, r8d
a_114e64:
    lea rdx, [rsp + 0xf]
a_114e69:
    mov ecx, 1
a_114e6e:
    mov byte ptr [rsp + 0xf], 0
a_114e73:
    lea rsi, [rax + rdi + 1]
a_114e78:
    movsxd rdi, dword ptr [rip + d_189d68]
a_114e7f:
    call a_11b1bb
a_114e84:
    test eax, eax
a_114e86:
    .byte 0x74
    .byte (a_114e8d - . - 1) & 0xff
a_114e88:
    mov byte ptr [rsp + 0xf], 0
a_114e8d:
    xor eax, eax
a_114e8f:
    cmp byte ptr [rsp + 0xf], 0
a_114e94:
    sete al
a_114e97:
    add rsp, 0x18
a_114e9b:
    ret
