/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_125668, "ax"
    .globl f_sub_125668
f_sub_125668:
    .globl a_125668
a_125668:
    endbr64
a_12566c:
    push r12
a_12566e:
    push rbp
a_12566f:
    push rbx
a_125670:
    mov r12, rdx
a_125673:
    sub rsp, 0x10
a_125677:
    mov rbp, rcx
a_12567a:
    mov dword ptr [rsp + 8], 0
a_125682:
    mov rbx, r8
a_125685:
    mov dword ptr [rsp + 0xc], 0
a_12568d:
    lea rcx, [rsp + 0xc]
a_125692:
    lea rdx, [rsp + 8]
a_125697:
    movsxd rsi, esi
a_12569a:
    call qword ptr [rip + d_18a810]
a_1256a0:
    inc eax
a_1256a2:
    .byte 0x74
    .byte (a_1256cc - . - 1) & 0xff
a_1256a4:
    test r12, r12
a_1256a7:
    .byte 0x74
    .byte (a_1256b5 - . - 1) & 0xff
a_1256a9:
    mov eax, dword ptr [rsp + 8]
a_1256ad:
    sub eax, dword ptr [rsp + 0xc]
a_1256b1:
    mov dword ptr [r12], eax
a_1256b5:
    test rbp, rbp
a_1256b8:
    .byte 0x74
    .byte (a_1256c1 - . - 1) & 0xff
a_1256ba:
    mov eax, dword ptr [rsp + 0xc]
a_1256be:
    mov dword ptr [rbp], eax
a_1256c1:
    test rbx, rbx
a_1256c4:
    .byte 0x74
    .byte (a_1256cc - . - 1) & 0xff
a_1256c6:
    mov eax, dword ptr [rsp + 8]
a_1256ca:
    mov dword ptr [rbx], eax
a_1256cc:
    add rsp, 0x10
a_1256d0:
    pop rbx
a_1256d1:
    pop rbp
a_1256d2:
    pop r12
a_1256d4:
    ret
