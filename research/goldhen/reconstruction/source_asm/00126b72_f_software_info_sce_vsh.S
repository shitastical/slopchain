/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_126b72, "ax"
    .globl f_software_info_sce_vsh
f_software_info_sce_vsh:
    .globl a_126b72
a_126b72:
    endbr64
a_126b76:
    push r12
a_126b78:
    push rbp
a_126b79:
    mov r12, rdi
a_126b7c:
    push rax
a_126b7d:
    mov rdi, qword ptr [rip + d_18a9c0]
a_126b84:
    lea rdx, [rip + d_188b07]
a_126b8b:
    lea rsi, [rip + d_185585]
a_126b92:
    call a_11e562
a_126b97:
    mov rdi, r12
a_126b9a:
    mov rbp, rax
a_126b9d:
    xor eax, eax
a_126b9f:
    call a_11e5a2
a_126ba4:
    mov rdi, rbp
a_126ba7:
    lea rsi, [rip + d_18703d]
a_126bae:
    mov r12, rax
a_126bb1:
    call a_11e84e
a_126bb6:
    pop r8
a_126bb8:
    mov rcx, r12
a_126bbb:
    mov rdi, rbp
a_126bbe:
    pop rbp
a_126bbf:
    pop r12
a_126bc1:
    mov rsi, rax
a_126bc4:
    lea rdx, [rip + d_188b21]
a_126bcb:
    jmp a_1381ec
