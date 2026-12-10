/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1273c4, "ax"
    .globl f_overlay_uimanager_sce_vsh_shell_1273c4
f_overlay_uimanager_sce_vsh_shell_1273c4:
    .globl a_1273c4
a_1273c4:
    endbr64
a_1273c8:
    push r13
a_1273ca:
    push r12
a_1273cc:
    push rbp
a_1273cd:
    push rbx
a_1273ce:
    mov rbx, rdi
a_1273d1:
    push r11
a_1273d3:
    mov rdi, qword ptr [rip + d_18a9c0]
a_1273da:
    lea rdx, [rip + d_187768]
a_1273e1:
    mov rbp, rsi
a_1273e4:
    lea rsi, [rip + d_1876b9]
a_1273eb:
    call a_11e562
a_1273f0:
    lea rsi, [rip + d_18703d]
a_1273f7:
    mov rdi, rax
a_1273fa:
    mov r12, rax
a_1273fd:
    call a_11e84e
a_127402:
    test rax, rax
a_127405:
    .byte 0x74
    .byte (a_127447 - . - 1) & 0xff
a_127407:
    test rbp, rbp
a_12740a:
    mov r13, rax
a_12740d:
    .byte 0x75
    .byte (a_127416 - . - 1) & 0xff
a_12740f:
    lea rbp, [rip + d_188e82]
a_127416:
    mov rdi, rbp
a_127419:
    xor eax, eax
a_12741b:
    call a_11e5a2
a_127420:
    mov rdi, qword ptr [rip + d_18a9c0]
a_127427:
    mov r8, rbx
a_12742a:
    pop r10
a_12742c:
    mov rdx, r13
a_12742f:
    pop rbx
a_127430:
    mov rsi, r12
a_127433:
    pop rbp
a_127434:
    mov r9, rax
a_127437:
    pop r12
a_127439:
    lea rcx, [rip + d_187790]
a_127440:
    pop r13
a_127442:
    jmp a_138fb3
a_127447:
    pop rax
a_127448:
    pop rbx
a_127449:
    pop rbp
a_12744a:
    pop r12
a_12744c:
    pop r13
a_12744e:
    ret
