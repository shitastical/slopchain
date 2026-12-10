/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_19513c, "ax"
    .globl f_sub_19513c
f_sub_19513c:
    .globl a_19513c
a_19513c:
    push r12
a_19513e:
    push rbp
a_19513f:
    mov rbp, rsi
a_195142:
    push rbx
a_195143:
    mov esi, dword ptr [rdi + 8]
a_195146:
    mov ecx, 0xa
a_19514b:
    mov rbx, rdi
a_19514e:
    mov eax, esi
a_195150:
    cdq
a_195151:
    idiv ecx
a_195153:
    test edx, edx
a_195155:
    .byte 0x75
    .byte (a_19516d - . - 1) & 0xff
a_195157:
    add esi, 0xa
a_19515a:
    mov rdi, qword ptr [rdi]
a_19515d:
    movsxd rsi, esi
a_195160:
    imul rsi, rsi, 0x18
a_195164:
    call qword ptr [rip + 0x198a]
a_19516a:
    mov qword ptr [rbx], rax
a_19516d:
    movsxd r12, dword ptr [rbx + 8]
a_195171:
    mov rdi, rbp
a_195174:
    lea eax, [r12 + 1]
a_195179:
    imul r12, r12, 0x18
a_19517d:
    mov dword ptr [rbx + 8], eax
a_195180:
    add r12, qword ptr [rbx]
a_195183:
    mov rbx, qword ptr [rip + d_196ab4]
a_19518a:
    mov dword ptr [r12 + 0x10], 0
a_195193:
    call qword ptr [rip + 0x19ab]
a_195199:
    lea rdi, [rax + 1]
a_19519d:
    call rbx
a_19519f:
    mov rsi, rbp
a_1951a2:
    mov qword ptr [r12], rax
a_1951a6:
    mov rdi, rax
a_1951a9:
    call qword ptr [rip + d_196a94]
a_1951af:
    mov edi, 0xa0
a_1951b4:
    call qword ptr [rip + d_196ab4]
a_1951ba:
    mov qword ptr [r12 + 8], rax
a_1951bf:
    mov rax, r12
a_1951c2:
    pop rbx
a_1951c3:
    pop rbp
a_1951c4:
    pop r12
a_1951c6:
    ret
