/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_12483c, "ax"
    .globl f_option_menu_factory_sce_ctor
f_option_menu_factory_sce_ctor:
a_12483c:
    endbr64
a_124840:
    push r14
a_124842:
    push r13
a_124844:
    push r12
a_124846:
    push rbp
a_124847:
    sub rsp, 0x18
a_12484b:
    mov r12, rdi
a_12484e:
    mov rdi, qword ptr [rip + d_18a9c0]
a_124855:
    lea rdx, [rip + d_188226]
a_12485c:
    lea rsi, [rip + d_1854b3]
a_124863:
    call a_11e562
a_124868:
    lea rsi, [rip + d_187d69]
a_12486f:
    mov rdi, r12
a_124872:
    mov rbp, rax
a_124875:
    call a_138095
a_12487a:
    cmp byte ptr [rip + d_18aa81], 0
a_124881:
    .byte 0x0f, 0x84
    .long a_12494b - . - 4
a_124887:
    mov rdi, rax
a_12488a:
    mov r13, rax
a_12488d:
    call a_123136
a_124892:
    test al, al
a_124894:
    .byte 0x0f, 0x84
    .long a_12494b - . - 4
a_12489a:
    mov rdi, qword ptr [rip + d_18a9c0]
a_1248a1:
    mov ecx, 1
a_1248a6:
    lea rdx, [rip + d_18860b]
a_1248ad:
    mov rsi, rbp
a_1248b0:
    call a_11e7be
a_1248b5:
    test rax, rax
a_1248b8:
    .byte 0x75
    .byte (a_12490c - . - 1) & 0xff
a_1248ba:
    lea rdi, [rip + d_188618]
a_1248c1:
    xor eax, eax
a_1248c3:
    mov qword ptr [rip + d_18aab0], r13
a_1248ca:
    call a_11e5a2
a_1248cf:
    lea rdi, [rip + d_188652]
a_1248d6:
    mov qword ptr [rsp + 8], rax
a_1248db:
    xor eax, eax
a_1248dd:
    call a_11e5a2
a_1248e2:
    mov rdi, qword ptr [rip + d_18a9c0]
a_1248e9:
    mov ecx, 5
a_1248ee:
    lea rdx, [rip + d_187039]
a_1248f5:
    mov rsi, rbp
a_1248f8:
    mov r14, rax
a_1248fb:
    call a_11e7be
a_124900:
    mov r8, qword ptr [rsp + 8]
a_124905:
    test rax, rax
a_124908:
    .byte 0x75
    .byte (a_124926 - . - 1) & 0xff
a_12490a:
    .byte 0xeb
    .byte (a_12494b - . - 1) & 0xff
a_12490c:
    test r12, r12
a_12490f:
    .byte 0x74
    .byte (a_12491b - . - 1) & 0xff
a_124911:
    mov rsi, r13
a_124914:
    mov rdi, r12
a_124917:
    call rax
a_124919:
    .byte 0xeb
    .byte (a_124920 - . - 1) & 0xff
a_12491b:
    mov rdi, r13
a_12491e:
    call rax
a_124920:
    test al, al
a_124922:
    .byte 0x75
    .byte (a_12494b - . - 1) & 0xff
a_124924:
    .byte 0xeb
    .byte (a_1248ba - . - 1) & 0xff
a_124926:
    test r12, r12
a_124929:
    .byte 0x74
    .byte (a_12493f - . - 1) & 0xff
a_12492b:
    mov r9, r8
a_12492e:
    xor ecx, ecx
a_124930:
    mov r8, r13
a_124933:
    xor edx, edx
a_124935:
    mov rsi, r14
a_124938:
    mov rdi, r12
a_12493b:
    call rax
a_12493d:
    .byte 0xeb
    .byte (a_12494b - . - 1) & 0xff
a_12493f:
    mov rcx, r13
a_124942:
    xor edx, edx
a_124944:
    xor esi, esi
a_124946:
    mov rdi, r14
a_124949:
    call rax
a_12494b:
    mov rax, qword ptr [rip + d_18ab60]
a_124952:
    mov rdi, r12
a_124955:
    call qword ptr [rax + 8]
a_124958:
    test r12, r12
a_12495b:
    mov r13, rax
a_12495e:
    .byte 0x75
    .byte (a_124964 - . - 1) & 0xff
a_124960:
    xor eax, eax
a_124962:
    .byte 0xeb
    .byte (a_1249af - . - 1) & 0xff
a_124964:
    mov rax, qword ptr [r12]
a_124968:
    test rax, rax
a_12496b:
    .byte 0x74
    .byte (a_124960 - . - 1) & 0xff
a_12496d:
    mov rdi, qword ptr [rax]
a_124970:
    test rdi, rdi
a_124973:
    .byte 0x74
    .byte (a_124960 - . - 1) & 0xff
a_124975:
    lea rsi, [rip + d_18866d]
a_12497c:
    call qword ptr [rip + d_18a4a0]
a_124982:
    test rax, rax
a_124985:
    mov rdi, rax
a_124988:
    .byte 0x74
    .byte (a_124960 - . - 1) & 0xff
a_12498a:
    call qword ptr [rip + d_18a490]
a_124990:
    test rax, rax
a_124993:
    mov rsi, rax
a_124996:
    .byte 0x74
    .byte (a_124960 - . - 1) & 0xff
a_124998:
    mov rdi, qword ptr [rip + d_18a9d0]
a_12499f:
    call qword ptr [rip + d_18a4c8]
a_1249a5:
    test rax, rax
a_1249a8:
    .byte 0x74
    .byte (a_124960 - . - 1) & 0xff
a_1249aa:
    mov rdi, r12
a_1249ad:
    call rax
a_1249af:
    cmp byte ptr [rip + d_18aaa5], 1
a_1249b6:
    .byte 0x75
    .byte (a_1249ee - . - 1) & 0xff
a_1249b8:
    test al, al
a_1249ba:
    .byte 0x75
    .byte (a_1249ee - . - 1) & 0xff
a_1249bc:
    mov rdi, qword ptr [rip + d_18a9c0]
a_1249c3:
    lea rcx, [rip + d_188685]
a_1249ca:
    mov rdx, r12
a_1249cd:
    mov rsi, rbp
a_1249d0:
    call a_138f8a
a_1249d5:
    mov rdi, qword ptr [rip + d_18a9c0]
a_1249dc:
    lea rcx, [rip + d_188694]
a_1249e3:
    mov rdx, r12
a_1249e6:
    mov rsi, rbp
a_1249e9:
    call a_138f8a
a_1249ee:
    add rsp, 0x18
a_1249f2:
    mov rax, r13
a_1249f5:
    pop rbp
a_1249f6:
    pop r12
a_1249f8:
    pop r13
a_1249fa:
    pop r14
a_1249fc:
    ret
