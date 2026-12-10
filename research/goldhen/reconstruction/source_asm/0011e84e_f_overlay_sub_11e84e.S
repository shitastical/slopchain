/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11e84e, "ax"
    .globl f_overlay_sub_11e84e
f_overlay_sub_11e84e:
    .globl a_11e84e
a_11e84e:
    endbr64
a_11e852:
    test rdi, rdi
a_11e855:
    .byte 0x74
    .byte (a_11e887 - . - 1) & 0xff
a_11e857:
    push r9
a_11e859:
    call qword ptr [rip + d_18a4a0]
a_11e85f:
    test rax, rax
a_11e862:
    mov rdi, rax
a_11e865:
    .byte 0x74
    .byte (a_11e883 - . - 1) & 0xff
a_11e867:
    call qword ptr [rip + d_18a490]
a_11e86d:
    test rax, rax
a_11e870:
    mov rdi, rax
a_11e873:
    .byte 0x74
    .byte (a_11e883 - . - 1) & 0xff
a_11e875:
    pop r8
a_11e877:
    xor ecx, ecx
a_11e879:
    xor edx, edx
a_11e87b:
    xor esi, esi
a_11e87d:
    jmp qword ptr [rip + d_18a480]
a_11e883:
    xor eax, eax
a_11e885:
    pop rdx
a_11e886:
    ret
a_11e887:
    xor eax, eax
a_11e889:
    ret
