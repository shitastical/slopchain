/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_10434a, "ax"
    .globl f_sub_10434a
f_sub_10434a:
    .globl a_10434a
a_10434a:
    endbr64
a_10434e:
    push r14
a_104350:
    push r13
a_104352:
    push r12
a_104354:
    push rbp
a_104355:
    push rbx
a_104356:
    mov rcx, rsi
a_104359:
    sub rsp, 0x20
a_10435d:
    mov eax, dword ptr [rip + d_18b980]
a_104363:
    mov qword ptr [rsp + 8], rsi
a_104368:
    mov rbx, rdx
a_10436b:
    lea rsi, [rsp + 0x10]
a_104370:
    mov qword ptr [rsp + 0x10], 0
a_104379:
    mov rbp, rdi
a_10437c:
    lea r13d, [rax + 0x83fff]
a_104383:
    mov qword ptr [rsp + 0x18], 0
a_10438c:
    and r13d, 0xffffc000
a_104393:
    movsxd r13, r13d
a_104396:
    mov rdx, r13
a_104399:
    call a_103d45
a_10439e:
    test eax, eax
a_1043a0:
    mov r12d, eax
a_1043a3:
    .byte 0x75
    .byte (a_104400 - . - 1) & 0xff
a_1043a5:
    mov r14, qword ptr [rsp + 0x10]
a_1043aa:
    lea r8, [rsp + 0x18]
a_1043af:
    movsxd rdx, dword ptr [rip + d_18b980]
a_1043b6:
    lea rcx, [rip + d_18b914]
a_1043bd:
    mov rdi, rbp
a_1043c0:
    mov qword ptr [rsp], r8
a_1043c4:
    mov rsi, r14
a_1043c7:
    call a_103d36
a_1043cc:
    test eax, eax
a_1043ce:
    mov r12d, eax
a_1043d1:
    .byte 0x75
    .byte (a_104400 - . - 1) & 0xff
a_1043d3:
    mov r8, qword ptr [rsp]
a_1043d7:
    lea rcx, [rsp + 8]
a_1043dc:
    lea rsi, [r14 + 0xc]
a_1043e0:
    mov edx, 8
a_1043e5:
    mov rdi, rbp
a_1043e8:
    call a_103d36
a_1043ed:
    test eax, eax
a_1043ef:
    mov r12d, eax
a_1043f2:
    .byte 0x75
    .byte (a_104400 - . - 1) & 0xff
a_1043f4:
    add r14, qword ptr [rip + d_18b918]
a_1043fb:
    mov qword ptr [rbx], r14
a_1043fe:
    .byte 0xeb
    .byte (a_104415 - . - 1) & 0xff
a_104400:
    mov rsi, qword ptr [rsp + 0x10]
a_104405:
    test rsi, rsi
a_104408:
    .byte 0x74
    .byte (a_104415 - . - 1) & 0xff
a_10440a:
    mov rdx, r13
a_10440d:
    mov rdi, rbp
a_104410:
    call a_103e16
a_104415:
    add rsp, 0x20
a_104419:
    mov eax, r12d
a_10441c:
    pop rbx
a_10441d:
    pop rbp
a_10441e:
    pop r12
a_104420:
    pop r13
a_104422:
    pop r14
a_104424:
    ret
