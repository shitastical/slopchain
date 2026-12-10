/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11f67e, "ax"
    .globl f_config_gold_hen_payloads_ini_load
f_config_gold_hen_payloads_ini_load:
    .globl a_11f67e
a_11f67e:
    endbr64
a_11f682:
    cmp byte ptr [rip + d_18aa00], 0
a_11f689:
    .byte 0x0f, 0x84
    .long a_11f7c6 - . - 4
a_11f68f:
    push r15
a_11f691:
    push r14
a_11f693:
    push r13
a_11f695:
    push r12
a_11f697:
    push rbp
a_11f698:
    push rbx
a_11f699:
    push rdx
a_11f69a:
    lea r12, [rip + d_1875d9]
a_11f6a1:
    call a_117b89
a_11f6a6:
    mov rsi, r12
a_11f6a9:
    mov rdi, rax
a_11f6ac:
    mov rbp, rax
a_11f6af:
    call a_117c39
a_11f6b4:
    test al, al
a_11f6b6:
    .byte 0x0f, 0x84
    .long a_11f763 - . - 4
a_11f6bc:
    xor r14d, r14d
a_11f6bf:
    lea r15, [rip + d_1875f9]
a_11f6c6:
    cmp dword ptr [rbp + 8], r14d
a_11f6ca:
    mov ebx, r14d
a_11f6cd:
    .byte 0x0f, 0x8e
    .long a_11f763 - . - 4
a_11f6d3:
    imul r13, r14, 0x18
a_11f6d7:
    mov rax, qword ptr [rbp]
a_11f6db:
    mov rsi, r15
a_11f6de:
    inc r14
a_11f6e1:
    mov rdi, qword ptr [rax + r13]
a_11f6e5:
    call qword ptr [rip + d_18a638]
a_11f6eb:
    test eax, eax
a_11f6ed:
    .byte 0x75
    .byte (a_11f6c6 - . - 1) & 0xff
a_11f6ef:
    add r13, qword ptr [rbp]
a_11f6f3:
    xor r14d, r14d
a_11f6f6:
    cmp dword ptr [r13 + 0x10], r14d
a_11f6fa:
    mov rax, qword ptr [rip + d_18a690]
a_11f701:
    mov rdi, qword ptr [r13 + 8]
a_11f705:
    .byte 0x7e
    .byte (a_11f728 - . - 1) & 0xff
a_11f707:
    mov r15, r14
a_11f70a:
    inc r14
a_11f70d:
    shl r15, 4
a_11f711:
    mov rdi, qword ptr [rdi + r15]
a_11f715:
    call rax
a_11f717:
    mov rax, qword ptr [r13 + 8]
a_11f71b:
    mov rdi, qword ptr [rax + r15 + 8]
a_11f720:
    call qword ptr [rip + d_18a690]
a_11f726:
    .byte 0xeb
    .byte (a_11f6f6 - . - 1) & 0xff
a_11f728:
    call rax
a_11f72a:
    mov rdi, qword ptr [r13]
a_11f72e:
    call qword ptr [rip + d_18a690]
a_11f734:
    movsxd rdi, ebx
a_11f737:
    imul rdi, rdi, 0x18
a_11f73b:
    mov eax, dword ptr [rbp + 8]
a_11f73e:
    lea rdx, [rdi + 0x18]
a_11f742:
    dec eax
a_11f744:
    cmp ebx, eax
a_11f746:
    .byte 0x7d
    .byte (a_11f760 - . - 1) & 0xff
a_11f748:
    mov rsi, qword ptr [rbp]
a_11f74c:
    mov ecx, 6
a_11f751:
    inc ebx
a_11f753:
    add rdi, rsi
a_11f756:
    add rsi, rdx
a_11f759:
    .byte 0xf3, 0xa5
a_11f75b:
    mov rdi, rdx
a_11f75e:
    .byte 0xeb
    .byte (a_11f73b - . - 1) & 0xff
a_11f760:
    mov dword ptr [rbp + 8], eax
a_11f763:
    mov rbx, qword ptr [rip + d_18aa08]
a_11f76a:
    lea r13, [rip + d_187cc8]
a_11f771:
    test rbx, rbx
a_11f774:
    .byte 0x74
    .byte (a_11f7a0 - . - 1) & 0xff
a_11f776:
    mov rax, qword ptr [rbx + 0x10]
a_11f77a:
    lea rcx, [rip + d_187306]
a_11f781:
    lea rsi, [rip + d_1875f9]
a_11f788:
    mov rdi, rbp
a_11f78b:
    cmp byte ptr [rax + 8], 0
a_11f78f:
    mov rdx, qword ptr [rax]
a_11f792:
    cmovne rcx, r13
a_11f796:
    call a_118046
a_11f79b:
    mov rbx, qword ptr [rbx]
a_11f79e:
    .byte 0xeb
    .byte (a_11f771 - . - 1) & 0xff
a_11f7a0:
    mov rsi, r12
a_11f7a3:
    mov rdi, rbp
a_11f7a6:
    call a_117f4c
a_11f7ab:
    mov rdi, rbp
a_11f7ae:
    call a_117bb9
a_11f7b3:
    mov byte ptr [rip + d_18aa00], 0
a_11f7ba:
    pop rax
a_11f7bb:
    pop rbx
a_11f7bc:
    pop rbp
a_11f7bd:
    pop r12
a_11f7bf:
    pop r13
a_11f7c1:
    pop r14
a_11f7c3:
    pop r15
a_11f7c5:
    ret
a_11f7c6:
    ret
