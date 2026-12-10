/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_127460, "ax"
    .globl f_overlay_uimanager_sce_vsh_shell_127460
f_overlay_uimanager_sce_vsh_shell_127460:
    .globl a_127460
a_127460:
    endbr64
a_127464:
    push r13
a_127466:
    push r12
a_127468:
    push rbp
a_127469:
    push rbx
a_12746a:
    mov rbx, rdi
a_12746d:
    push r11
a_12746f:
    mov rdi, qword ptr [rip + d_18a9c0]
a_127476:
    lea rdx, [rip + d_187768]
a_12747d:
    mov rbp, rsi
a_127480:
    lea rsi, [rip + d_1876b9]
a_127487:
    call a_11e562
a_12748c:
    lea rsi, [rip + d_18703d]
a_127493:
    mov rdi, rax
a_127496:
    mov r12, rax
a_127499:
    call a_11e84e
a_12749e:
    test rax, rax
a_1274a1:
    .byte 0x74
    .byte (a_1274e3 - . - 1) & 0xff
a_1274a3:
    test rbp, rbp
a_1274a6:
    mov r13, rax
a_1274a9:
    .byte 0x75
    .byte (a_1274b2 - . - 1) & 0xff
a_1274ab:
    lea rbp, [rip + d_188e82]
a_1274b2:
    mov rdi, rbp
a_1274b5:
    xor eax, eax
a_1274b7:
    call a_11e5a2
a_1274bc:
    mov rdi, qword ptr [rip + d_18a9c0]
a_1274c3:
    mov r8, rbx
a_1274c6:
    pop r10
a_1274c8:
    mov rdx, r13
a_1274cb:
    pop rbx
a_1274cc:
    mov rsi, r12
a_1274cf:
    pop rbp
a_1274d0:
    mov r9, rax
a_1274d3:
    pop r12
a_1274d5:
    lea rcx, [rip + d_187781]
a_1274dc:
    pop r13
a_1274de:
    jmp a_138fb3
a_1274e3:
    pop rax
a_1274e4:
    pop rbx
a_1274e5:
    pop rbp
a_1274e6:
    pop r12
a_1274e8:
    pop r13
a_1274ea:
    ret
