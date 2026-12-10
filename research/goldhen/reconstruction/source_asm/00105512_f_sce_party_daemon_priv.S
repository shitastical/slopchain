/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_105512, "ax"
    .globl f_sce_party_daemon_priv
f_sce_party_daemon_priv:
    .globl a_105512
a_105512:
    endbr64
a_105516:
    test rsi, rsi
a_105519:
    push r12
a_10551b:
    push rbp
a_10551c:
    mov r12, rsi
a_10551f:
    push r8
a_105521:
    mov rbp, rdi
a_105524:
    .byte 0x75
    .byte (a_105535 - . - 1) & 0xff
a_105526:
    lea rdi, [rip + d_19aea2]
a_10552d:
    call a_103965
a_105532:
    mov r12, rax
a_105535:
    mov rdx, r12
a_105538:
    mov rsi, rbp
a_10553b:
    lea rdi, [rip + d_19af7e]
a_105542:
    call a_105363
a_105547:
    test rax, rax
a_10554a:
    .byte 0x75
    .byte (a_105562 - . - 1) & 0xff
a_10554c:
    pop rcx
a_10554d:
    mov rdx, r12
a_105550:
    mov rsi, rbp
a_105553:
    pop rbp
a_105554:
    pop r12
a_105556:
    lea rdi, [rip + d_19af98]
a_10555d:
    jmp a_105363
a_105562:
    pop rdx
a_105563:
    pop rbp
a_105564:
    pop r12
a_105566:
    ret
