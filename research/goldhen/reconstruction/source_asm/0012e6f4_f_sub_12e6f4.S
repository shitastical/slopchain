/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_12e6f4, "ax"
    .globl f_sub_12e6f4
f_sub_12e6f4:
a_12e6f4:
    endbr64
a_12e6f8:
    push r13
a_12e6fa:
    push r12
a_12e6fc:
    push rbp
a_12e6fd:
    push rbx
a_12e6fe:
    sub rsp, 0x38
a_12e702:
    mov rbx, rdx
a_12e705:
    lea r13, [rsp + 0x10]
a_12e70a:
    mov dword ptr [rsp + 0xc], ecx
a_12e70e:
    mov rbp, rdi
a_12e711:
    mov r12, rsi
a_12e714:
    mov edx, 0x20
a_12e719:
    xor esi, esi
a_12e71b:
    mov rdi, r13
a_12e71e:
    call qword ptr [rip + d_18a650]
a_12e724:
    test rbx, rbx
a_12e727:
    mov r8d, dword ptr [rsp + 0xc]
a_12e72c:
    .byte 0x75
    .byte (a_12e732 - . - 1) & 0xff
a_12e72e:
    xor eax, eax
a_12e730:
    .byte 0xeb
    .byte (a_12e767 - . - 1) & 0xff
a_12e732:
    mov qword ptr [rbx], 0
a_12e739:
    mov rcx, r13
a_12e73c:
    lea rdx, [rip - 0x2efc]
a_12e743:
    mov rsi, r12
a_12e746:
    mov rdi, rbp
a_12e749:
    mov dword ptr [rsp + 0x28], 1
a_12e751:
    call a_12e654
a_12e756:
    test eax, eax
a_12e758:
    .byte 0x74
    .byte (a_12e72e - . - 1) & 0xff
a_12e75a:
    mov rax, qword ptr [rsp + 0x10]
a_12e75f:
    mov qword ptr [rbx], rax
a_12e762:
    mov rax, qword ptr [rsp + 0x20]
a_12e767:
    add rsp, 0x38
a_12e76b:
    pop rbx
a_12e76c:
    pop rbp
a_12e76d:
    pop r12
a_12e76f:
    pop r13
a_12e771:
    ret
