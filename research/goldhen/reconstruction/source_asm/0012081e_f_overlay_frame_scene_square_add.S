/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_12081e, "ax"
    .globl f_overlay_frame_scene_square_add
f_overlay_frame_scene_square_add:
    .globl a_12081e
a_12081e:
    endbr64
a_120822:
    push r14
a_120824:
    push r13
a_120826:
    push r12
a_120828:
    push rbp
a_120829:
    push rbx
a_12082a:
    mov rbp, rdi
a_12082d:
    sub rsp, 0x10
a_120831:
    mov ebx, esi
a_120833:
    mov rdi, qword ptr [rip + d_18a9b0]
a_12083a:
    lea rdx, [rip + d_1851b4]
a_120841:
    mov rsi, qword ptr [rip + d_18a958]
a_120848:
    call a_11e562
a_12084d:
    test rax, rax
a_120850:
    .byte 0x75
    .byte (a_120857 - . - 1) & 0xff
a_120852:
    xor r13d, r13d
a_120855:
    .byte 0xeb
    .byte (a_12089d - . - 1) & 0xff
a_120857:
    mov r12, rax
a_12085a:
    lea rsi, [rip + d_18769f]
a_120861:
    mov rdi, rax
a_120864:
    call qword ptr [rip + d_18a498]
a_12086a:
    test rax, rax
a_12086d:
    mov r13, rax
a_120870:
    .byte 0x74
    .byte (a_120852 - . - 1) & 0xff
a_120872:
    mov rdi, qword ptr [rip + d_18a9d0]
a_120879:
    mov rsi, r12
a_12087c:
    call qword ptr [rip + d_18a3d8]
a_120882:
    test rax, rax
a_120885:
    mov rdi, rax
a_120888:
    .byte 0x74
    .byte (a_120852 - . - 1) & 0xff
a_12088a:
    mov rsi, r13
a_12088d:
    lea rdx, [rsp + 8]
a_120892:
    call qword ptr [rip + d_18a3d0]
a_120898:
    mov r13, qword ptr [rsp + 8]
a_12089d:
    mov rsi, qword ptr [rip + d_18a958]
a_1208a4:
    lea rdx, [rip + d_1851b9]
a_1208ab:
    mov rdi, qword ptr [rip + d_18a9b0]
a_1208b2:
    xor r12d, r12d
a_1208b5:
    call a_11e562
a_1208ba:
    test bl, bl
a_1208bc:
    mov r14, rax
a_1208bf:
    .byte 0x74
    .byte (a_1208d2 - . - 1) & 0xff
a_1208c1:
    lea rdi, [rip + d_187890]
a_1208c8:
    xor eax, eax
a_1208ca:
    call a_11e5a2
a_1208cf:
    mov r12, rax
a_1208d2:
    mov rdi, qword ptr [rip + d_18a9b0]
a_1208d9:
    mov ecx, 2
a_1208de:
    lea rdx, [rip + d_1851d0]
a_1208e5:
    mov rsi, r14
a_1208e8:
    call a_11e7be
a_1208ed:
    test rax, rax
a_1208f0:
    .byte 0x74
    .byte (a_120922 - . - 1) & 0xff
a_1208f2:
    test rbp, rbp
a_1208f5:
    .byte 0x74
    .byte (a_12090e - . - 1) & 0xff
a_1208f7:
    add rsp, 0x10
a_1208fb:
    mov rdx, r12
a_1208fe:
    pop rbx
a_1208ff:
    mov rsi, r13
a_120902:
    mov rdi, rbp
a_120905:
    pop rbp
a_120906:
    pop r12
a_120908:
    pop r13
a_12090a:
    pop r14
a_12090c:
    jmp rax
a_12090e:
    add rsp, 0x10
a_120912:
    mov rsi, r12
a_120915:
    pop rbx
a_120916:
    mov rdi, r13
a_120919:
    pop rbp
a_12091a:
    pop r12
a_12091c:
    pop r13
a_12091e:
    pop r14
a_120920:
    jmp rax
a_120922:
    add rsp, 0x10
a_120926:
    pop rbx
a_120927:
    pop rbp
a_120928:
    pop r12
a_12092a:
    pop r13
a_12092c:
    pop r14
a_12092e:
    ret
