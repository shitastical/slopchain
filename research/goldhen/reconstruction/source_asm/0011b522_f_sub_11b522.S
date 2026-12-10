/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11b522, "ax"
    .globl f_sub_11b522
f_sub_11b522:
    .globl a_11b522
a_11b522:
    endbr64
a_11b526:
    push r14
a_11b528:
    push r13
a_11b52a:
    push r12
a_11b52c:
    push rbp
a_11b52d:
    push rbx
a_11b52e:
    mov r12, rdi
a_11b531:
    sub rsp, 0x40
a_11b535:
    mov r13d, esi
a_11b538:
    mov rbp, rdx
a_11b53b:
    lea r14, [rsp + 8]
a_11b540:
    call qword ptr [rip + d_18a868]
a_11b546:
    mov rdi, r14
a_11b549:
    mov edx, 0x38
a_11b54e:
    mov ebx, eax
a_11b550:
    xor esi, esi
a_11b552:
    call qword ptr [rip + d_18a650]
a_11b558:
    mov eax, r13d
a_11b55b:
    mov rdx, r14
a_11b55e:
    movsxd rdi, ebx
a_11b561:
    mov esi, 1
a_11b566:
    mov qword ptr [rsp + 0x18], r12
a_11b56b:
    mov qword ptr [rsp + 0x10], rax
a_11b570:
    call a_11b1df
a_11b575:
    mov rdx, qword ptr [rsp + 8]
a_11b57a:
    mov qword ptr [rbp], rdx
a_11b57e:
    add rsp, 0x40
a_11b582:
    pop rbx
a_11b583:
    pop rbp
a_11b584:
    pop r12
a_11b586:
    pop r13
a_11b588:
    pop r14
a_11b58a:
    ret
