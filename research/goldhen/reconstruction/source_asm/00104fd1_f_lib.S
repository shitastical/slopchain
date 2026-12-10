/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_104fd1, "ax"
    .globl f_lib
f_lib:
    .globl a_104fd1
a_104fd1:
    endbr64
a_104fd5:
    test rdi, rdi
a_104fd8:
    mov eax, 1
a_104fdd:
    .byte 0x0f, 0x84
    .long a_1050a8 - . - 4
a_104fe3:
    mov rdx, qword ptr [rdi + 0x340]
a_104fea:
    test rdx, rdx
a_104fed:
    .byte 0x0f, 0x84
    .long a_1050a8 - . - 4
a_104ff3:
    push r13
a_104ff5:
    push r12
a_104ff7:
    push rbp
a_104ff8:
    push rbx
a_104ff9:
    sub rsp, 0x408
a_105000:
    mov rbx, qword ptr [rdx]
a_105003:
    mov r12, rsi
a_105006:
    lea r13, [rip + d_19af30]
a_10500d:
    test rbx, rbx
a_105010:
    .byte 0x0f, 0x84
    .long a_105098 - . - 4
a_105016:
    mov rdi, qword ptr [rbx + 8]
a_10501a:
    call a_105f0c
a_10501f:
    mov rsi, r12
a_105022:
    mov rdi, rax
a_105025:
    call qword ptr [rip + 0x97885]
a_10502b:
    test rax, rax
a_10502e:
    .byte 0x74
    .byte (a_105090 - . - 1) & 0xff
a_105030:
    mov rbp, qword ptr [rip + 0x97861]
a_105037:
    mov rdi, r13
a_10503a:
    call qword ptr [rip + 0x97910]
a_105040:
    mov rdi, qword ptr [rbx + 8]
a_105044:
    mov rsi, r13
a_105047:
    mov rdx, rax
a_10504a:
    call rbp
a_10504c:
    test eax, eax
a_10504e:
    .byte 0x74
    .byte (a_105090 - . - 1) & 0xff
a_105050:
    mov rbp, rsp
a_105053:
    mov rcx, r12
a_105056:
    mov rdx, r13
a_105059:
    lea rsi, [rip + d_19af44]
a_105060:
    mov rdi, rbp
a_105063:
    xor eax, eax
a_105065:
    call qword ptr [rip + 0x97815]
a_10506b:
    mov r12, qword ptr [rip + 0x978fe]
a_105072:
    mov rdi, rbp
a_105075:
    call qword ptr [rip + 0x978d5]
a_10507b:
    mov rdi, qword ptr [rbx + 8]
a_10507f:
    mov rsi, rbp
a_105082:
    lea rdx, [rax + 1]
a_105086:
    call r12
a_105089:
    mov eax, 1
a_10508e:
    .byte 0xeb
    .byte (a_10509a - . - 1) & 0xff
a_105090:
    mov rbx, qword ptr [rbx]
a_105093:
    .byte 0xe9
    .long a_10500d - . - 4
a_105098:
    xor eax, eax
a_10509a:
    add rsp, 0x408
a_1050a1:
    pop rbx
a_1050a2:
    pop rbp
a_1050a3:
    pop r12
a_1050a5:
    pop r13
a_1050a7:
    ret
a_1050a8:
    ret
