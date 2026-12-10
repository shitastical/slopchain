/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_126bd0, "ax"
    .globl f_hen_spoof
f_hen_spoof:
a_126bd0:
    endbr64
a_126bd4:
    push rbp
a_126bd5:
    push rbx
a_126bd6:
    sub rsp, 0x58
a_126bda:
    call a_1277d3
a_126bdf:
    mov rbp, rsp
a_126be2:
    mov ebx, eax
a_126be4:
    call a_12779d
a_126be9:
    mov r8d, ebx
a_126bec:
    mov r10, qword ptr [rip + d_18a670]
a_126bf3:
    mov r11d, eax
a_126bf6:
    shr r8d, 0x18
a_126bfa:
    shr r11d, 0x18
a_126bfe:
    cmp r8d, r11d
a_126c01:
    .byte 0x75
    .byte (a_126c2a - . - 1) & 0xff
a_126c03:
    mov ecx, ebx
a_126c05:
    mov edx, eax
a_126c07:
    shr ecx, 0x10
a_126c0a:
    shr edx, 0x10
a_126c0d:
    xor edx, ecx
a_126c0f:
    test dl, dl
a_126c11:
    .byte 0x75
    .byte (a_126c2a - . - 1) & 0xff
a_126c13:
    movzx ecx, cl
a_126c16:
    mov edx, r8d
a_126c19:
    lea rsi, [rip + d_188b30]
a_126c20:
    mov rdi, rbp
a_126c23:
    xor eax, eax
a_126c25:
    call r10
a_126c28:
    .byte 0xeb
    .byte (a_126c49 - . - 1) & 0xff
a_126c2a:
    shr eax, 0x10
a_126c2d:
    shr ebx, 0x10
a_126c30:
    movzx ecx, al
a_126c33:
    movzx r9d, bl
a_126c37:
    mov edx, r11d
a_126c3a:
    lea rsi, [rip + d_188b3c]
a_126c41:
    mov rdi, rbp
a_126c44:
    xor eax, eax
a_126c46:
    call r10
a_126c49:
    mov rdi, rbp
a_126c4c:
    call a_126b72
a_126c51:
    add rsp, 0x58
a_126c55:
    pop rbx
a_126c56:
    pop rbp
a_126c57:
    ret
