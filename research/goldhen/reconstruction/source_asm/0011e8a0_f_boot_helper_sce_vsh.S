/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11e8a0, "ax"
    .globl f_boot_helper_sce_vsh
f_boot_helper_sce_vsh:
a_11e8a0:
    endbr64
a_11e8a4:
    push r13
a_11e8a6:
    push r12
a_11e8a8:
    push rbp
a_11e8a9:
    mov rbp, rdi
a_11e8ac:
    mov rdi, qword ptr [rip + d_18a9c0]
a_11e8b3:
    lea rdx, [rip + d_187027]
a_11e8ba:
    mov r12d, esi
a_11e8bd:
    lea rsi, [rip + d_185585]
a_11e8c4:
    call a_11e562
a_11e8c9:
    mov rdi, rbp
a_11e8cc:
    mov r13, rax
a_11e8cf:
    xor eax, eax
a_11e8d1:
    call a_11e5a2
a_11e8d6:
    mov rdi, qword ptr [rip + d_18a9c0]
a_11e8dd:
    mov ecx, 3
a_11e8e2:
    lea rdx, [rip + d_187032]
a_11e8e9:
    mov rsi, r13
a_11e8ec:
    mov rbp, rax
a_11e8ef:
    call a_11e7be
a_11e8f4:
    test rax, rax
a_11e8f7:
    .byte 0x74
    .byte (a_11e908 - . - 1) & 0xff
a_11e8f9:
    mov esi, r12d
a_11e8fc:
    mov rdi, rbp
a_11e8ff:
    pop rbp
a_11e900:
    xor edx, edx
a_11e902:
    pop r12
a_11e904:
    pop r13
a_11e906:
    jmp rax
a_11e908:
    pop rbp
a_11e909:
    pop r12
a_11e90b:
    pop r13
a_11e90d:
    ret
