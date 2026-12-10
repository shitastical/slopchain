/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_127894, "ax"
    .globl f_cheat_sub_127894
f_cheat_sub_127894:
    .globl a_127894
a_127894:
    endbr64
a_127898:
    push r14
a_12789a:
    push r13
a_12789c:
    push r12
a_12789e:
    push rbp
a_12789f:
    push rbx
a_1278a0:
    mov rbp, rdi
a_1278a3:
    sub rsp, 0x100
a_1278aa:
    mov r12, rsi
a_1278ad:
    mov rdi, rsp
a_1278b0:
    lea rsi, [rip + d_183648]
a_1278b7:
    mov ecx, 0x40
a_1278bc:
    .byte 0xf3, 0xa5
a_1278be:
    mov rdi, rbp
a_1278c1:
    call qword ptr [rip + d_18a628]
a_1278c7:
    mov edi, eax
a_1278c9:
    mov rbx, rax
a_1278cc:
    mov qword ptr [r12], rdi
a_1278d0:
    lea r14d, [rax + 1]
a_1278d4:
    mov r13d, eax
a_1278d7:
    shr r14d, 1
a_1278da:
    call qword ptr [rip + d_18a698]
a_1278e0:
    mov r8, rax
a_1278e3:
    mov eax, ebx
a_1278e5:
    and eax, 1
a_1278e8:
    .byte 0x74
    .byte (a_1278f4 - . - 1) & 0xff
a_1278ea:
    movzx edx, byte ptr [rbp]
a_1278ee:
    mov dl, byte ptr [rsp + rdx]
a_1278f1:
    mov byte ptr [r8], dl
a_1278f4:
    mov ecx, eax
a_1278f6:
    cmp eax, r13d
a_1278f9:
    .byte 0x73
    .byte (a_127920 - . - 1) & 0xff
a_1278fb:
    mov edx, eax
a_1278fd:
    lea edi, [rax + 1]
a_127900:
    movzx edx, byte ptr [rbp + rdx]
a_127905:
    mov esi, ecx
a_127907:
    movzx edi, byte ptr [rbp + rdi]
a_12790c:
    add eax, 2
a_12790f:
    inc ecx
a_127911:
    mov dl, byte ptr [rsp + rdx]
a_127914:
    shl edx, 4
a_127917:
    or dl, byte ptr [rsp + rdi]
a_12791a:
    mov byte ptr [r8 + rsi], dl
a_12791e:
    .byte 0xeb
    .byte (a_1278f6 - . - 1) & 0xff
a_127920:
    mov qword ptr [r12], r14
a_127924:
    add rsp, 0x100
a_12792b:
    pop rbx
a_12792c:
    mov rax, r8
a_12792f:
    pop rbp
a_127930:
    pop r12
a_127932:
    pop r13
a_127934:
    pop r14
a_127936:
    ret
