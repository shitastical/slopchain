/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_18f564, "ax"
    .globl f_directory_action_ctor
f_directory_action_ctor:
a_18f564:
    endbr64
a_18f568:
    push rbp
a_18f569:
    mov rbp, rsp
a_18f56c:
    push r15
a_18f56e:
    push r14
a_18f570:
    push r13
a_18f572:
    push r12
a_18f574:
    push rbx
a_18f575:
    sub rsp, 0x508
a_18f57c:
    lea r12, [rip + 0x4ad9]
a_18f583:
    lea r15, [rdi + 0x540]
a_18f58a:
    mov rbx, rdi
a_18f58d:
    mov rdi, r15
a_18f590:
    call qword ptr [r12]
a_18f594:
    mov rcx, rsp
a_18f597:
    add rax, rax
a_18f59a:
    lea r14, [rax + 1]
a_18f59e:
    add rax, 0x10
a_18f5a2:
    mov rdx, rax
a_18f5a5:
    and rax, 0xfffffffffffff000
a_18f5ab:
    sub rcx, rax
a_18f5ae:
    and rdx, 0xfffffffffffffff0
a_18f5b2:
    cmp rsp, rcx
a_18f5b5:
    .byte 0x74
    .byte (a_18f5cc - . - 1) & 0xff
a_18f5b7:
    sub rsp, 0x1000
a_18f5be:
    or qword ptr [rsp + 0xff8], 0
a_18f5c7:
    cmp rsp, rcx
a_18f5ca:
    .byte 0x75
    .byte (a_18f5b7 - . - 1) & 0xff
a_18f5cc:
    and edx, 0xfff
a_18f5d2:
    sub rsp, rdx
a_18f5d5:
    test rdx, rdx
a_18f5d8:
    .byte 0x0f, 0x85
    .long a_18f6dc - . - 4
a_18f5de:
    mov rdi, r15
a_18f5e1:
    mov r13, rsp
a_18f5e4:
    call qword ptr [r12]
a_18f5e8:
    test eax, eax
a_18f5ea:
    .byte 0x0f, 0x8e
    .long a_18f6e7 - . - 4
a_18f5f0:
    lea r8d, [r14 - 1]
a_18f5f4:
    test r8d, r8d
a_18f5f7:
    .byte 0x0f, 0x8e
    .long a_18f6e7 - . - 4
a_18f5fd:
    lea edi, [rax - 1]
a_18f600:
    mov rdx, rbx
a_18f603:
    add rdi, rbx
a_18f606:
    xor eax, eax
a_18f608:
    .byte 0xeb
    .byte (a_18f614 - . - 1) & 0xff
    .byte 0x66, 0x90
a_18f60c:
    inc rdx
a_18f60f:
    cmp eax, r8d
a_18f612:
    .byte 0x7d
    .byte (a_18f63a - . - 1) & 0xff
a_18f614:
    movzx ecx, byte ptr [rdx + 0x540]
a_18f61b:
    movsxd rsi, eax
a_18f61e:
    cmp cl, 0x22
a_18f621:
    mov byte ptr [r13 + rsi], cl
a_18f626:
    .byte 0x75
    .byte (a_18f633 - . - 1) & 0xff
a_18f628:
    inc eax
a_18f62a:
    movsxd rcx, eax
a_18f62d:
    mov byte ptr [r13 + rcx], 0x22
a_18f633:
    inc eax
a_18f635:
    cmp rdx, rdi
a_18f638:
    .byte 0x75
    .byte (a_18f60c - . - 1) & 0xff
a_18f63a:
    cmp r14d, eax
a_18f63d:
    .byte 0x7e
    .byte (a_18f69d - . - 1) & 0xff
a_18f63f:
    lea r8, [rip + 0x4866]
a_18f646:
    cdqe
a_18f648:
    lea r14, [rbp - 0x530]
a_18f64f:
    mov byte ptr [r13 + rax], 0
a_18f655:
    mov rcx, r13
a_18f658:
    lea rdx, [rip + d_1935c4]
a_18f65f:
    mov esi, 0x4ff
a_18f664:
    mov rdi, r14
a_18f667:
    xor eax, eax
a_18f669:
    call qword ptr [r8]
a_18f66c:
    lea rax, [rip + 0x48c9]
a_18f673:
    mov rdi, r14
a_18f676:
    mov r13, qword ptr [rax]
a_18f679:
    call qword ptr [r12]
a_18f67d:
    mov edi, dword ptr [rbx + 8]
a_18f680:
    mov rsi, r14
a_18f683:
    mov rdx, rax
a_18f686:
    mov ecx, 0x20000
a_18f68b:
    call r13
a_18f68e:
    lea rsp, [rbp - 0x28]
a_18f692:
    pop rbx
a_18f693:
    pop r12
a_18f695:
    pop r13
a_18f697:
    pop r14
a_18f699:
    pop r15
a_18f69b:
    pop rbp
a_18f69c:
    ret
a_18f69d:
    lea rax, [rip + 0x4898]
a_18f6a4:
    lea r13, [rip + d_1933e4]
a_18f6ab:
    mov rdi, r13
a_18f6ae:
    mov r14, qword ptr [rax]
a_18f6b1:
    call qword ptr [r12]
a_18f6b5:
    mov edi, dword ptr [rbx + 8]
a_18f6b8:
    mov rsi, r13
a_18f6bb:
    mov rdx, rax
a_18f6be:
    mov ecx, 0x20000
a_18f6c3:
    call r14
a_18f6c6:
    lea rsp, [rbp - 0x28]
a_18f6ca:
    pop rbx
a_18f6cb:
    pop r12
a_18f6cd:
    pop r13
a_18f6cf:
    pop r14
a_18f6d1:
    pop r15
a_18f6d3:
    pop rbp
a_18f6d4:
    ret
    .byte 0x0f, 0x1f, 0x80, 0x00, 0x00, 0x00, 0x00
a_18f6dc:
    or qword ptr [rsp + rdx - 8], 0
a_18f6e2:
    .byte 0xe9
    .long a_18f5de - . - 4
a_18f6e7:
    xor eax, eax
a_18f6e9:
    .byte 0xe9
    .long a_18f63a - . - 4
