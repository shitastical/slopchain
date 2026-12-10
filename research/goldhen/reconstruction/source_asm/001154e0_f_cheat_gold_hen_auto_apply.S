/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1154e0, "ax"
    .globl f_cheat_gold_hen_auto_apply
f_cheat_gold_hen_auto_apply:
    .globl a_1154e0
a_1154e0:
    endbr64
a_1154e4:
    push r15
a_1154e6:
    push r14
a_1154e8:
    push r13
a_1154ea:
    push r12
a_1154ec:
    push rbp
a_1154ed:
    mov r14, rdi
a_1154f0:
    sub rsp, 0x120
a_1154f7:
    mov r15d, edx
a_1154fa:
    lea r12, [rsp + 0x20]
a_1154ff:
    mov r13, rsi
a_115502:
    mov rdi, r12
a_115505:
    call a_114866
a_11550a:
    call a_117b89
a_11550f:
    mov rsi, r12
a_115512:
    mov rdi, rax
a_115515:
    mov rbp, rax
a_115518:
    call a_117c39
a_11551d:
    lea r8, [rsp + 0x1e]
a_115522:
    mov ecx, r15d
a_115525:
    mov qword ptr [rsp + 8], r8
a_11552a:
    mov rdi, r8
a_11552d:
    lea rdx, [rip + d_18504e]
a_115534:
    mov esi, 2
a_115539:
    xor eax, eax
a_11553b:
    call qword ptr [rip + d_18a668]
a_115541:
    mov rcx, r14
a_115544:
    lea r14, [rip + d_18501d]
a_11554b:
    mov rsi, r14
a_11554e:
    mov rdi, rbp
a_115551:
    lea rdx, [rip + d_185013]
a_115558:
    call a_118046
a_11555d:
    mov rcx, qword ptr [rsp + 8]
a_115562:
    mov rdx, r13
a_115565:
    mov rsi, r14
a_115568:
    mov rdi, rbp
a_11556b:
    call a_118046
a_115570:
    mov rsi, r12
a_115573:
    mov rdi, rbp
a_115576:
    call a_117f4c
a_11557b:
    mov rdi, rbp
a_11557e:
    call a_117bb9
a_115583:
    add rsp, 0x120
a_11558a:
    pop rbp
a_11558b:
    pop r12
a_11558d:
    pop r13
a_11558f:
    pop r14
a_115591:
    pop r15
a_115593:
    ret
