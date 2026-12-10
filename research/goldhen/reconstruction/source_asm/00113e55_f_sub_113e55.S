/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_113ddf, "ax"
    .globl f_sub_113e55
f_sub_113e55:
a_113ddf:
    endbr64
a_113de3:
    test rdi, rdi
a_113de6:
    .byte 0x74
    .byte (a_113e54 - . - 1) & 0xff
a_113de8:
    test rsi, rsi
a_113deb:
    .byte 0x74
    .byte (a_113e54 - . - 1) & 0xff
a_113ded:
    mov rax, qword ptr [rdi + 0x40]
a_113df1:
    mov rdx, qword ptr [rdi + 0x48]
a_113df5:
    test rax, rax
a_113df8:
    .byte 0x74
    .byte (a_113e54 - . - 1) & 0xff
a_113dfa:
    test rdx, rdx
a_113dfd:
    .byte 0x74
    .byte (a_113e54 - . - 1) & 0xff
a_113dff:
    mov ecx, dword ptr [rsi]
a_113e01:
    mov edi, dword ptr [rsi + 0xc]
a_113e04:
    mov dword ptr [rax + 4], ecx
a_113e07:
    mov ecx, dword ptr [rsi + 4]
a_113e0a:
    mov dword ptr [rax + 8], ecx
a_113e0d:
    mov ecx, dword ptr [rsi + 8]
a_113e10:
    mov dword ptr [rax + 0x14], ecx
a_113e13:
    mov rcx, qword ptr [rax + 0x118]
a_113e1a:
    mov dword ptr [rcx], edi
a_113e1c:
    mov rcx, qword ptr [rsi + 0x10]
a_113e20:
    mov qword ptr [rax + 0x58], rcx
a_113e24:
    mov rcx, qword ptr [rsi + 0x18]
a_113e28:
    mov qword ptr [rax + 0x60], rcx
a_113e2c:
    mov rcx, qword ptr [rsi + 0x20]
a_113e30:
    mov qword ptr [rax + 0x68], rcx
a_113e34:
    mov rcx, qword ptr [rsi + 0x28]
a_113e38:
    mov qword ptr [rax + 0x30], rcx
a_113e3c:
    mov rax, qword ptr [rsi + 0x30]
a_113e40:
    mov qword ptr [rdx + 0x10], rax
a_113e44:
    mov rax, qword ptr [rsi + 0x38]
a_113e48:
    mov qword ptr [rdx + 0x20], rax
a_113e4c:
    mov rax, qword ptr [rsi + 0x40]
a_113e50:
    mov qword ptr [rdx + 0x18], rax
a_113e54:
    ret
a_113e55:
    endbr64
a_113e59:
    mov rdi, qword ptr [rdi + 8]
a_113e5d:
    .byte 0xe9
    .long a_113ddf - . - 4
