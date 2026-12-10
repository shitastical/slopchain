/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11ab06, "ax"
    .globl f_sub_11ab06
f_sub_11ab06:
    .globl a_11ab06
a_11ab06:
    endbr64
a_11ab0a:
    push r12
a_11ab0c:
    push rbx
a_11ab0d:
    mov ebx, edi
a_11ab0f:
    push rax
a_11ab10:
    mov edi, 9
a_11ab15:
    call qword ptr [rip + d_18a698]
a_11ab1b:
    mov esi, 0x3c
a_11ab20:
    mov ecx, 0xe10
a_11ab25:
    mov r12, rax
a_11ab28:
    mov eax, ebx
a_11ab2a:
    cdq
a_11ab2b:
    mov rdi, r12
a_11ab2e:
    idiv esi
a_11ab30:
    mov eax, ebx
a_11ab32:
    mov r9d, edx
a_11ab35:
    cdq
a_11ab36:
    idiv ecx
a_11ab38:
    mov ecx, eax
a_11ab3a:
    mov eax, edx
a_11ab3c:
    cdq
a_11ab3d:
    idiv esi
a_11ab3f:
    lea rdx, [rip + d_185920]
a_11ab46:
    mov esi, 9
a_11ab4b:
    mov r8d, eax
a_11ab4e:
    xor eax, eax
a_11ab50:
    call qword ptr [rip + d_18a668]
a_11ab56:
    pop rdx
a_11ab57:
    mov rax, r12
a_11ab5a:
    pop rbx
a_11ab5b:
    pop r12
a_11ab5d:
    ret
