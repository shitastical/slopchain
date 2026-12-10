/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_114d8a, "ax"
    .globl f_sub_114d8a
f_sub_114d8a:
    .globl a_114d8a
a_114d8a:
    endbr64
a_114d8e:
    sub rsp, 0x18
a_114d92:
    mov al, byte ptr [rip + d_18a2a0]
a_114d98:
    movsxd rdi, dword ptr [rip + d_189d68]
a_114d9f:
    lea rdx, [rsp + 0xf]
a_114da4:
    mov rsi, qword ptr [rip + d_189d38]
a_114dab:
    mov r8d, 1
a_114db1:
    mov ecx, 1
a_114db6:
    mov byte ptr [rsp + 0xf], al
a_114dba:
    call a_11b1bb
a_114dbf:
    mov eax, 1
a_114dc4:
    add rsp, 0x18
a_114dc8:
    ret
