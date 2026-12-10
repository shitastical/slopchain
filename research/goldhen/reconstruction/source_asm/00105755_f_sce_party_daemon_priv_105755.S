/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_105755, "ax"
    .globl f_sce_party_daemon_priv_105755
f_sce_party_daemon_priv_105755:
    .globl a_105755
a_105755:
    endbr64
a_105759:
    push r14
a_10575b:
    push r13
a_10575d:
    push r12
a_10575f:
    push rbp
a_105760:
    push rbx
a_105761:
    mov r12, rsi
a_105764:
    sub rsp, 0x20
a_105768:
    test rdi, rdi
a_10576b:
    mov r13, rdx
a_10576e:
    mov rbp, rdi
a_105771:
    .byte 0x75
    .byte (a_105782 - . - 1) & 0xff
a_105773:
    lea rdi, [rip + d_19aea2]
a_10577a:
    call a_103965
a_10577f:
    mov rbp, rax
a_105782:
    mov rsi, rbp
a_105785:
    lea rcx, [rsp + 0x10]
a_10578a:
    mov rdx, rsp
a_10578d:
    lea rdi, [rip + d_19af7e]
a_105794:
    mov qword ptr [rsp], 0
a_10579c:
    mov qword ptr [rsp + 8], 0
a_1057a5:
    mov qword ptr [rsp + 0x10], 0
a_1057ae:
    mov qword ptr [rsp + 0x18], 0
a_1057b7:
    call a_105567
a_1057bc:
    lea rcx, [rsp + 0x18]
a_1057c1:
    lea rdx, [rsp + 8]
a_1057c6:
    mov rsi, rbp
a_1057c9:
    lea rdi, [rip + d_19af98]
a_1057d0:
    call a_105567
a_1057d5:
    mov rbx, qword ptr [rsp + 0x10]
a_1057da:
    mov r14, qword ptr [rsp + 0x18]
a_1057df:
    lea rbp, [rbx + r14]
a_1057e3:
    mov edi, ebp
a_1057e5:
    shl edi, 4
a_1057e8:
    call a_113e99
a_1057ed:
    xor ecx, ecx
a_1057ef:
    mov rdx, rax
a_1057f2:
    xor eax, eax
a_1057f4:
    cmp rbx, rcx
a_1057f7:
    .byte 0x74
    .byte (a_105818 - . - 1) & 0xff
a_1057f9:
    mov rsi, qword ptr [rsp]
a_1057fd:
    inc rcx
a_105800:
    mov rdi, qword ptr [rsi + rax]
a_105804:
    mov qword ptr [rdx + rax], rdi
a_105808:
    mov rsi, qword ptr [rsi + rax + 8]
a_10580d:
    mov qword ptr [rdx + rax + 8], rsi
a_105812:
    add rax, 0x10
a_105816:
    .byte 0xeb
    .byte (a_1057f4 - . - 1) & 0xff
a_105818:
    shl rbx, 4
a_10581c:
    xor ecx, ecx
a_10581e:
    lea rax, [rdx + rbx]
a_105822:
    cmp r14, rcx
a_105825:
    .byte 0x74
    .byte (a_10584b - . - 1) & 0xff
a_105827:
    mov rsi, rcx
a_10582a:
    add rax, 0x10
a_10582e:
    shl rsi, 4
a_105832:
    add rsi, qword ptr [rsp + 8]
a_105837:
    inc rcx
a_10583a:
    mov rdi, qword ptr [rsi]
a_10583d:
    mov qword ptr [rax - 0x10], rdi
a_105841:
    mov rsi, qword ptr [rsi + 8]
a_105845:
    mov qword ptr [rax - 8], rsi
a_105849:
    .byte 0xeb
    .byte (a_105822 - . - 1) & 0xff
a_10584b:
    test r13, r13
a_10584e:
    .byte 0x74
    .byte (a_105854 - . - 1) & 0xff
a_105850:
    mov qword ptr [r13], rbp
a_105854:
    test r12, r12
a_105857:
    .byte 0x74
    .byte (a_10585d - . - 1) & 0xff
a_105859:
    mov qword ptr [r12], rdx
a_10585d:
    add rsp, 0x20
a_105861:
    pop rbx
a_105862:
    pop rbp
a_105863:
    pop r12
a_105865:
    pop r13
a_105867:
    pop r14
a_105869:
    ret
