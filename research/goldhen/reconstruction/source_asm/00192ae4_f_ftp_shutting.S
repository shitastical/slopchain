/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_192ae4, "ax"
    .globl f_ftp_shutting
f_ftp_shutting:
a_192ae4:
    endbr64
a_192ae8:
    lea rax, [rip + 0x138d]
a_192aef:
    mov edx, dword ptr [rax]
a_192af1:
    test edx, edx
a_192af3:
    .byte 0x75
    .byte (a_192afc - . - 1) & 0xff
a_192af5:
    xor eax, eax
a_192af7:
    ret
    .byte 0x0f, 0x1f, 0x40, 0x00
a_192afc:
    sub rsp, 8
a_192b00:
    test edi, edi
a_192b02:
    mov dword ptr [rax], 0
a_192b08:
    mfence
a_192b0b:
    .byte 0x74
    .byte (a_192b1c - . - 1) & 0xff
a_192b0d:
    xor eax, eax
a_192b0f:
    call a_191ec4
a_192b14:
    xor eax, eax
a_192b16:
    add rsp, 8
a_192b1a:
    ret
    .byte 0x90
a_192b1c:
    lea rdi, [rip + d_193ca3]
a_192b23:
    xor eax, eax
a_192b25:
    call a_1920e4
a_192b2a:
    xor eax, eax
a_192b2c:
    call a_191ec4
a_192b31:
    xor eax, eax
a_192b33:
    add rsp, 8
a_192b37:
    ret
