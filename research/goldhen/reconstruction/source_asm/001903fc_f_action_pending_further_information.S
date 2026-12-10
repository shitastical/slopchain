/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1903fc, "ax"
    .globl f_action_pending_further_information
f_action_pending_further_information:
a_1903fc:
    endbr64
a_190400:
    push r12
a_190402:
    push rbp
a_190403:
    push rbx
a_190404:
    mov rbx, rdi
a_190407:
    sub rsp, 0x480
a_19040e:
    mov r9, qword ptr [rdi + 0x538]
a_190415:
    lea rax, [rip + 0x3a90]
a_19041c:
    test r9, r9
a_19041f:
    mov r10, qword ptr [rax]
a_190422:
    .byte 0x0f, 0x84
    .long a_19051c - . - 4
a_190428:
    cmp byte ptr [r9], 0x2f
a_19042c:
    .byte 0x0f, 0x84
    .long a_1904dc - . - 4
a_190432:
    cmp byte ptr [rdi + 0x541], 0
a_190439:
    lea rax, [rip + d_19305a]
a_190440:
    lea r8, [rip + d_19320d]
a_190447:
    lea rbp, [rsp + 0x80]
a_19044f:
    lea rcx, [rdi + 0x540]
a_190456:
    lea rdx, [rip + d_1931f3]
a_19045d:
    mov esi, 0x400
a_190462:
    cmovne r8, rax
a_190466:
    mov rdi, rbp
a_190469:
    xor eax, eax
a_19046b:
    call r10
a_19046e:
    test eax, eax
a_190470:
    .byte 0x78
    .byte (a_19047f - . - 1) & 0xff
a_190472:
    inc eax
a_190474:
    cmp eax, 0x400
a_190479:
    .byte 0x0f, 0x87
    .long a_190504 - . - 4
a_19047f:
    mov rsi, rsp
a_190482:
    mov rdi, rbp
a_190485:
    call a_18c8c0
a_19048a:
    test eax, eax
a_19048c:
    .byte 0x78
    .byte (a_190504 - . - 1) & 0xff
a_19048e:
    lea rax, [rip + 0x39f7]
a_190495:
    mov rsi, rbp
a_190498:
    lea rdi, [rbx + 0x940]
a_19049f:
    lea rbp, [rip + d_193724]
a_1904a6:
    call qword ptr [rax]
a_1904a8:
    lea rax, [rip + 0x3a8d]
a_1904af:
    mov r12, qword ptr [rax]
a_1904b2:
    lea rax, [rip + 0x3ba3]
a_1904b9:
    mov rdi, rbp
a_1904bc:
    call qword ptr [rax]
a_1904be:
    mov edi, dword ptr [rbx + 8]
a_1904c1:
    mov rsi, rbp
a_1904c4:
    mov rdx, rax
a_1904c7:
    mov ecx, 0x20000
a_1904cc:
    call r12
a_1904cf:
    add rsp, 0x480
a_1904d6:
    pop rbx
a_1904d7:
    pop rbp
a_1904d8:
    pop r12
a_1904da:
    ret
    .byte 0x90
a_1904dc:
    lea rbp, [rsp + 0x80]
a_1904e4:
    mov rcx, r9
a_1904e7:
    lea rdx, [rip + d_193273]
a_1904ee:
    mov esi, 0x400
a_1904f3:
    mov rdi, rbp
a_1904f6:
    xor eax, eax
a_1904f8:
    call r10
a_1904fb:
    .byte 0xe9
    .long a_19046e - . - 4
    .byte 0x0f, 0x1f, 0x40, 0x00
a_190504:
    lea rax, [rip + 0x3a31]
a_19050b:
    lea rbp, [rip + d_1933e4]
a_190512:
    mov r12, qword ptr [rax]
a_190515:
    .byte 0xeb
    .byte (a_1904b2 - . - 1) & 0xff
    .byte 0x0f, 0x1f, 0x44, 0x00, 0x00
a_19051c:
    lea rcx, [rdi + 0x540]
a_190523:
    lea rbp, [rsp + 0x80]
a_19052b:
    .byte 0xeb
    .byte (a_1904e7 - . - 1) & 0xff
