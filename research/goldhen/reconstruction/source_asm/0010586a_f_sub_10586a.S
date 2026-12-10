/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_10586a, "ax"
    .globl f_sub_10586a
f_sub_10586a:
    .globl a_10586a
a_10586a:
    endbr64
a_10586e:
    push rbx
a_10586f:
    movsxd rdi, edi
a_105872:
    sub rsp, 0x20
a_105876:
    movsxd rdx, edx
a_105879:
    test rcx, rcx
a_10587c:
    mov qword ptr [rsp + 8], rdi
a_105881:
    mov qword ptr [rsp + 0x10], rsi
a_105886:
    mov rbx, rcx
a_105889:
    mov qword ptr [rsp + 0x18], rdx
a_10588e:
    .byte 0x75
    .byte (a_105899 - . - 1) & 0xff
a_105890:
    mov rbx, qword ptr gs:[0]
a_105899:
    mov qword ptr [rbx + 0x398], 0
a_1058a4:
    lea rsi, [rsp + 8]
a_1058a9:
    mov rdi, rbx
a_1058ac:
    call qword ptr [rip + 0x96e3e]
a_1058b2:
    test eax, eax
a_1058b4:
    .byte 0x74
    .byte (a_1058ba - . - 1) & 0xff
a_1058b6:
    neg eax
a_1058b8:
    .byte 0xeb
    .byte (a_1058c0 - . - 1) & 0xff
a_1058ba:
    mov eax, dword ptr [rbx + 0x398]
a_1058c0:
    add rsp, 0x20
a_1058c4:
    pop rbx
a_1058c5:
    ret
