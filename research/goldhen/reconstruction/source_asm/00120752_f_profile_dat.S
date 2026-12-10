/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_120752, "ax"
    .globl f_profile_dat
f_profile_dat:
    .globl a_120752
a_120752:
    endbr64
a_120756:
    test rdi, rdi
a_120759:
    .byte 0x0f, 0x84
    .long a_12081c - . - 4
a_12075f:
    push r14
a_120761:
    push r13
a_120763:
    push r12
a_120765:
    push rbp
a_120766:
    push rbx
a_120767:
    mov rbp, rsi
a_12076a:
    sub rsp, 0x220
a_120771:
    test rsi, rsi
a_120774:
    .byte 0x0f, 0x84
    .long a_12080c - . - 4
a_12077a:
    lea rax, [rip + d_18785e]
a_120781:
    mov r12, rdi
a_120784:
    mov qword ptr [rsp + 0x10], rax
a_120789:
    lea rax, [rip + d_187862]
a_120790:
    mov qword ptr [rsp + 0x18], rax
a_120795:
    xor ebx, ebx
a_120797:
    lea r14, [rip + d_18786d]
a_12079e:
    mov r8, qword ptr [rsp + rbx*8 + 0x10]
a_1207a3:
    lea r13, [rsp + 0x20]
a_1207a8:
    mov rcx, r12
a_1207ab:
    mov rdx, r14
a_1207ae:
    mov esi, 0x200
a_1207b3:
    mov rdi, r13
a_1207b6:
    xor eax, eax
a_1207b8:
    mov qword ptr [rsp + 8], r8
a_1207bd:
    call qword ptr [rip + d_18a668]
a_1207c3:
    mov rdi, r13
a_1207c6:
    call a_127b12
a_1207cb:
    mov r8, qword ptr [rsp + 8]
a_1207d0:
    test eax, eax
a_1207d2:
    .byte 0x74
    .byte (a_1207f0 - . - 1) & 0xff
a_1207d4:
    mov rcx, r12
a_1207d7:
    lea rdx, [rip + d_187866]
a_1207de:
    mov esi, 0x200
a_1207e3:
    mov rdi, rbp
a_1207e6:
    xor eax, eax
a_1207e8:
    call qword ptr [rip + d_18a668]
a_1207ee:
    .byte 0xeb
    .byte (a_12080c - . - 1) & 0xff
a_1207f0:
    dec rbx
a_1207f3:
    .byte 0x74
    .byte (a_1207fc - . - 1) & 0xff
a_1207f5:
    mov ebx, 1
a_1207fa:
    .byte 0xeb
    .byte (a_12079e - . - 1) & 0xff
a_1207fc:
    lea rsi, [rip + d_187873]
a_120803:
    mov rdi, rbp
a_120806:
    call qword ptr [rip + d_18a620]
a_12080c:
    add rsp, 0x220
a_120813:
    pop rbx
a_120814:
    pop rbp
a_120815:
    pop r12
a_120817:
    pop r13
a_120819:
    pop r14
a_12081b:
    ret
a_12081c:
    ret
