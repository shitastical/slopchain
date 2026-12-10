/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1289d4, "ax"
    .globl f_overlay_find_widget_name_remove
f_overlay_find_widget_name_remove:
    .globl a_1289d4
a_1289d4:
    endbr64
a_1289d8:
    cmp qword ptr [rdi], 0
a_1289dc:
    .byte 0x74
    .byte (a_128a5c - . - 1) & 0xff
a_1289de:
    push r12
a_1289e0:
    push rbp
a_1289e1:
    push rbx
a_1289e2:
    mov rbp, rsi
a_1289e5:
    mov rbx, rdi
a_1289e8:
    call a_1288de
a_1289ed:
    test al, al
a_1289ef:
    .byte 0x74
    .byte (a_128a57 - . - 1) & 0xff
a_1289f1:
    mov rdi, rbp
a_1289f4:
    xor eax, eax
a_1289f6:
    call a_11e5a2
a_1289fb:
    mov rsi, qword ptr [rbx + 0x10]
a_1289ff:
    lea rcx, [rip + d_185371]
a_128a06:
    mov rdx, qword ptr [rbx]
a_128a09:
    mov r8, rax
a_128a0c:
    mov rdi, qword ptr [rip + d_18a9c0]
a_128a13:
    call a_138cbb
a_128a18:
    mov rsi, qword ptr [rbx + 0x10]
a_128a1c:
    xor ecx, ecx
a_128a1e:
    mov rdi, qword ptr [rip + d_18a9c0]
a_128a25:
    lea rdx, [rip + d_185382]
a_128a2c:
    mov r12, rax
a_128a2f:
    call a_11e7be
a_128a34:
    test rax, rax
a_128a37:
    .byte 0x74
    .byte (a_128a47 - . - 1) & 0xff
a_128a39:
    test r12, r12
a_128a3c:
    .byte 0x74
    .byte (a_128a45 - . - 1) & 0xff
a_128a3e:
    mov rdi, r12
a_128a41:
    call rax
a_128a43:
    .byte 0xeb
    .byte (a_128a47 - . - 1) & 0xff
a_128a45:
    call rax
a_128a47:
    mov rdi, qword ptr [rbx + 8]
a_128a4b:
    mov rsi, rbp
a_128a4e:
    pop rbx
a_128a4f:
    pop rbp
a_128a50:
    pop r12
a_128a52:
    jmp a_11bf08
a_128a57:
    pop rbx
a_128a58:
    pop rbp
a_128a59:
    pop r12
a_128a5b:
    ret
a_128a5c:
    ret
