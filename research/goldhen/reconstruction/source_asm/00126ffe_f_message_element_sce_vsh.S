/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_126ffe, "ax"
    .globl f_message_element_sce_vsh
f_message_element_sce_vsh:
    .globl a_126ffe
a_126ffe:
    endbr64
a_127002:
    push r14
a_127004:
    push r13
a_127006:
    mov r14, rdi
a_127009:
    push r12
a_12700b:
    push rbp
a_12700c:
    push rax
a_12700d:
    mov rdi, qword ptr [rip + d_18a9c0]
a_127014:
    lea rdx, [rip + d_188ba9]
a_12701b:
    mov r13, rsi
a_12701e:
    lea rsi, [rip + d_1876b9]
a_127025:
    call a_11e562
a_12702a:
    mov rdi, rax
a_12702d:
    mov rbp, rax
a_127030:
    call a_11e56c
a_127035:
    mov r12, rax
a_127038:
    mov rdi, rax
a_12703b:
    call qword ptr [rip + d_18a420]
a_127041:
    mov rdi, r14
a_127044:
    xor eax, eax
a_127046:
    call a_11e5a2
a_12704b:
    mov rsi, r12
a_12704e:
    lea rdx, [rip + d_187d6e]
a_127055:
    mov rcx, rax
a_127058:
    mov rdi, rbp
a_12705b:
    call a_1381ec
a_127060:
    mov rdi, r13
a_127063:
    xor eax, eax
a_127065:
    call a_11e5a2
a_12706a:
    lea rdx, [rip + d_188777]
a_127071:
    mov rsi, r12
a_127074:
    mov rcx, rax
a_127077:
    mov rdi, rbp
a_12707a:
    call a_1381ec
a_12707f:
    pop rdx
a_127080:
    mov rax, r12
a_127083:
    pop rbp
a_127084:
    pop r12
a_127086:
    pop r13
a_127088:
    pop r14
a_12708a:
    ret
