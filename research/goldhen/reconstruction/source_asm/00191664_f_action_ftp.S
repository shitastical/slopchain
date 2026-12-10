/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_191664, "ax"
    .globl f_action_ftp
f_action_ftp:
a_191664:
    endbr64
a_191668:
    push rbp
a_191669:
    mov rbp, rsp
a_19166c:
    push r15
a_19166e:
    push r14
a_191670:
    push r13
a_191672:
    push r12
a_191674:
    push rbx
a_191675:
    sub rsp, 0x808
a_19167c:
    mov r9, qword ptr [rdi + 0x538]
a_191683:
    lea rbx, [rip + 0x2822]
a_19168a:
    mov r12, rdi
a_19168d:
    test r9, r9
a_191690:
    mov r10, qword ptr [rbx]
a_191693:
    .byte 0x0f, 0x84
    .long a_191784 - . - 4
a_191699:
    cmp byte ptr [r9], 0x2f
a_19169d:
    .byte 0x0f, 0x84
    .long a_191724 - . - 4
a_1916a3:
    cmp byte ptr [rdi + 0x541], 0
a_1916aa:
    lea rax, [rip + d_19305a]
a_1916b1:
    lea r8, [rip + d_19320d]
a_1916b8:
    lea r13, [rbp - 0x830]
a_1916bf:
    lea rcx, [rdi + 0x540]
a_1916c6:
    lea rdx, [rip + d_1931f3]
a_1916cd:
    mov esi, 0x400
a_1916d2:
    cmovne r8, rax
a_1916d6:
    mov rdi, r13
a_1916d9:
    xor eax, eax
a_1916db:
    call r10
a_1916de:
    test eax, eax
a_1916e0:
    .byte 0x78
    .byte (a_1916eb - . - 1) & 0xff
a_1916e2:
    inc eax
a_1916e4:
    cmp eax, 0x400
a_1916e9:
    .byte 0x77
    .byte (a_191744 - . - 1) & 0xff
a_1916eb:
    mov eax, dword ptr [rip + d_193d58]
a_1916f1:
    test eax, eax
a_1916f3:
    .byte 0x0f, 0x85
    .long a_1917ac - . - 4
a_1916f9:
    cmp byte ptr [r12 + 0xd48], 0
a_191702:
    mov rsi, r13
a_191705:
    mov rdi, r12
a_191708:
    .byte 0x0f, 0x84
    .long a_191794 - . - 4
a_19170e:
    call a_1909a4
a_191713:
    lea rsp, [rbp - 0x28]
a_191717:
    pop rbx
a_191718:
    pop r12
a_19171a:
    pop r13
a_19171c:
    pop r14
a_19171e:
    pop r15
a_191720:
    pop rbp
a_191721:
    ret
    .byte 0x66, 0x90
a_191724:
    lea r13, [rbp - 0x830]
a_19172b:
    mov rcx, r9
a_19172e:
    lea rdx, [rip + d_193273]
a_191735:
    mov esi, 0x400
a_19173a:
    mov rdi, r13
a_19173d:
    xor eax, eax
a_19173f:
    call r10
a_191742:
    .byte 0xeb
    .byte (a_1916de - . - 1) & 0xff
a_191744:
    lea rax, [rip + 0x27f1]
a_19174b:
    lea r13, [rip + d_1933e4]
a_191752:
    mov rbx, qword ptr [rax]
a_191755:
    lea rax, [rip + 0x2900]
a_19175c:
    mov rdi, r13
a_19175f:
    call qword ptr [rax]
a_191761:
    mov edi, dword ptr [r12 + 8]
a_191766:
    mov rsi, r13
a_191769:
    mov rdx, rax
a_19176c:
    mov ecx, 0x20000
a_191771:
    call rbx
a_191773:
    lea rsp, [rbp - 0x28]
a_191777:
    pop rbx
a_191778:
    pop r12
a_19177a:
    pop r13
a_19177c:
    pop r14
a_19177e:
    pop r15
a_191780:
    pop rbp
a_191781:
    ret
    .byte 0x66, 0x90
a_191784:
    lea rcx, [rdi + 0x540]
a_19178b:
    lea r13, [rbp - 0x830]
a_191792:
    .byte 0xeb
    .byte (a_19172e - . - 1) & 0xff
a_191794:
    call a_19137c
a_191799:
    lea rsp, [rbp - 0x28]
a_19179d:
    pop rbx
a_19179e:
    pop r12
a_1917a0:
    pop r13
a_1917a2:
    pop r14
a_1917a4:
    pop r15
a_1917a6:
    pop rbp
a_1917a7:
    ret
    .byte 0x0f, 0x1f, 0x40, 0x00
a_1917ac:
    mov rdi, r13
a_1917af:
    call a_18c194
a_1917b4:
    test eax, eax
a_1917b6:
    .byte 0x0f, 0x84
    .long a_1916f9 - . - 4
a_1917bc:
    mov rdi, r13
a_1917bf:
    call a_18c20c
a_1917c4:
    test eax, eax
a_1917c6:
    .byte 0x0f, 0x84
    .long a_1916f9 - . - 4
a_1917cc:
    mov r14, rsp
a_1917cf:
    cmp rsp, r14
a_1917d2:
    .byte 0x74
    .byte (a_1917e9 - . - 1) & 0xff
a_1917d4:
    sub rsp, 0x1000
a_1917db:
    or qword ptr [rsp + 0xff8], 0
a_1917e4:
    cmp rsp, r14
a_1917e7:
    .byte 0x75
    .byte (a_1917d4 - . - 1) & 0xff
a_1917e9:
    sub rsp, 0x400
a_1917f0:
    or qword ptr [rsp + 0x3f8], 0
a_1917f9:
    mov ecx, dword ptr [r12 + 8]
a_1917fe:
    xor eax, eax
a_191800:
    mov r8d, 1
a_191806:
    lea rdx, [rip + d_193804]
a_19180d:
    mov esi, 0x400
a_191812:
    mov rdi, rsp
a_191815:
    call qword ptr [rbx]
a_191817:
    mov r15, rsp
a_19181a:
    test eax, eax
a_19181c:
    .byte 0x0f, 0x88
    .long a_1918a4 - . - 4
a_191822:
    cmp eax, 0x3ff
a_191827:
    .byte 0x7f
    .byte (a_1918a4 - . - 1) & 0xff
a_191829:
    lea rbx, [rip + d_19329e]
a_191830:
    .byte 0xeb
    .byte (a_19185a - . - 1) & 0xff
    .byte 0x66, 0x90
a_191834:
    lea rax, [rip + 0x2821]
a_19183b:
    mov rdi, r15
a_19183e:
    call qword ptr [rax]
a_191840:
    inc rax
a_191843:
    cmp rax, 0x3ff
a_191849:
    .byte 0x77
    .byte (a_191866 - . - 1) & 0xff
a_19184b:
    lea rax, [rip + 0x26da]
a_191852:
    mov rsi, rbx
a_191855:
    mov rdi, r15
a_191858:
    call qword ptr [rax]
a_19185a:
    mov rdi, r15
a_19185d:
    call a_18c904
a_191862:
    test eax, eax
a_191864:
    .byte 0x75
    .byte (a_191834 - . - 1) & 0xff
a_191866:
    xor edx, edx
a_191868:
    mov rsi, r15
a_19186b:
    mov rdi, r13
a_19186e:
    lea r13, [rbp - 0x430]
a_191875:
    call a_18c714
a_19187a:
    lea rax, [rip + 0x260b]
a_191881:
    mov rsi, r15
a_191884:
    mov rdi, r13
a_191887:
    call qword ptr [rax]
a_191889:
    mov rdi, r12
a_19188c:
    mov rsp, r14
a_19188f:
    mov rsi, r13
a_191892:
    call a_1909a4
a_191897:
    mov rdi, r13
a_19189a:
    call a_18c854
a_19189f:
    .byte 0xe9
    .long a_191713 - . - 4
a_1918a4:
    lea rax, [rip + 0x2691]
a_1918ab:
    lea r13, [rip + d_1934e4]
a_1918b2:
    mov rsp, r14
a_1918b5:
    mov rbx, qword ptr [rax]
a_1918b8:
    .byte 0xe9
    .long a_191755 - . - 4
