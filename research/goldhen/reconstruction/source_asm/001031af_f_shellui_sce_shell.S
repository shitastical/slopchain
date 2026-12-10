/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1031af, "ax"
    .globl f_shellui_sce_shell
f_shellui_sce_shell:
    .globl a_1031af
a_1031af:
    endbr64
a_1031b3:
    lea rdi, [rip + d_19ad94]
a_1031ba:
    push rax
a_1031bb:
    call a_103965
a_1031c0:
    pop rcx
a_1031c1:
    mov edx, 0x4d
a_1031c6:
    mov rdi, rax
a_1031c9:
    shl rdx, 0x1d
a_1031cd:
    lea rsi, [rip + d_113ee8]
a_1031d4:
    jmp a_1050a9
