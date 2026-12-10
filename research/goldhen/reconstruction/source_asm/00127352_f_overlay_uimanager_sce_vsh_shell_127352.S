/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_127352, "ax"
    .globl f_overlay_uimanager_sce_vsh_shell_127352
f_overlay_uimanager_sce_vsh_shell_127352:
    .globl a_127352
a_127352:
    endbr64
a_127356:
    push r13
a_127358:
    mov r13, rdi
a_12735b:
    mov rdi, qword ptr [rip + d_18a9c0]
a_127362:
    push r12
a_127364:
    lea rdx, [rip + d_187768]
a_12736b:
    push rbp
a_12736c:
    lea rsi, [rip + d_1876b9]
a_127373:
    call a_11e562
a_127378:
    lea rsi, [rip + d_18703d]
a_12737f:
    mov rdi, rax
a_127382:
    mov rbp, rax
a_127385:
    call a_11e84e
a_12738a:
    test rax, rax
a_12738d:
    .byte 0x74
    .byte (a_1273bd - . - 1) & 0xff
a_12738f:
    mov r12, rax
a_127392:
    mov rdi, r13
a_127395:
    xor eax, eax
a_127397:
    call a_11e5a2
a_12739c:
    mov rdx, r12
a_12739f:
    mov rsi, rbp
a_1273a2:
    mov rdi, qword ptr [rip + d_18a9c0]
a_1273a9:
    mov r8, rax
a_1273ac:
    pop rbp
a_1273ad:
    lea rcx, [rip + d_187772]
a_1273b4:
    pop r12
a_1273b6:
    pop r13
a_1273b8:
    jmp a_1390bf
a_1273bd:
    pop rbp
a_1273be:
    pop r12
a_1273c0:
    pop r13
a_1273c2:
    ret
