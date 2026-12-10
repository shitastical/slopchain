/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_118046, "ax"
    .globl f_sysinfo_sub_118046
f_sysinfo_sub_118046:
    .globl a_118046
a_118046:
    endbr64
a_11804a:
    push r13
a_11804c:
    push r12
a_11804e:
    push rbp
a_11804f:
    push rbx
a_118050:
    sub rsp, 0x18
a_118054:
    mov r13, rdx
a_118057:
    mov qword ptr [rsp + 8], rsi
a_11805c:
    mov r12, rcx
a_11805f:
    mov qword ptr [rsp], rdi
a_118063:
    call a_117a5b
a_118068:
    mov rdi, qword ptr [rsp]
a_11806c:
    test rax, rax
a_11806f:
    mov rsi, qword ptr [rsp + 8]
a_118074:
    .byte 0x75
    .byte (a_11807b - . - 1) & 0xff
a_118076:
    call a_1179d0
a_11807b:
    mov rsi, r13
a_11807e:
    mov rdi, rax
a_118081:
    mov rbp, rax
a_118084:
    call a_117aa0
a_118089:
    test rax, rax
a_11808c:
    mov rbx, rax
a_11808f:
    .byte 0x75
    .byte (a_1180a9 - . - 1) & 0xff
a_118091:
    add rsp, 0x18
a_118095:
    mov rdx, r12
a_118098:
    pop rbx
a_118099:
    mov rsi, r13
a_11809c:
    mov rdi, rbp
a_11809f:
    pop rbp
a_1180a0:
    pop r12
a_1180a2:
    pop r13
a_1180a4:
    jmp a_117ae8
a_1180a9:
    mov rdi, qword ptr [rax + 8]
a_1180ad:
    call qword ptr [rip + d_18a690]
a_1180b3:
    mov rbp, qword ptr [rip + d_18a698]
a_1180ba:
    mov rdi, r12
a_1180bd:
    call qword ptr [rip + d_18a628]
a_1180c3:
    lea rdi, [rax + 1]
a_1180c7:
    call rbp
a_1180c9:
    mov rsi, r12
a_1180cc:
    mov qword ptr [rbx + 8], rax
a_1180d0:
    add rsp, 0x18
a_1180d4:
    pop rbx
a_1180d5:
    mov rdi, rax
a_1180d8:
    pop rbp
a_1180d9:
    pop r12
a_1180db:
    pop r13
a_1180dd:
    jmp qword ptr [rip + d_18a620]
