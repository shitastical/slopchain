/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_18c6b4, "ax"
    .globl f_sub_18c6b4
f_sub_18c6b4:
    .globl a_18c6b4
a_18c6b4:
    endbr64
a_18c6b8:
    movzx edx, word ptr [rdx + 0x38]
a_18c6bc:
    lea rax, [rdx*8]
a_18c6c4:
    sub rax, rdx
a_18c6c7:
    test esi, esi
a_18c6c9:
    lea rax, [rax*8 + 0x40]
a_18c6d1:
    .byte 0x7e
    .byte (a_18c70d - . - 1) & 0xff
a_18c6d3:
    lea ecx, [rsi - 1]
a_18c6d6:
    lea rdx, [rdi + 0x3b0]
a_18c6dd:
    lea rcx, [rcx + rcx*4]
a_18c6e1:
    lea rsi, [rdi + rcx*8 + 0x3d8]
a_18c6e9:
    nop dword ptr [rax]
a_18c6ec:
    mov rcx, qword ptr [rdx - 0x3a8]
a_18c6f3:
    prefetcht0 byte ptr [rdx]
a_18c6f6:
    cmp rax, rcx
a_18c6f9:
    cmovb rax, rcx
a_18c6fd:
    add rdx, 0x28
a_18c701:
    add rax, qword ptr [rdx - 0x3c0]
a_18c708:
    cmp rsi, rdx
a_18c70b:
    .byte 0x75
    .byte (a_18c6ec - . - 1) & 0xff
a_18c70d:
    ret
