/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_10328f, "ax"
    .globl f_sce_cloud_client_daemo_10328f
f_sce_cloud_client_daemo_10328f:
    .globl a_10328f
a_10328f:
    endbr64
a_103293:
    lea rdi, [rip + d_19ae4a]
a_10329a:
    push rax
a_10329b:
    call a_103965
a_1032a0:
    movsxd rdx, dword ptr [rip + d_1992e8]
a_1032a7:
    mov ecx, 0x9b
a_1032ac:
    pop r9
a_1032ae:
    mov rdi, rax
a_1032b1:
    xor r8d, r8d
a_1032b4:
    shl rcx, 0x1c
a_1032b8:
    lea rsi, [rip + d_196a94]
a_1032bf:
    jmp a_104a69
