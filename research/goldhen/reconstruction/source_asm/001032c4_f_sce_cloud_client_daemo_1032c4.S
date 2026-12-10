/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1032c4, "ax"
    .globl f_sce_cloud_client_daemo_1032c4
f_sce_cloud_client_daemo_1032c4:
    .globl a_1032c4
a_1032c4:
    endbr64
a_1032c8:
    lea rdi, [rip + d_19ae4a]
a_1032cf:
    push rax
a_1032d0:
    call a_103965
a_1032d5:
    movsxd rdx, dword ptr [rip + d_19a4fc]
a_1032dc:
    xor r8d, r8d
a_1032df:
    pop r9
a_1032e1:
    mov rdi, rax
a_1032e4:
    xor ecx, ecx
a_1032e6:
    lea rsi, [rip + d_1992ec]
a_1032ed:
    jmp a_104a69
