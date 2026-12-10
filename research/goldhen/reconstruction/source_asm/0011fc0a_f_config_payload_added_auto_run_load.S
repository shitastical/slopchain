/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11fc0a, "ax"
    .globl f_config_payload_added_auto_run_load
f_config_payload_added_auto_run_load:
    .globl a_11fc0a
a_11fc0a:
    endbr64
a_11fc0e:
    test rdi, rdi
a_11fc11:
    .byte 0x0f, 0x84
    .long a_11fccc - . - 4
a_11fc17:
    push r12
a_11fc19:
    push rbp
a_11fc1a:
    sub rsp, 0x108
a_11fc21:
    mov rbp, qword ptr [rip + d_18aa08]
a_11fc28:
    mov r12, rdi
a_11fc2b:
    test rbp, rbp
a_11fc2e:
    .byte 0x74
    .byte (a_11fc4a - . - 1) & 0xff
a_11fc30:
    mov rax, qword ptr [rbp + 0x10]
a_11fc34:
    mov rsi, r12
a_11fc37:
    mov rdi, qword ptr [rax]
a_11fc3a:
    call qword ptr [rip + d_18a638]
a_11fc40:
    test eax, eax
a_11fc42:
    .byte 0x74
    .byte (a_11fc9a - . - 1) & 0xff
a_11fc44:
    mov rbp, qword ptr [rbp]
a_11fc48:
    .byte 0xeb
    .byte (a_11fc2b - . - 1) & 0xff
a_11fc4a:
    mov edi, 0x10
a_11fc4f:
    call a_11c085
a_11fc54:
    mov rdi, r12
a_11fc57:
    mov qword ptr [rax], 0
a_11fc5e:
    mov rbp, rax
a_11fc61:
    mov byte ptr [rax + 8], 0
a_11fc65:
    call qword ptr [rip + d_18a5e8]
a_11fc6b:
    mov byte ptr [rbp + 8], 1
a_11fc6f:
    mov rsi, rbp
a_11fc72:
    mov qword ptr [rbp], rax
a_11fc76:
    lea rdi, [rip + d_18aa08]
a_11fc7d:
    mov rbp, rsp
a_11fc80:
    call a_138f0a
a_11fc85:
    mov byte ptr [rip + d_18aa00], 1
a_11fc8c:
    call a_11f67e
a_11fc91:
    lea rdx, [rip + d_18765f]
a_11fc98:
    .byte 0xeb
    .byte (a_11fca4 - . - 1) & 0xff
a_11fc9a:
    mov rbp, rsp
a_11fc9d:
    lea rdx, [rip + d_18767e]
a_11fca4:
    mov rdi, rbp
a_11fca7:
    mov esi, 0x100
a_11fcac:
    xor eax, eax
a_11fcae:
    call qword ptr [rip + d_18a668]
a_11fcb4:
    mov rsi, rbp
a_11fcb7:
    mov edi, 4
a_11fcbc:
    call a_11b1fb
a_11fcc1:
    add rsp, 0x108
a_11fcc8:
    pop rbp
a_11fcc9:
    pop r12
a_11fccb:
    ret
a_11fccc:
    ret
