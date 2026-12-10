/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_114e0a, "ax"
    .globl f_sub_114e0a
f_sub_114e0a:
    .globl a_114e0a
a_114e0a:
    endbr64
a_114e0e:
    sub rsp, 0x18
a_114e12:
    mov rax, qword ptr [rip + d_189d38]
a_114e19:
    movzx edi, dil
a_114e1d:
    mov byte ptr [rsp + 0xf], sil
a_114e22:
    lea rdx, [rsp + 0xf]
a_114e27:
    mov r8d, 1
a_114e2d:
    mov ecx, 1
a_114e32:
    lea rsi, [rax + rdi + 1]
a_114e37:
    movsxd rdi, dword ptr [rip + d_189d68]
a_114e3e:
    call a_11b1bb
a_114e43:
    mov eax, 1
a_114e48:
    add rsp, 0x18
a_114e4c:
    ret
