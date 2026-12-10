/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_12d54a, "ax"
    .globl f_zn4_mono6_invoke_ip10_12d54a
f_zn4_mono6_invoke_ip10_12d54a:
    .globl a_12d54a
a_12d54a:
    lea rdx, [rip + d_12baf6]
a_12d551:
    cmp qword ptr [rdi + 0x50], rdx
a_12d555:
    mov rax, qword ptr [rdi + 0x68]
a_12d559:
    .byte 0x75
    .byte (a_12d565 - . - 1) & 0xff
a_12d55b:
    cmp qword ptr [rax + 0x80], 0
a_12d563:
    .byte 0x75
    .byte (a_12d58d - . - 1) & 0xff
a_12d565:
    cmp dword ptr [rdi + 0x14], 3
a_12d569:
    .byte 0x75
    .byte (a_12d58d - . - 1) & 0xff
a_12d56b:
    mov r8, qword ptr [rax + 0x70]
a_12d56f:
    test r8, r8
a_12d572:
    .byte 0x74
    .byte (a_12d58d - . - 1) & 0xff
a_12d574:
    push rbp
a_12d575:
    mov rbp, qword ptr [rdi]
a_12d578:
    mov rdi, r8
a_12d57b:
    call qword ptr [rip + d_18a540]
a_12d581:
    mov rsi, rbp
a_12d584:
    pop rbp
a_12d585:
    mov edi, eax
a_12d587:
    jmp qword ptr [rip + d_18a878]
a_12d58d:
    ret
