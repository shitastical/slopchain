/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11e90e, "ax"
    .globl f_overlay_sub_11e90e
f_overlay_sub_11e90e:
    .globl a_11e90e
a_11e90e:
    endbr64
a_11e912:
    push r12
a_11e914:
    lea r12, [rip + d_18703d]
a_11e91b:
    push rbp
a_11e91c:
    mov rbp, rdi
a_11e91f:
    push rbx
a_11e920:
    mov ebx, esi
a_11e922:
    test ebx, ebx
a_11e924:
    .byte 0x7e
    .byte (a_11e945 - . - 1) & 0xff
a_11e926:
    mov rsi, r12
a_11e929:
    mov rdi, rbp
a_11e92c:
    call a_11e84e
a_11e931:
    test rax, rax
a_11e934:
    .byte 0x75
    .byte (a_11e947 - . - 1) & 0xff
a_11e936:
    mov edi, 0x1f4
a_11e93b:
    dec ebx
a_11e93d:
    call qword ptr [rip + d_18a890]
a_11e943:
    .byte 0xeb
    .byte (a_11e922 - . - 1) & 0xff
a_11e945:
    xor eax, eax
a_11e947:
    pop rbx
a_11e948:
    pop rbp
a_11e949:
    pop r12
a_11e94b:
    ret
