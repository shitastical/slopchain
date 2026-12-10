/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_130f27, "ax"
    .globl f_sub_130f27
f_sub_130f27:
    .globl a_130f27
a_130f27:
    endbr64
a_130f2b:
    xor eax, eax
a_130f2d:
    test rdi, rdi
a_130f30:
    .byte 0x74
    .byte (a_130f77 - . - 1) & 0xff
a_130f32:
    mov rax, qword ptr [rdi + 0x68]
a_130f36:
    test rax, rax
a_130f39:
    .byte 0x74
    .byte (a_130f4e - . - 1) & 0xff
a_130f3b:
    cmp esi, dword ptr [rdi + 0x10]
a_130f3e:
    .byte 0x73
    .byte (a_130f4e - . - 1) & 0xff
a_130f40:
    mov rdx, qword ptr [rax + 0x20]
a_130f44:
    mov esi, esi
a_130f46:
    mov edx, dword ptr [rdx + rsi*4]
a_130f49:
    add rdx, qword ptr [rax]
a_130f4c:
    .byte 0x75
    .byte (a_130f58 - . - 1) & 0xff
a_130f4e:
    mov dword ptr [rdi + 0x1c], 0x18
a_130f55:
    xor eax, eax
a_130f57:
    ret
a_130f58:
    movzx eax, word ptr [rdx + 0x1c]
a_130f5c:
    test eax, eax
a_130f5e:
    .byte 0x74
    .byte (a_130f6e - . - 1) & 0xff
a_130f60:
    lea ecx, [rax + 0x2d]
a_130f63:
    mov eax, 1
a_130f68:
    cmp byte ptr [rdx + rcx], 0x2f
a_130f6c:
    .byte 0x74
    .byte (a_130f77 - . - 1) & 0xff
a_130f6e:
    mov eax, dword ptr [rdx + 0x26]
a_130f71:
    shr eax, 4
a_130f74:
    and eax, 1
a_130f77:
    ret
