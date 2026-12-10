/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_118dec, "ax"
    .globl f_overlay_sub_118dec
f_overlay_sub_118dec:
    .globl a_118dec
a_118dec:
    endbr64
a_118df0:
    push r12
a_118df2:
    push rbp
a_118df3:
    mov rbp, rdi
a_118df6:
    push r10
a_118df8:
    mov rdi, rsi
a_118dfb:
    mov rsi, rdx
a_118dfe:
    mov rdx, rcx
a_118e01:
    mov rcx, r8
a_118e04:
    mov r8d, r9d
a_118e07:
    mov r12, qword ptr [rsp + 0x20]
a_118e0c:
    call a_11e806
a_118e11:
    test rax, rax
a_118e14:
    .byte 0x74
    .byte (a_118e35 - . - 1) & 0xff
a_118e16:
    cmp dword ptr [rbp], 1
a_118e1a:
    mov rsi, rax
a_118e1d:
    mov rdx, r12
a_118e20:
    mov rdi, rbp
a_118e23:
    .byte 0x75
    .byte (a_118e2f - . - 1) & 0xff
a_118e25:
    pop r8
a_118e27:
    pop rbp
a_118e28:
    pop r12
a_118e2a:
    jmp a_118c68
a_118e2f:
    pop rcx
a_118e30:
    pop rbp
a_118e31:
    pop r12
a_118e33:
    .byte 0xeb, 0x9b  # a_118dd0
a_118e35:
    pop rdx
a_118e36:
    xor eax, eax
a_118e38:
    pop rbp
a_118e39:
    pop r12
a_118e3b:
    ret
