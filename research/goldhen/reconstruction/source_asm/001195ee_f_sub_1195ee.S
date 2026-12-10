/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1195ee, "ax"
    .globl f_sub_1195ee
f_sub_1195ee:
a_1195ee:
    endbr64
a_1195f2:
    cmp byte ptr [rip + d_18a2c1], 0
a_1195f9:
    .byte 0x74
    .byte (a_11963b - . - 1) & 0xff
a_1195fb:
    mov rax, qword ptr [rip + d_18a2d8]
a_119602:
    test rax, rax
a_119605:
    .byte 0x74
    .byte (a_11963b - . - 1) & 0xff
a_119607:
    cmp qword ptr [rax], 0
a_11960b:
    .byte 0x74
    .byte (a_11963b - . - 1) & 0xff
a_11960d:
    cmp byte ptr [rip + d_18a2c0], 0
a_119614:
    .byte 0x75
    .byte (a_11963b - . - 1) & 0xff
a_119616:
    mov eax, dword ptr [rip + d_18a2f0]
a_11961c:
    test eax, eax
a_11961e:
    .byte 0x7f
    .byte (a_119632 - . - 1) & 0xff
a_119620:
    push rax
a_119621:
    call a_11958c
a_119626:
    mov dword ptr [rip + d_18a2f0], 0xa
a_119630:
    pop rdx
a_119631:
    ret
a_119632:
    dec eax
a_119634:
    mov dword ptr [rip + d_18a2f0], eax
a_11963a:
    ret
a_11963b:
    ret
