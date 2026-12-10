/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_127646, "ax"
    .globl f_custom_element_sce_vsh
f_custom_element_sce_vsh:
a_127646:
    endbr64
a_12764a:
    push r14
a_12764c:
    push r13
a_12764e:
    mov r14, rdi
a_127651:
    push r12
a_127653:
    push rbp
a_127654:
    push rcx
a_127655:
    mov rdi, qword ptr [rip + d_18a9c0]
a_12765c:
    lea rdx, [rip + d_188c4a]
a_127663:
    mov r13d, esi
a_127666:
    lea rsi, [rip + d_1876b9]
a_12766d:
    call a_11e562
a_127672:
    mov rdi, rax
a_127675:
    mov rbp, rax
a_127678:
    call a_11e56c
a_12767d:
    mov r12, rax
a_127680:
    mov rdi, rax
a_127683:
    call qword ptr [rip + d_18a420]
a_127689:
    mov rdi, r14
a_12768c:
    xor eax, eax
a_12768e:
    call a_11e5a2
a_127693:
    lea rdx, [rip + d_187d6e]
a_12769a:
    mov rsi, r12
a_12769d:
    mov rcx, rax
a_1276a0:
    mov rdi, rbp
a_1276a3:
    call a_1381ec
a_1276a8:
    test r13d, r13d
a_1276ab:
    .byte 0x74
    .byte (a_1276c2 - . - 1) & 0xff
a_1276ad:
    mov ecx, r13d
a_1276b0:
    lea rdx, [rip + d_18669f]
a_1276b7:
    mov rsi, r12
a_1276ba:
    mov rdi, rbp
a_1276bd:
    call a_13870b
a_1276c2:
    pop rdx
a_1276c3:
    mov rax, r12
a_1276c6:
    pop rbp
a_1276c7:
    pop r12
a_1276c9:
    pop r13
a_1276cb:
    pop r14
a_1276cd:
    ret
