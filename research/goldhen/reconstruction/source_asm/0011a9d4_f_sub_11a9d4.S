/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11a9d4, "ax"
    .globl f_sub_11a9d4
f_sub_11a9d4:
a_11a9d4:
    endbr64
a_11a9d8:
    push rbp
a_11a9d9:
    push rbx
a_11a9da:
    push rdx
a_11a9db:
    mov rbp, rdi
a_11a9de:
    mov ebx, esi
a_11a9e0:
    call a_11a93a
a_11a9e5:
    test al, al
a_11a9e7:
    .byte 0x74
    .byte (a_11aa3b - . - 1) & 0xff
a_11a9e9:
    cmp dword ptr [rip + d_18a338], 0
a_11a9f0:
    .byte 0x74
    .byte (a_11a9fe - . - 1) & 0xff
a_11a9f2:
    mov rdi, qword ptr [rip + d_18a340]
a_11a9f9:
    call a_11a958
a_11a9fe:
    mov rdi, rbp
a_11aa01:
    call qword ptr [rip + d_18a5e8]
a_11aa07:
    lea rdi, [rip + d_18a328]
a_11aa0e:
    mov qword ptr [rip + d_18a340], rax
a_11aa15:
    call a_11a7dc
a_11aa1a:
    test bl, bl
a_11aa1c:
    .byte 0x75
    .byte (a_11aa24 - . - 1) & 0xff
a_11aa1e:
    inc dword ptr [rip + d_18a32c]
a_11aa24:
    call qword ptr [rip + d_18a7d0]
a_11aa2a:
    mov dword ptr [rip + d_18a338], 1
a_11aa34:
    mov qword ptr [rip + d_18a330], rax
a_11aa3b:
    pop rax
a_11aa3c:
    pop rbx
a_11aa3d:
    pop rbp
a_11aa3e:
    ret
