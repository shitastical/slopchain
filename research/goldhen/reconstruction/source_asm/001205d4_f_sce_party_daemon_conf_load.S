/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1205d4, "ax"
    .globl f_sce_party_daemon_conf_load
f_sce_party_daemon_conf_load:
    .globl a_1205d4
a_1205d4:
    push r12
a_1205d6:
    push rbp
a_1205d7:
    sub rsp, 0x308
a_1205de:
    mov rbp, rdi
a_1205e1:
    mov r12d, esi
a_1205e4:
    mov rsi, rdi
a_1205e7:
    lea rdi, [rip + d_1877bc]
a_1205ee:
    call a_1205ba
a_1205f3:
    cmp eax, -1
a_1205f6:
    .byte 0x75
    .byte (a_12061b - . - 1) & 0xff
a_1205f8:
    mov rsi, rbp
a_1205fb:
    lea rdi, [rip + d_1877cb]
a_120602:
    call a_1205ba
a_120607:
    cmp eax, -1
a_12060a:
    .byte 0x75
    .byte (a_12061b - . - 1) & 0xff
a_12060c:
    mov rsi, rbp
a_12060f:
    lea rdi, [rip + d_1877d9]
a_120616:
    call a_1205ba
a_12061b:
    test eax, eax
a_12061d:
    .byte 0x74
    .byte (a_12064c - . - 1) & 0xff
a_12061f:
    cmp eax, 2
a_120622:
    mov r8, qword ptr [rip + d_18a668]
a_120629:
    lea r12, [rsp + 0x100]
a_120631:
    .byte 0x75
    .byte (a_120662 - . - 1) & 0xff
a_120633:
    mov esi, 0x100
a_120638:
    lea rdx, [rip + d_18780d]
a_12063f:
    mov rdi, r12
a_120642:
    xor eax, eax
a_120644:
    call r8
a_120647:
    mov rsi, r12
a_12064a:
    .byte 0xeb
    .byte (a_120691 - . - 1) & 0xff
a_12064c:
    test r12b, r12b
a_12064f:
    lea rbp, [rsp + 0x100]
a_120657:
    lea rdx, [rip + d_1877ef]
a_12065e:
    .byte 0x75
    .byte (a_12067e - . - 1) & 0xff
a_120660:
    .byte 0xeb
    .byte (a_12069b - . - 1) & 0xff
a_120662:
    mov ecx, eax
a_120664:
    lea rdx, [rip + d_187838]
a_12066b:
    mov esi, 0x200
a_120670:
    mov rdi, r12
a_120673:
    xor eax, eax
a_120675:
    mov rbp, rsp
a_120678:
    call r8
a_12067b:
    mov rdx, r12
a_12067e:
    mov esi, 0x100
a_120683:
    mov rdi, rbp
a_120686:
    xor eax, eax
a_120688:
    call qword ptr [rip + d_18a668]
a_12068e:
    mov rsi, rbp
a_120691:
    mov edi, 4
a_120696:
    call a_11b1fb
a_12069b:
    add rsp, 0x308
a_1206a2:
    pop rbp
a_1206a3:
    pop r12
a_1206a5:
    ret
