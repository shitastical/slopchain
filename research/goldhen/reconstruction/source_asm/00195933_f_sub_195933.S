/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_195933, "ax"
    .globl f_sub_195933
f_sub_195933:
    .globl a_195933
a_195933:
    endbr64
a_195937:
    test rdi, rdi
a_19593a:
    .byte 0x74
    .byte (a_1959b5 - . - 1) & 0xff
a_19593c:
    test rsi, rsi
a_19593f:
    push r14
a_195941:
    push r13
a_195943:
    push r12
a_195945:
    push rbp
a_195946:
    push rbx
a_195947:
    mov rbx, rsi
a_19594a:
    .byte 0x75
    .byte (a_195950 - . - 1) & 0xff
a_19594c:
    xor eax, eax
a_19594e:
    .byte 0xeb
    .byte (a_1959ac - . - 1) & 0xff
a_195950:
    test rdx, rdx
a_195953:
    mov r13, rdx
a_195956:
    .byte 0x74
    .byte (a_19594c - . - 1) & 0xff
a_195958:
    test rcx, rcx
a_19595b:
    mov r14, rcx
a_19595e:
    .byte 0x74
    .byte (a_19594c - . - 1) & 0xff
a_195960:
    mov r12, rdi
a_195963:
    call qword ptr [rip + 0x11db]
a_195969:
    mov rdi, r13
a_19596c:
    mov rbp, rax
a_19596f:
    call qword ptr [rip + 0x11cf]
a_195975:
    add rax, rbp
a_195978:
    cmp rbx, rax
a_19597b:
    .byte 0x76
    .byte (a_19594c - . - 1) & 0xff
a_19597d:
    dec rbx
a_195980:
    lea rdx, [r12 + rbp]
a_195984:
    sub rbx, rbp
a_195987:
    cmp rbx, r14
a_19598a:
    cmova rbx, r14
a_19598e:
    xor eax, eax
a_195990:
    cmp rbx, rax
a_195993:
    .byte 0x74
    .byte (a_1959a2 - . - 1) & 0xff
a_195995:
    mov cl, byte ptr [r13 + rax]
a_19599a:
    mov byte ptr [rdx + rax], cl
a_19599d:
    inc rax
a_1959a0:
    .byte 0xeb
    .byte (a_195990 - . - 1) & 0xff
a_1959a2:
    lea rax, [rbp + rbx]
a_1959a7:
    mov byte ptr [r12 + rax], 0
a_1959ac:
    pop rbx
a_1959ad:
    pop rbp
a_1959ae:
    pop r12
a_1959b0:
    pop r13
a_1959b2:
    pop r14
a_1959b4:
    ret
a_1959b5:
    xor eax, eax
a_1959b7:
    ret
