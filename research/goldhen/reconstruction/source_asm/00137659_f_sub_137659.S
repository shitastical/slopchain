/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_137659, "ax"
    .globl f_sub_137659
f_sub_137659:
a_137659:
    endbr64
a_13765d:
    push r15
a_13765f:
    push r14
a_137661:
    mov r15d, ecx
a_137664:
    push r13
a_137666:
    mov r14, rdi
a_137669:
    push r12
a_13766b:
    mov r13, rsi
a_13766e:
    push rbp
a_13766f:
    mov esi, 0x4e078
a_137674:
    push rbx
a_137675:
    mov rbp, r8
a_137678:
    push r9
a_13767a:
    mov ebx, edx
a_13767c:
    mov edi, 1
a_137681:
    call qword ptr [rip + d_18a688]
a_137687:
    test rax, rax
a_13768a:
    mov r12, rax
a_13768d:
    .byte 0x75
    .byte (a_13769b - . - 1) & 0xff
a_13768f:
    mov dword ptr [rbp], 0xffffffeb
a_137696:
    .byte 0xe9
    .long a_137730 - . - 4
a_13769b:
    test ebx, ebx
a_13769d:
    .byte 0x78
    .byte (a_1376ab - . - 1) & 0xff
a_13769f:
    mov eax, ebx
a_1376a1:
    and eax, 0xf
a_1376a4:
    cmp eax, 0xa
a_1376a7:
    .byte 0x7e
    .byte (a_1376b0 - . - 1) & 0xff
a_1376a9:
    .byte 0xeb
    .byte (a_137707 - . - 1) & 0xff
a_1376ab:
    mov ebx, 6
a_1376b0:
    test r14, r14
a_1376b3:
    mov dword ptr [r12 + 0x70], ebx
a_1376b8:
    .byte 0x74
    .byte (a_1376e0 - . - 1) & 0xff
a_1376ba:
    test r13, r13
a_1376bd:
    .byte 0x74
    .byte (a_1376e0 - . - 1) & 0xff
a_1376bf:
    cmp r15b, 0x72
a_1376c3:
    mov eax, 0xfffffffc
a_1376c8:
    .byte 0x75
    .byte (a_137721 - . - 1) & 0xff
a_1376ca:
    xor ecx, ecx
a_1376cc:
    mov rdx, r13
a_1376cf:
    mov rsi, r14
a_1376d2:
    mov rdi, r12
a_1376d5:
    call a_130a72
a_1376da:
    test eax, eax
a_1376dc:
    .byte 0x75
    .byte (a_1376fe - . - 1) & 0xff
a_1376de:
    .byte 0xeb
    .byte (a_13770e - . - 1) & 0xff
a_1376e0:
    or r13, r14
a_1376e3:
    .byte 0x75
    .byte (a_137715 - . - 1) & 0xff
a_1376e5:
    cmp r15b, 0x77
a_1376e9:
    .byte 0x75
    .byte (a_137715 - . - 1) & 0xff
a_1376eb:
    xor esi, esi
a_1376ed:
    mov edx, 0x400
a_1376f2:
    mov rdi, r12
a_1376f5:
    call a_131aff
a_1376fa:
    test eax, eax
a_1376fc:
    .byte 0x74
    .byte (a_13771c - . - 1) & 0xff
a_1376fe:
    mov dword ptr [rbp], 0
a_137705:
    .byte 0xeb
    .byte (a_137730 - . - 1) & 0xff
a_137707:
    mov eax, 0xfffffffb
a_13770c:
    .byte 0xeb
    .byte (a_137721 - . - 1) & 0xff
a_13770e:
    mov eax, 0xffffffe2
a_137713:
    .byte 0xeb
    .byte (a_137721 - . - 1) & 0xff
a_137715:
    mov eax, 0xfffffffc
a_13771a:
    .byte 0xeb
    .byte (a_137721 - . - 1) & 0xff
a_13771c:
    mov eax, 0xffffffe1
a_137721:
    mov dword ptr [rbp], eax
a_137724:
    mov rdi, r12
a_137727:
    call qword ptr [rip + d_18a690]
a_13772d:
    xor r12d, r12d
a_137730:
    pop rdx
a_137731:
    mov rax, r12
a_137734:
    pop rbx
a_137735:
    pop rbp
a_137736:
    pop r12
a_137738:
    pop r13
a_13773a:
    pop r14
a_13773c:
    pop r15
a_13773e:
    ret
