/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_115594, "ax"
    .globl f_off
f_off:
    .globl a_115594
a_115594:
    endbr64
a_115598:
    push r15
a_11559a:
    push r14
a_11559c:
    push r13
a_11559e:
    push r12
a_1155a0:
    push rbp
a_1155a1:
    push rbx
a_1155a2:
    sub rsp, 0x128
a_1155a9:
    cmp qword ptr [rip + d_189d88], 0x400000
a_1155b4:
    mov dword ptr [rsp + 0x18], edx
a_1155b8:
    mov byte ptr [rsp + 0xf], sil
a_1155bd:
    setne r12b
a_1155c1:
    test rdi, rdi
a_1155c4:
    sete al
a_1155c7:
    or r12b, al
a_1155ca:
    .byte 0x74
    .byte (a_1155d4 - . - 1) & 0xff
a_1155cc:
    mov r12b, 1
a_1155cf:
    .byte 0xe9
    .long a_115738 - . - 4
a_1155d4:
    movzx eax, byte ptr [rip + d_18a2a0]
a_1155db:
    lea r15, [rip + d_189d48]
a_1155e2:
    mov byte ptr [rsp + 0xd], al
a_1155e6:
    imul rax, rax, 0xa0
a_1155ed:
    mov rax, qword ptr [r15 + rax + 0xe0]
a_1155f5:
    test rax, rax
a_1155f8:
    .byte 0x74
    .byte (a_1155cc - . - 1) & 0xff
a_1155fa:
    mov r13, qword ptr [rax]
a_1155fd:
    mov byte ptr [rsp + 0xe], 0
a_115602:
    mov rbp, rdi
a_115605:
    mov ebx, esi
a_115607:
    test r13, r13
a_11560a:
    .byte 0x74
    .byte (a_1155cc - . - 1) & 0xff
a_11560c:
    mov rdi, qword ptr [r13 + 0x10]
a_115610:
    mov rsi, rbp
a_115613:
    call qword ptr [rip + d_18a638]
a_115619:
    test eax, eax
a_11561b:
    mov r8d, eax
a_11561e:
    .byte 0x74
    .byte (a_11562a - . - 1) & 0xff
a_115620:
    mov r13, qword ptr [r13]
a_115624:
    inc byte ptr [rsp + 0xe]
a_115628:
    .byte 0xeb
    .byte (a_115607 - . - 1) & 0xff
a_11562a:
    mov rax, qword ptr [r13 + 0x30]
a_11562e:
    test rax, rax
a_115631:
    .byte 0x74
    .byte (a_1155cc - . - 1) & 0xff
a_115633:
    mov rdx, qword ptr [rax + 8]
a_115637:
    test bl, bl
a_115639:
    cmovne rdx, qword ptr [rax]
a_11563d:
    movzx r14d, bl
a_115641:
    test rdx, rdx
a_115644:
    .byte 0x75
    .byte (a_11564d - . - 1) & 0xff
a_115646:
    test r8d, r8d
a_115649:
    .byte 0x75
    .byte (a_1155cc - . - 1) & 0xff
a_11564b:
    .byte 0xeb
    .byte (a_1156a2 - . - 1) & 0xff
a_11564d:
    cmp qword ptr [rdx + 0x18], 0
a_115652:
    .byte 0x74
    .byte (a_115646 - . - 1) & 0xff
a_115654:
    mov dword ptr [rsp + 0x1c], r8d
a_115659:
    sub rsp, 0x40
a_11565d:
    mov qword ptr [rsp + 0x50], rdx
a_115662:
    mov rdi, rsp
a_115665:
    lea rsi, [rdx + 0x10]
a_115669:
    mov ecx, 0xe
a_11566e:
    .byte 0xf3, 0xa5
a_115670:
    mov esi, r14d
a_115673:
    mov rdi, rbp
a_115676:
    call a_114cda
a_11567b:
    mov rdx, qword ptr [rsp + 0x50]
a_115680:
    add rsp, 0x40
a_115684:
    mov r8d, dword ptr [rsp + 0x1c]
a_115689:
    cmp eax, 1
a_11568c:
    mov rax, qword ptr [rdx]
a_11568f:
    sbb r8d, -1
a_115693:
    cmp byte ptr [rsp + 0xf], 0
a_115698:
    cmove rax, qword ptr [rdx + 8]
a_11569d:
    mov rdx, rax
a_1156a0:
    .byte 0xeb
    .byte (a_115641 - . - 1) & 0xff
a_1156a2:
    movzx edi, byte ptr [rsp + 0xe]
a_1156a7:
    mov esi, r14d
a_1156aa:
    call a_114e0a
a_1156af:
    test bl, bl
a_1156b1:
    mov al, byte ptr [rip + d_18a2a2]
a_1156b7:
    .byte 0x74
    .byte (a_1156bd - . - 1) & 0xff
a_1156b9:
    inc eax
a_1156bb:
    .byte 0xeb
    .byte (a_1156c3 - . - 1) & 0xff
a_1156bd:
    test al, al
a_1156bf:
    .byte 0x74
    .byte (a_1156c9 - . - 1) & 0xff
a_1156c1:
    dec eax
a_1156c3:
    mov byte ptr [rip + d_18a2a2], al
a_1156c9:
    test bl, bl
a_1156cb:
    mov rcx, qword ptr [r13 + 0x18]
a_1156cf:
    lea rax, [rip + d_18503c]
a_1156d6:
    lea r13, [rsp + 0x20]
a_1156db:
    lea r8, [rip + d_185037]
a_1156e2:
    cmove r8, rax
a_1156e6:
    lea rdx, [rip + d_185042]
a_1156ed:
    mov esi, 0x100
a_1156f2:
    mov rdi, r13
a_1156f5:
    xor eax, eax
a_1156f7:
    call qword ptr [rip + d_18a668]
a_1156fd:
    mov rsi, r13
a_115700:
    mov edi, 4
a_115705:
    call a_11b1fb
a_11570a:
    mov al, byte ptr [rip + d_18aa64]
a_115710:
    xor eax, 1
a_115713:
    or al, byte ptr [rsp + 0x18]
a_115717:
    .byte 0x75
    .byte (a_115738 - . - 1) & 0xff
a_115719:
    movzx eax, byte ptr [rsp + 0xd]
a_11571e:
    mov edx, r14d
a_115721:
    mov rsi, rbp
a_115724:
    xor r12d, r12d
a_115727:
    imul rax, rax, 0xa0
a_11572e:
    lea rdi, [r15 + rax + 0x5c]
a_115733:
    call a_1154e0
a_115738:
    add rsp, 0x128
a_11573f:
    mov eax, r12d
a_115742:
    pop rbx
a_115743:
    pop rbp
a_115744:
    pop r12
a_115746:
    pop r13
a_115748:
    pop r14
a_11574a:
    pop r15
a_11574c:
    ret
