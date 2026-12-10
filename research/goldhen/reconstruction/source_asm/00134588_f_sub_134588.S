/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_134588, "ax"
    .globl f_sub_134588
f_sub_134588:
    .globl a_134588
a_134588:
    endbr64
a_13458c:
    mov rcx, rdx
a_13458f:
    xor edx, edx
a_134591:
    test rdi, rdi
a_134594:
    .byte 0x74
    .byte (a_1345b8 - . - 1) & 0xff
a_134596:
    mov rdx, qword ptr [rdi + 0x68]
a_13459a:
    test rdx, rdx
a_13459d:
    .byte 0x74
    .byte (a_1345b8 - . - 1) & 0xff
a_13459f:
    cmp esi, dword ptr [rdi + 0x10]
a_1345a2:
    .byte 0x73
    .byte (a_1345b6 - . - 1) & 0xff
a_1345a4:
    mov r8, qword ptr [rdx + 0x20]
a_1345a8:
    mov eax, esi
a_1345aa:
    mov eax, dword ptr [r8 + rax*4]
a_1345ae:
    add rax, qword ptr [rdx]
a_1345b1:
    mov rdx, rax
a_1345b4:
    .byte 0xeb
    .byte (a_1345b8 - . - 1) & 0xff
a_1345b6:
    xor edx, edx
a_1345b8:
    xor r8d, r8d
a_1345bb:
    jmp a_130f78
