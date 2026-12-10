/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_130e81, "ax"
    .globl f_sub_130e81
f_sub_130e81:
    .globl a_130e81
a_130e81:
    endbr64
a_130e85:
    xor eax, eax
a_130e87:
    test rdi, rdi
a_130e8a:
    .byte 0x74
    .byte (a_130ebc - . - 1) & 0xff
a_130e8c:
    mov rdx, qword ptr [rdi + 0x68]
a_130e90:
    test rdx, rdx
a_130e93:
    .byte 0x74
    .byte (a_130ea8 - . - 1) & 0xff
a_130e95:
    cmp esi, dword ptr [rdi + 0x10]
a_130e98:
    .byte 0x73
    .byte (a_130ea8 - . - 1) & 0xff
a_130e9a:
    mov rax, qword ptr [rdx + 0x20]
a_130e9e:
    mov esi, esi
a_130ea0:
    mov eax, dword ptr [rax + rsi*4]
a_130ea3:
    add rax, qword ptr [rdx]
a_130ea6:
    .byte 0x75
    .byte (a_130eb2 - . - 1) & 0xff
a_130ea8:
    mov dword ptr [rdi + 0x1c], 0x18
a_130eaf:
    xor eax, eax
a_130eb1:
    ret
a_130eb2:
    test byte ptr [rax + 8], 0x41
a_130eb6:
    setne al
a_130eb9:
    movzx eax, al
a_130ebc:
    ret
