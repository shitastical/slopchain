/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1002eb, "ax"
    .globl f_sub_1002eb
f_sub_1002eb:
a_1002eb:
    push r15
a_1002ed:
    push r14
a_1002ef:
    push r13
a_1002f1:
    push r12
a_1002f3:
    push rbp
a_1002f4:
    push rbx
a_1002f5:
    sub rsp, 0x28
a_1002f9:
    mov ebx, edx
a_1002fb:
    lea r15, [rsp + 0xc]
a_100300:
    mov rbp, rcx
a_100303:
    mov r14, qword ptr gs:[0]
a_10030c:
    mov r12, rdi
a_10030f:
    mov r13, rsi
a_100312:
    mov rdi, r15
a_100315:
    mov edx, 0x14
a_10031a:
    xor esi, esi
a_10031c:
    call qword ptr [rip + 0x9c646]
a_100322:
    mov dword ptr [rsp + 0xc], ebx
a_100326:
    lea rdi, [rsp + 0x10]
a_10032b:
    mov rsi, r13
a_10032e:
    mov edx, 0x10
a_100333:
    call qword ptr [rip + 0x9c637]
a_100339:
    mov rsi, qword ptr [rip + 0x9c438]
a_100340:
    mov rdi, r14
a_100343:
    xor edx, edx
a_100345:
    call qword ptr [rip + 0x9c585]
a_10034b:
    mov rcx, r12
a_10034e:
    mov rsi, r15
a_100351:
    mov rdi, rbp
a_100354:
    mov r8d, 0x20
a_10035a:
    mov edx, 0x14
a_10035f:
    call qword ptr [rip + 0x9c50b]
a_100365:
    mov rsi, qword ptr [rip + 0x9c40c]
a_10036c:
    mov rdi, r14
a_10036f:
    call qword ptr [rip + 0x9c553]
a_100375:
    add rsp, 0x28
a_100379:
    pop rbx
a_10037a:
    pop rbp
a_10037b:
    pop r12
a_10037d:
    pop r13
a_10037f:
    pop r14
a_100381:
    pop r15
a_100383:
    ret
