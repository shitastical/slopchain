/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_118924, "ax"
    .globl f_active_items_read_only_118924
f_active_items_read_only_118924:
    .globl a_118924
a_118924:
    endbr64
a_118928:
    test rdi, rdi
a_11892b:
    .byte 0x0f, 0x84
    .long a_1189c6 - . - 4
a_118931:
    push r12
a_118933:
    lea rsi, [rip + d_1852c9]
a_11893a:
    push rbp
a_11893b:
    push rbx
a_11893c:
    call a_1380ed
a_118941:
    xor ebp, ebp
a_118943:
    lea r12, [rip + d_185470]
a_11894a:
    test rax, rax
a_11894d:
    mov rbx, rax
a_118950:
    .byte 0x74
    .byte (a_1189c1 - . - 1) & 0xff
a_118952:
    mov rsi, r12
a_118955:
    mov rdi, rbx
a_118958:
    call a_1383dc
a_11895d:
    cmp ebp, eax
a_11895f:
    .byte 0x7d
    .byte (a_1189c1 - . - 1) & 0xff
a_118961:
    mov rdi, qword ptr [rip + d_18a9a0]
a_118968:
    lea rdx, [rip + d_1852d5]
a_11896f:
    lea rsi, [rip + d_1852ea]
a_118976:
    call a_11e562
a_11897b:
    mov rdi, qword ptr [rip + d_18a9a0]
a_118982:
    mov r8d, ebp
a_118985:
    lea rcx, [rip + d_185309]
a_11898c:
    mov rdx, rbx
a_11898f:
    mov rsi, rax
a_118992:
    inc ebp
a_118994:
    call a_138434
a_118999:
    lea rsi, [rip + d_185312]
a_1189a0:
    mov rdi, rax
a_1189a3:
    call a_1380ed
a_1189a8:
    lea rsi, [rip + d_185321]
a_1189af:
    mov rdi, rax
a_1189b2:
    call a_13850a
a_1189b7:
    mov rdi, rax
a_1189ba:
    call a_118452
a_1189bf:
    .byte 0xeb
    .byte (a_118952 - . - 1) & 0xff
a_1189c1:
    pop rbx
a_1189c2:
    pop rbp
a_1189c3:
    pop r12
a_1189c5:
    ret
a_1189c6:
    ret
