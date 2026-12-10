/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1046d5, "ax"
    .globl f_libkernel_sprx_web_1046d5
f_libkernel_sprx_web_1046d5:
    .globl a_1046d5
a_1046d5:
    endbr64
a_1046d9:
    push r15
a_1046db:
    push r14
a_1046dd:
    push r13
a_1046df:
    push r12
a_1046e1:
    push rbp
a_1046e2:
    push rbx
a_1046e3:
    sub rsp, 0x218
a_1046ea:
    mov eax, dword ptr [rip + d_18be20]
a_1046f0:
    mov qword ptr [rsp + 8], rsi
a_1046f5:
    mov byte ptr [rsp + 4], dl
a_1046f9:
    xor ecx, ecx
a_1046fb:
    lea rsi, [rsp + 0x20]
a_104700:
    mov qword ptr [rsp + 0x20], 0
a_104709:
    lea r12d, [rax + 0x3fff]
a_104710:
    mov qword ptr [rsp + 0x28], 0
a_104719:
    and r12d, 0xffffc000
a_104720:
    mov qword ptr [rsp + 0x30], 0
a_104729:
    movsxd r12, r12d
a_10472c:
    mov qword ptr [rsp + 0x38], 0
a_104735:
    mov rdx, r12
a_104738:
    mov byte ptr [rsp + 0x1f], 0
a_10473d:
    mov qword ptr [rsp + 0x40], 0
a_104746:
    mov rbp, rdi
a_104749:
    call a_103d45
a_10474e:
    test eax, eax
a_104750:
    .byte 0x0f, 0x85
    .long a_10493a - . - 4
a_104756:
    xor ecx, ecx
a_104758:
    lea rsi, [rsp + 0x28]
a_10475d:
    mov edx, 0x80000
a_104762:
    mov rdi, rbp
a_104765:
    call a_103d45
a_10476a:
    mov rbx, qword ptr [rsp + 0x20]
a_10476f:
    test eax, eax
a_104771:
    .byte 0x0f, 0x85
    .long a_10493a - . - 4
a_104777:
    movsxd rdx, dword ptr [rip + d_18be20]
a_10477e:
    lea r14, [rsp + 0x30]
a_104783:
    mov r8, r14
a_104786:
    lea rcx, [rip + d_18bc08]
a_10478d:
    mov rsi, rbx
a_104790:
    mov rdi, rbp
a_104793:
    call a_103d36
a_104798:
    test eax, eax
a_10479a:
    .byte 0x0f, 0x85
    .long a_10493a - . - 4
a_1047a0:
    mov rax, qword ptr [rbp + 0x340]
a_1047a7:
    mov r13, qword ptr [rax]
a_1047aa:
    xor eax, eax
a_1047ac:
    call a_113620
a_1047b1:
    lea rdi, [rsp + 0x48]
a_1047b6:
    movzx esi, ax
a_1047b9:
    call a_105ffe
a_1047be:
    test r13, r13
a_1047c1:
    .byte 0x0f, 0x84
    .long a_10484b - . - 4
a_1047c7:
    mov rdi, qword ptr [r13 + 8]
a_1047cb:
    call a_105f0c
a_1047d0:
    mov edx, 0x12
a_1047d5:
    lea rsi, [rip + d_19aefb]
a_1047dc:
    mov r15, rax
a_1047df:
    mov rdi, rax
a_1047e2:
    call qword ptr [rip + 0x98178]
a_1047e8:
    test eax, eax
a_1047ea:
    .byte 0x75
    .byte (a_1047f5 - . - 1) & 0xff
a_1047ec:
    mov eax, dword ptr [rsp + 0x1d8]
a_1047f3:
    .byte 0xeb
    .byte (a_104815 - . - 1) & 0xff
a_1047f5:
    mov edx, 0x12
a_1047fa:
    lea rsi, [rip + d_19af0e]
a_104801:
    mov rdi, r15
a_104804:
    call qword ptr [rip + 0x98156]
a_10480a:
    test eax, eax
a_10480c:
    .byte 0x75
    .byte (a_104820 - . - 1) & 0xff
a_10480e:
    mov eax, dword ptr [rsp + 0x1d4]
a_104815:
    add rax, qword ptr [r13 + 0x30]
a_104819:
    mov qword ptr [rsp + 0x38], rax
a_10481e:
    .byte 0xeb
    .byte (a_10484b - . - 1) & 0xff
a_104820:
    mov edx, 0xe
a_104825:
    lea rsi, [rip + d_19af21]
a_10482c:
    mov rdi, r15
a_10482f:
    call qword ptr [rip + 0x9812b]
a_104835:
    test eax, eax
a_104837:
    .byte 0x75
    .byte (a_104842 - . - 1) & 0xff
a_104839:
    mov eax, dword ptr [rsp + 0x1d0]
a_104840:
    .byte 0xeb
    .byte (a_104815 - . - 1) & 0xff
a_104842:
    mov r13, qword ptr [r13]
a_104846:
    .byte 0xe9
    .long a_1047be - . - 4
a_10484b:
    cmp qword ptr [rsp + 0x38], 0
a_104851:
    .byte 0x0f, 0x84
    .long a_10493a - . - 4
a_104857:
    lea rcx, [rsp + 8]
a_10485c:
    lea rsi, [rbx + 0x15]
a_104860:
    mov r8, r14
a_104863:
    mov edx, 8
a_104868:
    mov rdi, rbp
a_10486b:
    call a_103d36
a_104870:
    test eax, eax
a_104872:
    .byte 0x0f, 0x85
    .long a_10493a - . - 4
a_104878:
    lea rcx, [rsp + 0x38]
a_10487d:
    lea rsi, [rbx + 0xc]
a_104881:
    mov r8, r14
a_104884:
    mov edx, 8
a_104889:
    mov rdi, rbp
a_10488c:
    call a_103d36
a_104891:
    test eax, eax
a_104893:
    .byte 0x0f, 0x85
    .long a_10493a - . - 4
a_104899:
    cmp byte ptr [rsp + 4], 1
a_10489e:
    .byte 0x74
    .byte (a_1048dd - . - 1) & 0xff
a_1048a0:
    mov rdx, qword ptr [rip + d_18bc0c]
a_1048a7:
    push rax
a_1048a8:
    mov rdi, qword ptr [rbp + 0x10]
a_1048ac:
    push 0
a_1048ae:
    push 0
a_1048b0:
    push 0
a_1048b2:
    push 0
a_1048b4:
    push 0
a_1048b6:
    mov r8, qword ptr [rsp + 0x58]
a_1048bb:
    add rdx, rbx
a_1048be:
    xor ecx, ecx
a_1048c0:
    xor esi, esi
a_1048c2:
    mov r9d, 0x80000
a_1048c8:
    call qword ptr [rip + 0x98072]
a_1048ce:
    add rsp, 0x30
a_1048d2:
    test eax, eax
a_1048d4:
    lea r13, [rsp + 0x1f]
a_1048d9:
    .byte 0x74
    .byte (a_10491a - . - 1) & 0xff
a_1048db:
    .byte 0xeb
    .byte (a_10493a - . - 1) & 0xff
a_1048dd:
    lea rcx, [rsp + 4]
a_1048e2:
    lea rsi, [rbx + 0x81]
a_1048e9:
    mov r8, r14
a_1048ec:
    mov edx, 1
a_1048f1:
    mov rdi, rbp
a_1048f4:
    call a_103d36
a_1048f9:
    test eax, eax
a_1048fb:
    .byte 0x74
    .byte (a_1048a0 - . - 1) & 0xff
a_1048fd:
    .byte 0xeb
    .byte (a_10493a - . - 1) & 0xff
a_1048ff:
    lea rsi, [rbx + 0x14]
a_104903:
    mov r8, r14
a_104906:
    mov rcx, r13
a_104909:
    mov edx, 1
a_10490e:
    mov rdi, rbp
a_104911:
    call a_103d2a
a_104916:
    test eax, eax
a_104918:
    .byte 0x75
    .byte (a_10493a - . - 1) & 0xff
a_10491a:
    cmp byte ptr [rsp + 0x1f], 0
a_10491f:
    .byte 0x74
    .byte (a_1048ff - . - 1) & 0xff
a_104921:
    lea rcx, [rsp + 0x40]
a_104926:
    lea rsi, [rbx + 0x1d]
a_10492a:
    mov r8, r14
a_10492d:
    mov edx, 8
a_104932:
    mov rdi, rbp
a_104935:
    call a_103d2a
a_10493a:
    mov rsi, qword ptr [rsp + 0x20]
a_10493f:
    test rsi, rsi
a_104942:
    .byte 0x74
    .byte (a_10494f - . - 1) & 0xff
a_104944:
    mov rdx, r12
a_104947:
    mov rdi, rbp
a_10494a:
    call a_103e16
a_10494f:
    mov rsi, qword ptr [rsp + 0x28]
a_104954:
    test rsi, rsi
a_104957:
    .byte 0x74
    .byte (a_104966 - . - 1) & 0xff
a_104959:
    mov edx, 0x80000
a_10495e:
    mov rdi, rbp
a_104961:
    call a_103e16
a_104966:
    mov eax, dword ptr [rsp + 0x40]
a_10496a:
    add rsp, 0x218
a_104971:
    pop rbx
a_104972:
    pop rbp
a_104973:
    pop r12
a_104975:
    pop r13
a_104977:
    pop r14
a_104979:
    pop r15
a_10497b:
    ret
