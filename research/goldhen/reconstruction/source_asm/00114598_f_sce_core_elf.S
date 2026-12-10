/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_114598, "ax"
    .globl f_sce_core_elf
f_sce_core_elf:
a_114598:
    endbr64
a_11459c:
    push r12
a_11459e:
    push rbp
a_11459f:
    push rbx
a_1145a0:
    or r12d, 0xffffffff
a_1145a4:
    sub rsp, 0x30
a_1145a8:
    call qword ptr [rip + d_18a6b8]
a_1145ae:
    test eax, eax
a_1145b0:
    .byte 0x0f, 0x88
    .long a_11467f - . - 4
a_1145b6:
    lea rdi, [rip + d_184f9c]
a_1145bd:
    mov ebp, eax
a_1145bf:
    call a_114504
a_1145c4:
    test eax, eax
a_1145c6:
    .byte 0x0f, 0x8e
    .long a_114677 - . - 4
a_1145cc:
    cdqe
a_1145ce:
    mov qword ptr [rsp + 0x20], 0
a_1145d7:
    mov qword ptr [rsp + 0x10], rax
a_1145dc:
    movabs rax, 0x200000010001fffb
a_1145e6:
    mov qword ptr [rsp + 0x18], rax
a_1145eb:
    lea r12, [rsp + 0x10]
a_1145f0:
    mov qword ptr [rsp + 0x28], 0
a_1145f9:
    xor r9d, r9d
a_1145fc:
    xor r8d, r8d
a_1145ff:
    xor ecx, ecx
a_114601:
    mov edx, 1
a_114606:
    mov rsi, r12
a_114609:
    mov edi, ebp
a_11460b:
    call qword ptr [rip + d_18a6b0]
a_114611:
    test eax, eax
a_114613:
    .byte 0x79
    .byte (a_114623 - . - 1) & 0xff
a_114615:
    mov edi, ebp
a_114617:
    or r12d, 0xffffffff
a_11461b:
    call qword ptr [rip + d_18a8a0]
a_114621:
    .byte 0xeb
    .byte (a_11467f - . - 1) & 0xff
a_114623:
    mov qword ptr [rsp], 5
a_11462b:
    mov rbx, rsp
a_11462e:
    mov qword ptr [rsp + 8], 0
a_114637:
    call qword ptr [rip + d_18a7a0]
a_11463d:
    xor edx, edx
a_11463f:
    xor esi, esi
a_114641:
    mov r9, rbx
a_114644:
    mov r8d, 1
a_11464a:
    mov rcx, r12
a_11464d:
    mov edi, ebp
a_11464f:
    call qword ptr [rip + d_18a6b0]
a_114655:
    test eax, eax
a_114657:
    .byte 0x78
    .byte (a_114673 - . - 1) & 0xff
a_114659:
    .byte 0x75
    .byte (a_114665 - . - 1) & 0xff
a_11465b:
    xor edi, edi
a_11465d:
    call qword ptr [rip + d_18a898]
a_114663:
    .byte 0xeb
    .byte (a_114637 - . - 1) & 0xff
a_114665:
    test byte ptr [rsp + 0x1f], 0x20
a_11466a:
    .byte 0x74
    .byte (a_114637 - . - 1) & 0xff
a_11466c:
    mov r12d, dword ptr [rsp + 0x10]
a_114671:
    .byte 0xeb
    .byte (a_114677 - . - 1) & 0xff
a_114673:
    or r12d, 0xffffffff
a_114677:
    mov edi, ebp
a_114679:
    call qword ptr [rip + d_18a8a0]
a_11467f:
    add rsp, 0x30
a_114683:
    mov eax, r12d
a_114686:
    pop rbx
a_114687:
    pop rbp
a_114688:
    pop r12
a_11468a:
    ret
