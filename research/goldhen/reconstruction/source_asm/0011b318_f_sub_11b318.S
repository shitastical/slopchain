/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11b318, "ax"
    .globl f_sub_11b318
f_sub_11b318:
    .globl a_11b318
a_11b318:
    endbr64
a_11b31c:
    push r12
a_11b31e:
    push rbp
a_11b31f:
    push rbx
a_11b320:
    mov edx, 0x10
a_11b325:
    sub rsp, 0x10
a_11b329:
    mov rbx, rdi
a_11b32c:
    mov r12, rsp
a_11b32f:
    mov rbp, rsi
a_11b332:
    mov rdi, r12
a_11b335:
    xor esi, esi
a_11b337:
    call qword ptr [rip + d_18a650]
a_11b33d:
    mov edi, 5
a_11b342:
    mov rsi, r12
a_11b345:
    call a_11b214
a_11b34a:
    mov rdi, qword ptr [rsp + 8]
a_11b34f:
    test rdi, rdi
a_11b352:
    .byte 0x74
    .byte (a_11b37e - . - 1) & 0xff
a_11b354:
    shl rdi, 4
a_11b358:
    call qword ptr [rip + d_18a698]
a_11b35e:
    mov rsi, r12
a_11b361:
    mov edi, 5
a_11b366:
    mov qword ptr [rsp], rax
a_11b36a:
    call a_11b214
a_11b36f:
    mov rdx, qword ptr [rsp + 8]
a_11b374:
    mov dword ptr [rbp], edx
a_11b377:
    mov rdx, qword ptr [rsp]
a_11b37b:
    mov qword ptr [rbx], rdx
a_11b37e:
    add rsp, 0x10
a_11b382:
    pop rbx
a_11b383:
    pop rbp
a_11b384:
    pop r12
a_11b386:
    ret
