/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11a7dc, "ax"
    .globl f_gold_hen_game_stats
f_gold_hen_game_stats:
    .globl a_11a7dc
a_11a7dc:
    endbr64
a_11a7e0:
    push r12
a_11a7e2:
    push rbp
a_11a7e3:
    push rbx
a_11a7e4:
    mov rbx, rdi
a_11a7e7:
    sub rsp, 0x100
a_11a7ee:
    mov rdi, qword ptr [rdi + 0x18]
a_11a7f2:
    test rdi, rdi
a_11a7f5:
    .byte 0x74
    .byte (a_11a864 - . - 1) & 0xff
a_11a7f7:
    mov r12, rsp
a_11a7fa:
    mov rsi, r12
a_11a7fd:
    call a_11a7b6
a_11a802:
    mov rdi, r12
a_11a805:
    call a_127b12
a_11a80a:
    test eax, eax
a_11a80c:
    .byte 0x75
    .byte (a_11a817 - . - 1) & 0xff
a_11a80e:
    mov qword ptr [rbx], 0
a_11a815:
    .byte 0xeb
    .byte (a_11a864 - . - 1) & 0xff
a_11a817:
    call a_117b89
a_11a81c:
    mov rsi, r12
a_11a81f:
    lea r12, [rip + d_1858fd]
a_11a826:
    mov rbp, rax
a_11a829:
    mov rdi, rax
a_11a82c:
    call a_117c39
a_11a831:
    mov rcx, rbx
a_11a834:
    lea rdx, [rip + d_1858f1]
a_11a83b:
    mov rsi, r12
a_11a83e:
    mov rdi, rbp
a_11a841:
    call a_118137
a_11a846:
    mov rdi, rbp
a_11a849:
    lea rcx, [rbx + 4]
a_11a84d:
    lea rdx, [rip + d_185910]
a_11a854:
    mov rsi, r12
a_11a857:
    call a_118137
a_11a85c:
    mov rdi, rbp
a_11a85f:
    call a_117bb9
a_11a864:
    add rsp, 0x100
a_11a86b:
    pop rbx
a_11a86c:
    pop rbp
a_11a86d:
    pop r12
a_11a86f:
    ret
