/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1265e0, "ax"
    .globl f_memory_stream_ctor
f_memory_stream_ctor:
a_1265e0:
    endbr64
a_1265e4:
    push r13
a_1265e6:
    push r12
a_1265e8:
    push rbp
a_1265e9:
    mov rbp, rdi
a_1265ec:
    push rbx
a_1265ed:
    mov ebx, esi
a_1265ef:
    push rcx
a_1265f0:
    call qword ptr [rip + d_18a418]
a_1265f6:
    mov esi, ebx
a_1265f8:
    mov rdi, rax
a_1265fb:
    call a_11e7a6
a_126600:
    xor edx, edx
a_126602:
    mov esi, 1
a_126607:
    mov rdi, rax
a_12660a:
    mov r13, rax
a_12660d:
    call qword ptr [rip + d_18a428]
a_126613:
    mov rsi, rbp
a_126616:
    movsxd rdx, ebx
a_126619:
    mov rdi, rax
a_12661c:
    call qword ptr [rip + d_18a658]
a_126622:
    mov rdi, qword ptr [rip + d_18a9a0]
a_126629:
    lea rdx, [rip + d_188a2a]
a_126630:
    lea rsi, [rip + d_188a37]
a_126637:
    call a_11e562
a_12663c:
    mov rdi, rax
a_12663f:
    mov rbp, rax
a_126642:
    call a_11e56c
a_126647:
    mov rdi, qword ptr [rip + d_18a9a0]
a_12664e:
    mov ecx, 2
a_126653:
    lea rdx, [rip + d_1853f1]
a_12665a:
    mov rsi, rbp
a_12665d:
    mov r12, rax
a_126660:
    call a_11e7be
a_126665:
    test rax, rax
a_126668:
    .byte 0x74
    .byte (a_126688 - . - 1) & 0xff
a_12666a:
    test r12, r12
a_12666d:
    .byte 0x74
    .byte (a_12667e - . - 1) & 0xff
a_12666f:
    mov edx, 1
a_126674:
    mov rsi, r13
a_126677:
    mov rdi, r12
a_12667a:
    call rax
a_12667c:
    .byte 0xeb
    .byte (a_126688 - . - 1) & 0xff
a_12667e:
    mov esi, 1
a_126683:
    mov rdi, r13
a_126686:
    call rax
a_126688:
    pop rdx
a_126689:
    mov rax, r12
a_12668c:
    pop rbx
a_12668d:
    pop rbp
a_12668e:
    pop r12
a_126690:
    pop r13
a_126692:
    ret
