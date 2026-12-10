/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_10325a, "ax"
    .globl f_sce_cloud_client_daemo
f_sce_cloud_client_daemo:
    .globl a_10325a
a_10325a:
    endbr64
a_10325e:
    lea rdi, [rip + d_19ae4a]
a_103265:
    push rax
a_103266:
    call a_103965
a_10326b:
    movsxd rdx, dword ptr [rip + d_193e44]
a_103272:
    mov ecx, 0x4d
a_103277:
    pop r9
a_103279:
    mov rdi, rax
a_10327c:
    xor r8d, r8d
a_10327f:
    shl rcx, 0x1d
a_103283:
    lea rsi, [rip + d_18c184]
a_10328a:
    jmp a_104a69
