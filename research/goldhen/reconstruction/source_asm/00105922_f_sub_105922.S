/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_105922, "ax"
    .globl f_sub_105922
f_sub_105922:
    .globl a_105922
a_105922:
    endbr64
a_105926:
    push rbx
a_105927:
    movsxd rsi, esi
a_10592a:
    sub rsp, 0x20
a_10592e:
    movsxd rdx, edx
a_105931:
    test rcx, rcx
a_105934:
    mov qword ptr [rsp + 8], rdi
a_105939:
    mov qword ptr [rsp + 0x10], rsi
a_10593e:
    mov rbx, rcx
a_105941:
    mov qword ptr [rsp + 0x18], rdx
a_105946:
    .byte 0x75
    .byte (a_105951 - . - 1) & 0xff
a_105948:
    mov rbx, qword ptr gs:[0]
a_105951:
    mov qword ptr [rbx + 0x398], 0
a_10595c:
    lea rsi, [rsp + 8]
a_105961:
    mov rdi, rbx
a_105964:
    call qword ptr [rip + 0x96d9e]
a_10596a:
    test eax, eax
a_10596c:
    .byte 0x74
    .byte (a_105972 - . - 1) & 0xff
a_10596e:
    neg eax
a_105970:
    .byte 0xeb
    .byte (a_105978 - . - 1) & 0xff
a_105972:
    mov eax, dword ptr [rbx + 0x398]
a_105978:
    add rsp, 0x20
a_10597c:
    pop rbx
a_10597d:
    ret
