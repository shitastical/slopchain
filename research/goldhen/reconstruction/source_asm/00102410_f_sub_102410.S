/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_102410, "ax"
    .globl f_sub_102410
f_sub_102410:
    .globl a_102410
a_102410:
    endbr64
a_102414:
    push r12
a_102416:
    push rbp
a_102417:
    push rbx
a_102418:
    mov ebx, edi
a_10241a:
    imul rbx, rbx, 0x30
a_10241e:
    mov rbp, rsi
a_102421:
    mov r12d, edx
a_102424:
    xor esi, esi
a_102426:
    add rbx, qword ptr [rip + 0x9a353]
a_10242d:
    mov edx, 0x30
a_102432:
    mov rdi, rbx
a_102435:
    call qword ptr [rip + 0x9a52d]
a_10243b:
    mov dword ptr [rbx], r12d
a_10243e:
    mov qword ptr [rbx + 8], rbp
a_102442:
    mov dword ptr [rbx + 0x2c], 1
a_102449:
    pop rbx
a_10244a:
    pop rbp
a_10244b:
    pop r12
a_10244d:
    ret
