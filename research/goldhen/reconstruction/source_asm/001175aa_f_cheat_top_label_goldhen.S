/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1175aa, "ax"
    .globl f_cheat_top_label_goldhen
f_cheat_top_label_goldhen:
    .globl a_1175aa
a_1175aa:
    endbr64
a_1175ae:
    push r15
a_1175b0:
    push r14
a_1175b2:
    push r13
a_1175b4:
    push r12
a_1175b6:
    push rbp
a_1175b7:
    push rbx
a_1175b8:
    sub rsp, 0x418
a_1175bf:
    mov rcx, qword ptr [rsp + 0x460]
a_1175c7:
    test rcx, rcx
a_1175ca:
    .byte 0x0f, 0x84
    .long a_117849 - . - 4
a_1175d0:
    movzx edx, byte ptr [rip + d_18a2a1]
a_1175d7:
    mov r13, rdi
a_1175da:
    mov r8, qword ptr [rsp + 0x450]
a_1175e2:
    lea rbp, [rip + d_189d48]
a_1175e9:
    mov r9, qword ptr [rsp + 0x458]
a_1175f1:
    lea r12, [rsp + 0x210]
a_1175f9:
    movzx ebx, byte ptr [rip + d_18a2a0]
a_117600:
    cmp dl, 1
a_117603:
    mov r10, qword ptr [rip + d_18a668]
a_11760a:
    .byte 0x76
    .byte (a_117639 - . - 1) & 0xff
a_11760c:
    imul rax, rbx, 0xa0
a_117613:
    push rdi
a_117614:
    push rdx
a_117615:
    lea edx, [rbx + 1]
a_117618:
    push rdx
a_117619:
    mov esi, 0x200
a_11761e:
    lea rdx, [rip + d_1851ef]
a_117625:
    mov rdi, r12
a_117628:
    lea rax, [rbp + rax + 0x5c]
a_11762d:
    push rax
a_11762e:
    xor eax, eax
a_117630:
    call r10
a_117633:
    add rsp, 0x20
a_117637:
    .byte 0xeb
    .byte (a_117675 - . - 1) & 0xff
a_117639:
    .byte 0x75
    .byte (a_117661 - . - 1) & 0xff
a_11763b:
    imul rax, rbx, 0xa0
a_117642:
    mov esi, 0x200
a_117647:
    mov rdi, r12
a_11764a:
    push rdx
a_11764b:
    lea rdx, [rip + d_18520c]
a_117652:
    lea rax, [rbp + rax + 0x5c]
a_117657:
    push rax
a_117658:
    xor eax, eax
a_11765a:
    call r10
a_11765d:
    pop rcx
a_11765e:
    pop rsi
a_11765f:
    .byte 0xeb
    .byte (a_117675 - . - 1) & 0xff
a_117661:
    lea rdx, [rip + d_18521d]
a_117668:
    mov esi, 0x200
a_11766d:
    mov rdi, r12
a_117670:
    xor eax, eax
a_117672:
    call r10
a_117675:
    mov rcx, qword ptr [rsp + 0x468]
a_11767d:
    lea r14, [rsp + 0x10]
a_117682:
    lea rdx, [rip + d_185229]
a_117689:
    mov esi, 0x100
a_11768e:
    mov rdi, r14
a_117691:
    xor eax, eax
a_117693:
    movsxd rbx, ebx
a_117696:
    call qword ptr [rip + d_18a668]
a_11769c:
    mov edx, 0x1e
a_1176a1:
    mov rsi, r12
a_1176a4:
    lea rdi, [rip + d_185232]
a_1176ab:
    call a_1276ce
a_1176b0:
    mov rdi, rax
a_1176b3:
    call a_127450
a_1176b8:
    imul rax, rbx, 0xa0
a_1176bf:
    mov rax, qword ptr [rbp + rax + 0xe0]
a_1176c7:
    test rax, rax
a_1176ca:
    .byte 0x0f, 0x84
    .long a_117768 - . - 4
a_1176d0:
    mov r12, qword ptr [rax]
a_1176d3:
    lea r15, [rip + d_188e82]
a_1176da:
    test r12, r12
a_1176dd:
    .byte 0x0f, 0x84
    .long a_117783 - . - 4
a_1176e3:
    lea rdi, [r12 + 0x10]
a_1176e8:
    call a_115356
a_1176ed:
    mov rcx, qword ptr [r12 + 0x20]
a_1176f2:
    mov r8, r14
a_1176f5:
    mov rsi, qword ptr [r12 + 0x18]
a_1176fa:
    mov rdx, r15
a_1176fd:
    mov rdi, qword ptr [r12 + 0x10]
a_117702:
    call a_126eec
a_117707:
    mov rdi, rax
a_11770a:
    call a_127450
a_11770f:
    mov rsi, qword ptr [r12 + 0x10]
a_117714:
    mov edi, 0x30
a_117719:
    mov qword ptr [rsp + 8], rsi
a_11771e:
    call a_11c085
a_117723:
    mov rsi, qword ptr [rsp + 8]
a_117728:
    mov dword ptr [rax], 0
a_11772e:
    mov rdi, qword ptr [rip + d_18a948]
a_117735:
    mov byte ptr [rax + 0x10], 1
a_117739:
    mov rdx, rax
a_11773c:
    lea rax, [rip + d_11793f]
a_117743:
    mov qword ptr [rdx + 0x18], rax
a_117747:
    lea rax, [rip + d_11785b]
a_11774e:
    mov qword ptr [rdx + 0x20], 0
a_117756:
    mov qword ptr [rdx + 0x28], rax
a_11775a:
    call a_11bd1f
a_11775f:
    mov r12, qword ptr [r12]
a_117763:
    .byte 0xe9
    .long a_1176da - . - 4
a_117768:
    lea rdi, [rip + d_18526c]
a_11776f:
    lea rsi, [rip + d_185242]
a_117776:
    call a_126ffe
a_11777b:
    mov rdi, rax
a_11777e:
    call a_127450
a_117783:
    imul rbx, rbx, 0xa0
a_11778a:
    mov rax, qword ptr [rbp + rbx + 0xe8]
a_117792:
    test rax, rax
a_117795:
    .byte 0x0f, 0x84
    .long a_117828 - . - 4
a_11779b:
    mov rbp, qword ptr [rax]
a_11779e:
    xor ebx, ebx
a_1177a0:
    mov rcx, qword ptr [rbp + 0x10]
a_1177a4:
    test rcx, rcx
a_1177a7:
    .byte 0x74
    .byte (a_1177c7 - . - 1) & 0xff
a_1177a9:
    lea rdi, [rsp + 0x110]
a_1177b1:
    lea rdx, [rip + d_18528c]
a_1177b8:
    mov esi, 0x100
a_1177bd:
    xor eax, eax
a_1177bf:
    call qword ptr [rip + d_18a668]
a_1177c5:
    mov ebx, eax
a_1177c7:
    mov rbp, qword ptr [rbp]
a_1177cb:
    lea r12, [rip + d_185299]
a_1177d2:
    test rbp, rbp
a_1177d5:
    .byte 0x74
    .byte (a_117808 - . - 1) & 0xff
a_1177d7:
    mov rcx, qword ptr [rbp + 0x10]
a_1177db:
    test rcx, rcx
a_1177de:
    .byte 0x74
    .byte (a_117802 - . - 1) & 0xff
a_1177e0:
    mov esi, 0x100
a_1177e5:
    movsxd rax, ebx
a_1177e8:
    sub esi, ebx
a_1177ea:
    lea rdi, [rsp + rax + 0x110]
a_1177f2:
    movsxd rsi, esi
a_1177f5:
    mov rdx, r12
a_1177f8:
    xor eax, eax
a_1177fa:
    call qword ptr [rip + d_18a668]
a_117800:
    add ebx, eax
a_117802:
    mov rbp, qword ptr [rbp]
a_117806:
    .byte 0xeb
    .byte (a_1177d2 - . - 1) & 0xff
a_117808:
    test ebx, ebx
a_11780a:
    .byte 0x7e
    .byte (a_117828 - . - 1) & 0xff
a_11780c:
    lea rdi, [rip + d_18529e]
a_117813:
    lea rsi, [rsp + 0x110]
a_11781b:
    call a_126e42
a_117820:
    mov rdi, rax
a_117823:
    call a_127450
a_117828:
    cmp byte ptr [rsp + 0x9a9], 1
a_117830:
    .byte 0x76
    .byte (a_117849 - . - 1) & 0xff
a_117832:
    cmp byte ptr [rsp + 0x9aa], 0
a_11783a:
    .byte 0x75
    .byte (a_117849 - . - 1) & 0xff
a_11783c:
    mov esi, 1
a_117841:
    mov rdi, r13
a_117844:
    call a_1174cc
a_117849:
    add rsp, 0x418
a_117850:
    pop rbx
a_117851:
    pop rbp
a_117852:
    pop r12
a_117854:
    pop r13
a_117856:
    pop r14
a_117858:
    pop r15
a_11785a:
    ret
