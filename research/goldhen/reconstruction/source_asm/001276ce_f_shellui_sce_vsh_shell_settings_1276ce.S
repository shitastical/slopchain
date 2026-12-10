/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1276ce, "ax"
    .globl f_shellui_sce_vsh_shell_settings_1276ce
f_shellui_sce_vsh_shell_settings_1276ce:
    .globl a_1276ce
a_1276ce:
    endbr64
a_1276d2:
    push r15
a_1276d4:
    mov r15, rdi
a_1276d7:
    mov rdi, qword ptr [rip + d_18a9c0]
a_1276de:
    push r14
a_1276e0:
    push r13
a_1276e2:
    push r12
a_1276e4:
    push rbp
a_1276e5:
    lea rbp, [rip + d_1876b9]
a_1276ec:
    mov r14, rsi
a_1276ef:
    mov r13d, edx
a_1276f2:
    mov rsi, rbp
a_1276f5:
    lea rdx, [rip + d_188c60]
a_1276fc:
    call a_11e562
a_127701:
    mov rdi, qword ptr [rip + d_18a9c0]
a_127708:
    mov rsi, rbp
a_12770b:
    lea rdx, [rip + d_188bb0]
a_127712:
    mov r12, rax
a_127715:
    call a_11e562
a_12771a:
    mov rdi, r12
a_12771d:
    mov rbp, rax
a_127720:
    call a_11e56c
a_127725:
    mov r12, rax
a_127728:
    mov rdi, rax
a_12772b:
    call qword ptr [rip + d_18a420]
a_127731:
    mov rdi, r15
a_127734:
    xor eax, eax
a_127736:
    call a_11e5a2
a_12773b:
    lea rdx, [rip + d_187d6e]
a_127742:
    mov rsi, r12
a_127745:
    mov rcx, rax
a_127748:
    mov rdi, rbp
a_12774b:
    call a_1381ec
a_127750:
    mov rdi, r14
a_127753:
    xor eax, eax
a_127755:
    call a_11e5a2
a_12775a:
    lea rdx, [rip + d_188777]
a_127761:
    mov rsi, r12
a_127764:
    mov rcx, rax
a_127767:
    mov rdi, rbp
a_12776a:
    call a_1381ec
a_12776f:
    test r13d, r13d
a_127772:
    .byte 0x78
    .byte (a_127789 - . - 1) & 0xff
a_127774:
    mov ecx, r13d
a_127777:
    lea rdx, [rip + d_188c74]
a_12777e:
    mov rsi, r12
a_127781:
    mov rdi, rbp
a_127784:
    call a_13870b
a_127789:
    pop rbp
a_12778a:
    mov rax, r12
a_12778d:
    pop r12
a_12778f:
    pop r13
a_127791:
    pop r14
a_127793:
    pop r15
a_127795:
    ret
