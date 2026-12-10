/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_19941c, "ax"
    .globl f_thread_sce_pthread_mutex_init
f_thread_sce_pthread_mutex_init:
a_19941c:
    lea ecx, [rip + d_19a59c]
a_199422:
    add ebx, eax
a_199424:
    lea rdx, [rip + d_19a0c2]
a_19942b:
    mov edi, 0x24f
a_199430:
    xor eax, eax
a_199432:
    call a_19a00e
