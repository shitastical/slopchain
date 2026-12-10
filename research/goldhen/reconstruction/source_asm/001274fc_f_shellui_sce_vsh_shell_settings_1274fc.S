/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1274fc, "ax"
    .globl f_shellui_sce_vsh_shell_settings_1274fc
f_shellui_sce_vsh_shell_settings_1274fc:
a_1274fc:
    endbr64
a_127500:
    push r15
a_127502:
    mov r15, rdi
a_127505:
    mov rdi, qword ptr [rip + d_18a9c0]
a_12750c:
    push r14
a_12750e:
    mov r14, rsi
a_127511:
    push r13
a_127513:
    lea rsi, [rip + d_1876b9]
a_12751a:
    push r12
a_12751c:
    mov r13d, edx
a_12751f:
    push rbp
a_127520:
    lea rdx, [rip + d_188b80]
a_127527:
    call a_11e562
a_12752c:
    mov rdi, rax
a_12752f:
    mov rbp, rax
a_127532:
    call a_11e56c
a_127537:
    mov r12, rax
a_12753a:
    mov rdi, rax
a_12753d:
    call qword ptr [rip + d_18a420]
a_127543:
    mov rdi, r15
a_127546:
    xor eax, eax
a_127548:
    call a_11e5a2
a_12754d:
    lea rdx, [rip + d_187d6e]
a_127554:
    mov rsi, r12
a_127557:
    mov rcx, rax
a_12755a:
    mov rdi, rbp
a_12755d:
    call a_1381ec
a_127562:
    mov rdi, r14
a_127565:
    xor eax, eax
a_127567:
    call a_11e5a2
a_12756c:
    lea rdx, [rip + d_188777]
a_127573:
    mov rsi, r12
a_127576:
    mov rcx, rax
a_127579:
    mov rdi, rbp
a_12757c:
    call a_1381ec
a_127581:
    test r13d, r13d
a_127584:
    .byte 0x74
    .byte (a_12759b - . - 1) & 0xff
a_127586:
    mov ecx, r13d
a_127589:
    lea rdx, [rip + d_188c19]
a_127590:
    mov rsi, r12
a_127593:
    mov rdi, rbp
a_127596:
    call a_1390ff
a_12759b:
    pop rbp
a_12759c:
    mov rax, r12
a_12759f:
    pop r12
a_1275a1:
    pop r13
a_1275a3:
    pop r14
a_1275a5:
    pop r15
a_1275a7:
    ret
