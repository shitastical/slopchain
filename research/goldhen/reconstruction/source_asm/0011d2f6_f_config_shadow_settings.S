/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11d2f6, "ax"
    .globl f_config_shadow_settings
f_config_shadow_settings:
    .globl a_11d2f6
a_11d2f6:
    endbr64
a_11d2fa:
    push r12
a_11d2fc:
    lea rdx, [rip + d_186685]
a_11d303:
    sub rsp, 0x10
a_11d307:
    mov rsi, qword ptr [rip + d_18a958]
a_11d30e:
    mov rdi, qword ptr [rip + d_18a9b0]
a_11d315:
    vmovss dword ptr [rsp + 0xc], xmm0
a_11d31b:
    vmovss dword ptr [rsp + 8], xmm1
a_11d321:
    vmovss dword ptr [rsp + 4], xmm2
a_11d327:
    call a_11e562
a_11d32c:
    mov rdi, rax
a_11d32f:
    call a_11e56c
a_11d334:
    mov r12, rax
a_11d337:
    mov rdi, rax
a_11d33a:
    call qword ptr [rip + d_18a420]
a_11d340:
    vmovss xmm2, dword ptr [rsp + 4]
a_11d346:
    vmovss xmm1, dword ptr [rsp + 8]
a_11d34c:
    vmovss xmm0, dword ptr [rsp + 0xc]
a_11d352:
    call a_126546
a_11d357:
    mov rdi, r12
a_11d35a:
    lea rsi, [rip + d_188a24]
a_11d361:
    mov rdx, rax
a_11d364:
    call a_138305
a_11d369:
    add rsp, 0x10
a_11d36d:
    mov rax, r12
a_11d370:
    pop r12
a_11d372:
    ret
