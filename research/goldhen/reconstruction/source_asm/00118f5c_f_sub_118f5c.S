/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_118f5c, "ax"
    .globl f_sub_118f5c
f_sub_118f5c:
a_118f5c:
    endbr64
a_118f60:
    mov edx, 2
a_118f65:
    xor ecx, ecx
a_118f67:
    push rax
a_118f68:
    mov esi, 2
a_118f6d:
    lea rdi, [rip + d_1854d8]
a_118f74:
    call qword ptr [rip + d_18a778]
a_118f7a:
    mov dword ptr [rip + d_189728], eax
a_118f80:
    pop rdx
a_118f81:
    ret
