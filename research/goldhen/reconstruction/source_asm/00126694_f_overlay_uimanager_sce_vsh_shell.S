/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_126694, "ax"
    .globl f_overlay_uimanager_sce_vsh_shell
f_overlay_uimanager_sce_vsh_shell:
    .globl a_126694
a_126694:
    endbr64
a_126698:
    push r13
a_12669a:
    mov r13, rdi
a_12669d:
    mov rdi, qword ptr [rip + d_18a9c0]
a_1266a4:
    push r12
a_1266a6:
    lea rdx, [rip + d_187768]
a_1266ad:
    push rbp
a_1266ae:
    lea rsi, [rip + d_1876b9]
a_1266b5:
    call a_11e562
a_1266ba:
    lea rsi, [rip + d_18703d]
a_1266c1:
    mov rdi, rax
a_1266c4:
    mov r12, rax
a_1266c7:
    call a_11e84e
a_1266cc:
    test rax, rax
a_1266cf:
    .byte 0x74
    .byte (a_12670e - . - 1) & 0xff
a_1266d1:
    mov rdi, r13
a_1266d4:
    mov rbp, rax
a_1266d7:
    xor eax, eax
a_1266d9:
    call a_11e5a2
a_1266de:
    mov rdi, qword ptr [rip + d_18a9c0]
a_1266e5:
    mov ecx, 1
a_1266ea:
    lea rdx, [rip + d_188a41]
a_1266f1:
    mov rsi, r12
a_1266f4:
    mov r13, rax
a_1266f7:
    call a_11e7be
a_1266fc:
    test rax, rax
a_1266ff:
    .byte 0x74
    .byte (a_12670e - . - 1) & 0xff
a_126701:
    mov rsi, r13
a_126704:
    mov rdi, rbp
a_126707:
    pop rbp
a_126708:
    pop r12
a_12670a:
    pop r13
a_12670c:
    jmp rax
a_12670e:
    pop rbp
a_12670f:
    xor eax, eax
a_126711:
    pop r12
a_126713:
    pop r13
a_126715:
    ret
