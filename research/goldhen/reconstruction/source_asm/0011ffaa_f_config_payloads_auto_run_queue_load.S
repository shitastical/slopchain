/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11ffaa, "ax"
    .globl f_config_payloads_auto_run_queue_load
f_config_payloads_auto_run_queue_load:
    .globl a_11ffaa
a_11ffaa:
    endbr64
a_11ffae:
    push rbp
a_11ffaf:
    lea rsi, [rip + d_1876f8]
a_11ffb6:
    mov rbp, rdi
a_11ffb9:
    lea rdi, [rip + d_187715]
a_11ffc0:
    call a_126ffe
a_11ffc5:
    mov rdi, rax
a_11ffc8:
    call a_127450
a_11ffcd:
    mov rdi, rbp
a_11ffd0:
    pop rbp
a_11ffd1:
    xor esi, esi
a_11ffd3:
    jmp a_11fda4
