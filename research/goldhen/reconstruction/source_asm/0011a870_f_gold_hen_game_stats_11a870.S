/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11a870, "ax"
    .globl f_gold_hen_game_stats_11a870
f_gold_hen_game_stats_11a870:
    .globl a_11a870
a_11a870:
    endbr64
a_11a874:
    push r15
a_11a876:
    push r14
a_11a878:
    push r13
a_11a87a:
    push r12
a_11a87c:
    push rbp
a_11a87d:
    push rbx
a_11a87e:
    sub rsp, 0x128
a_11a885:
    mov rbx, rdi
a_11a888:
    mov rdi, qword ptr [rdi + 0x18]
a_11a88c:
    test rdi, rdi
a_11a88f:
    .byte 0x0f, 0x84
    .long a_11a928 - . - 4
a_11a895:
    lea r12, [rsp + 0x20]
a_11a89a:
    mov r13, rsp
a_11a89d:
    mov rsi, r12
a_11a8a0:
    lea r15, [rip + d_18504e]
a_11a8a7:
    call a_11a7b6
a_11a8ac:
    call a_117b89
a_11a8b1:
    mov ecx, dword ptr [rbx]
a_11a8b3:
    mov rdi, r13
a_11a8b6:
    mov rbp, rax
a_11a8b9:
    mov rdx, r15
a_11a8bc:
    mov esi, 0x10
a_11a8c1:
    lea r14, [rsp + 0x10]
a_11a8c6:
    xor eax, eax
a_11a8c8:
    call qword ptr [rip + d_18a668]
a_11a8ce:
    mov ecx, dword ptr [rbx + 4]
a_11a8d1:
    mov rdx, r15
a_11a8d4:
    mov esi, 0x10
a_11a8d9:
    mov rdi, r14
a_11a8dc:
    xor eax, eax
a_11a8de:
    call qword ptr [rip + d_18a668]
a_11a8e4:
    mov rcx, r13
a_11a8e7:
    lea r13, [rip + d_1858fd]
a_11a8ee:
    lea rdx, [rip + d_1858f1]
a_11a8f5:
    mov rsi, r13
a_11a8f8:
    mov rdi, rbp
a_11a8fb:
    call a_118046
a_11a900:
    mov rcx, r14
a_11a903:
    lea rdx, [rip + d_185910]
a_11a90a:
    mov rsi, r13
a_11a90d:
    mov rdi, rbp
a_11a910:
    call a_118046
a_11a915:
    mov rdi, rbp
a_11a918:
    mov rsi, r12
a_11a91b:
    call a_117f4c
a_11a920:
    mov rdi, rbp
a_11a923:
    call a_117bb9
a_11a928:
    add rsp, 0x128
a_11a92f:
    pop rbx
a_11a930:
    pop rbp
a_11a931:
    pop r12
a_11a933:
    pop r13
a_11a935:
    pop r14
a_11a937:
    pop r15
a_11a939:
    ret
