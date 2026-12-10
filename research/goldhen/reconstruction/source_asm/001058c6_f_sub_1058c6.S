/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1058c6, "ax"
    .globl f_sub_1058c6
f_sub_1058c6:
    .globl a_1058c6
a_1058c6:
    endbr64
a_1058ca:
    push rbx
a_1058cb:
    movsxd rdi, edi
a_1058ce:
    sub rsp, 0x20
a_1058d2:
    movsxd rdx, edx
a_1058d5:
    test rcx, rcx
a_1058d8:
    mov qword ptr [rsp + 8], rdi
a_1058dd:
    mov qword ptr [rsp + 0x10], rsi
a_1058e2:
    mov rbx, rcx
a_1058e5:
    mov qword ptr [rsp + 0x18], rdx
a_1058ea:
    .byte 0x75
    .byte (a_1058f5 - . - 1) & 0xff
a_1058ec:
    mov rbx, qword ptr gs:[0]
a_1058f5:
    mov qword ptr [rbx + 0x398], 0
a_105900:
    lea rsi, [rsp + 8]
a_105905:
    mov rdi, rbx
a_105908:
    call qword ptr [rip + 0x96e0a]
a_10590e:
    test eax, eax
a_105910:
    .byte 0x74
    .byte (a_105916 - . - 1) & 0xff
a_105912:
    neg eax
a_105914:
    .byte 0xeb
    .byte (a_10591c - . - 1) & 0xff
a_105916:
    mov eax, dword ptr [rbx + 0x398]
a_10591c:
    add rsp, 0x20
a_105920:
    pop rbx
a_105921:
    ret
