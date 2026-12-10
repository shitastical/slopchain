/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11d276, "ax"
    .globl f_sub_11d276
f_sub_11d276:
    .globl a_11d276
a_11d276:
    endbr64
a_11d27a:
    push rbx
a_11d27b:
    mov rbx, rdi
a_11d27e:
    mov edi, esi
a_11d280:
    mov esi, edx
a_11d282:
    mov edx, ecx
a_11d284:
    call a_1263da
a_11d289:
    mov rdi, qword ptr [rbx]
a_11d28c:
    lea rsi, [rip + d_188a1d]
a_11d293:
    pop rbx
a_11d294:
    mov rdx, rax
a_11d297:
    jmp a_138305
