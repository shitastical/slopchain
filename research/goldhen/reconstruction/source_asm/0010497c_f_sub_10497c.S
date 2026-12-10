/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_10497c, "ax"
    .globl f_sub_10497c
f_sub_10497c:
    .globl a_10497c
a_10497c:
    endbr64
a_104980:
    push r15
a_104982:
    push r14
a_104984:
    push r13
a_104986:
    lea r13, [rdx + 0x83fff]
a_10498d:
    push r12
a_10498f:
    push rbp
a_104990:
    sub rsp, 0x10
a_104994:
    and r13, 0xffffffffffffc000
a_10499b:
    mov qword ptr [rsp + 8], rcx
a_1049a0:
    mov r14, rsi
a_1049a3:
    xor ecx, ecx
a_1049a5:
    mov r12, rdx
a_1049a8:
    lea rsi, [rsp + 8]
a_1049ad:
    mov rdx, r13
a_1049b0:
    mov qword ptr [rsp], r8
a_1049b4:
    mov rbp, rdi
a_1049b7:
    call a_103d45
a_1049bc:
    mov r8, qword ptr [rsp]
a_1049c0:
    test eax, eax
a_1049c2:
    .byte 0x74
    .byte (a_1049cb - . - 1) & 0xff
a_1049c4:
    mov eax, 1
a_1049c9:
    .byte 0xeb
    .byte (a_104a15 - . - 1) & 0xff
a_1049cb:
    test r8, r8
a_1049ce:
    mov r15, qword ptr [rsp + 8]
a_1049d3:
    .byte 0x74
    .byte (a_1049e8 - . - 1) & 0xff
a_1049d5:
    mov ecx, 7
a_1049da:
    mov rdx, r13
a_1049dd:
    mov rsi, r15
a_1049e0:
    mov rdi, rbp
a_1049e3:
    call a_103b13
a_1049e8:
    xor r8d, r8d
a_1049eb:
    mov rcx, r14
a_1049ee:
    mov rdx, r12
a_1049f1:
    mov rsi, r15
a_1049f4:
    mov rdi, rbp
a_1049f7:
    call a_103d36
a_1049fc:
    test eax, eax
a_1049fe:
    .byte 0x75
    .byte (a_1049c4 - . - 1) & 0xff
a_104a00:
    xor edx, edx
a_104a02:
    mov rsi, r15
a_104a05:
    mov rdi, rbp
a_104a08:
    call a_103ee0
a_104a0d:
    test eax, eax
a_104a0f:
    setne al
a_104a12:
    movzx eax, al
a_104a15:
    add rsp, 0x10
a_104a19:
    pop rbp
a_104a1a:
    pop r12
a_104a1c:
    pop r13
a_104a1e:
    pop r14
a_104a20:
    pop r15
a_104a22:
    ret
