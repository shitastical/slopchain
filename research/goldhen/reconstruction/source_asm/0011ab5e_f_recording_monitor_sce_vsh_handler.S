/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11ab5e, "ax"
    .globl f_recording_monitor_sce_vsh_handler
f_recording_monitor_sce_vsh_handler:
a_11ab5e:
    endbr64
a_11ab62:
    push r13
a_11ab64:
    lea rdi, [rip + d_1858d8]
a_11ab6b:
    push r12
a_11ab6d:
    xor eax, eax
a_11ab6f:
    push rbp
a_11ab70:
    lea r13, [rip + d_185945]
a_11ab77:
    call a_127a03
a_11ab7c:
    mov edi, 0x40
a_11ab81:
    lea r12, [rip + d_185956]
a_11ab88:
    call a_11c085
a_11ab8d:
    mov rdi, rax
a_11ab90:
    mov rbp, rax
a_11ab93:
    call a_118ea8
a_11ab98:
    mov rsi, qword ptr [rip + d_18a9c0]
a_11ab9f:
    mov rcx, r13
a_11aba2:
    push rax
a_11aba3:
    lea rax, [rip + d_11ac6a]
a_11abaa:
    mov rdx, r12
a_11abad:
    push rax
a_11abae:
    mov r9d, 2
a_11abb4:
    lea r8, [rip + d_18592f]
a_11abbb:
    mov rdi, rbp
a_11abbe:
    mov qword ptr [rip + d_18a358], rbp
a_11abc5:
    call a_118dec
a_11abca:
    mov edi, 0x40
a_11abcf:
    call a_11c085
a_11abd4:
    mov rdi, rax
a_11abd7:
    mov rbp, rax
a_11abda:
    call a_118ea8
a_11abdf:
    mov rsi, qword ptr [rip + d_18a9c0]
a_11abe6:
    mov rcx, r13
a_11abe9:
    mov rdx, r12
a_11abec:
    mov r9d, 2
a_11abf2:
    lea r8, [rip + d_18596b]
a_11abf9:
    mov rdi, rbp
a_11abfc:
    lea rax, [rip + d_11aa40]
a_11ac03:
    mov qword ptr [rsp], rax
a_11ac07:
    mov qword ptr [rip + d_18a350], rbp
a_11ac0e:
    call a_118dec
a_11ac13:
    mov edi, 0x40
a_11ac18:
    call a_11c085
a_11ac1d:
    mov rdi, rax
a_11ac20:
    mov rbp, rax
a_11ac23:
    call a_118ea8
a_11ac28:
    mov rsi, qword ptr [rip + d_18a9c0]
a_11ac2f:
    lea rax, [rip + 0x90]
a_11ac36:
    lea rcx, [rip + d_185991]
a_11ac3d:
    lea rdx, [rip + d_1859a2]
a_11ac44:
    mov rdi, rbp
a_11ac47:
    xor r9d, r9d
a_11ac4a:
    lea r8, [rip + d_18597e]
a_11ac51:
    mov qword ptr [rsp], rax
a_11ac55:
    mov qword ptr [rip + d_18a348], rbp
a_11ac5c:
    call a_118dec
a_11ac61:
    pop rdx
a_11ac62:
    pop rcx
a_11ac63:
    pop rbp
a_11ac64:
    pop r12
a_11ac66:
    pop r13
a_11ac68:
    ret
