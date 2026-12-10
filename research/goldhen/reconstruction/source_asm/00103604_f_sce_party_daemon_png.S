/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_103604, "ax"
    .globl f_sce_party_daemon_png
f_sce_party_daemon_png:
    .globl a_103604
a_103604:
    endbr64
a_103608:
    push r15
a_10360a:
    push r14
a_10360c:
    push r13
a_10360e:
    push r12
a_103610:
    push rbp
a_103611:
    push rbx
a_103612:
    sub rsp, 0xc8
a_103619:
    test rcx, rcx
a_10361c:
    mov rbx, rdx
a_10361f:
    mov qword ptr [rsp + 0x10], rsi
a_103624:
    mov r12, rdi
a_103627:
    mov rdx, rcx
a_10362a:
    .byte 0x75
    .byte (a_10363b - . - 1) & 0xff
a_10362c:
    lea rdi, [rip + d_19aea2]
a_103633:
    call a_103965
a_103638:
    mov rdx, rax
a_10363b:
    mov rbp, qword ptr [rdx + 0x10]
a_10363f:
    xor eax, eax
a_103641:
    lea rdi, [rsp + 0x44]
a_103646:
    mov ecx, 7
a_10364b:
    xor esi, esi
a_10364d:
    .byte 0xf3, 0xab
a_10364f:
    lea rdi, [rsp + 0x60]
a_103654:
    mov ecx, 8
a_103659:
    .byte 0xf3, 0xab
a_10365b:
    mov rdi, rbp
a_10365e:
    mov qword ptr [rsp + 0x38], 0
a_103667:
    call a_113dbd
a_10366c:
    xor edx, edx
a_10366e:
    xor esi, esi
a_103670:
    mov rdi, r12
a_103673:
    mov rcx, rbp
a_103676:
    call a_105922
a_10367b:
    lea r15, [rsp + 0x60]
a_103680:
    test eax, eax
a_103682:
    mov r12d, eax
a_103685:
    .byte 0x0f, 0x88
    .long a_103872 - . - 4
a_10368b:
    mov rcx, rbp
a_10368e:
    mov edx, 0x1c
a_103693:
    lea rsi, [rsp + 0x44]
a_103698:
    mov edi, eax
a_10369a:
    call a_10586a
a_10369f:
    cmp dword ptr [rsp + 0x44], 0x544e437f
a_1036a7:
    .byte 0x74
    .byte (a_1036b2 - . - 1) & 0xff
a_1036a9:
    or r15d, 0xffffffff
a_1036ad:
    .byte 0xe9
    .long a_10387c - . - 4
a_1036b2:
    movbe eax, dword ptr [rsp + 0x54]
a_1036b8:
    mov rcx, rbp
a_1036bb:
    movbe esi, dword ptr [rsp + 0x5c]
a_1036c1:
    xor edx, edx
a_1036c3:
    mov edi, r12d
a_1036c6:
    xor r14d, r14d
a_1036c9:
    xor r13d, r13d
a_1036cc:
    mov eax, eax
a_1036ce:
    mov esi, esi
a_1036d0:
    mov qword ptr [rsp + 8], rax
a_1036d5:
    call a_105c09
a_1036da:
    xor r11d, r11d
a_1036dd:
    xor r8d, r8d
a_1036e0:
    xor r10d, r10d
a_1036e3:
    cmp r11, qword ptr [rsp + 8]
a_1036e8:
    .byte 0x73
    .byte (a_10375e - . - 1) & 0xff
a_1036ea:
    mov rcx, rbp
a_1036ed:
    mov edx, 0x20
a_1036f2:
    mov rsi, r15
a_1036f5:
    mov edi, r12d
a_1036f8:
    mov qword ptr [rsp + 0x28], r11
a_1036fd:
    mov qword ptr [rsp + 0x20], r8
a_103702:
    mov qword ptr [rsp + 0x18], r10
a_103707:
    call a_10586a
a_10370c:
    movbe eax, dword ptr [rsp + 0x60]
a_103712:
    mov r11, qword ptr [rsp + 0x28]
a_103717:
    cmp eax, 0x1000
a_10371c:
    .byte 0x74
    .byte (a_103745 - . - 1) & 0xff
a_10371e:
    cmp eax, 0x1200
a_103723:
    mov r10, qword ptr [rsp + 0x18]
a_103728:
    mov r8, qword ptr [rsp + 0x20]
a_10372d:
    .byte 0x75
    .byte (a_103759 - . - 1) & 0xff
a_10372f:
    movbe r13d, dword ptr [rsp + 0x70]
a_103736:
    movbe r14d, dword ptr [rsp + 0x74]
a_10373d:
    mov r13d, r13d
a_103740:
    mov r14d, r14d
a_103743:
    .byte 0xeb
    .byte (a_103759 - . - 1) & 0xff
a_103745:
    movbe r10d, dword ptr [rsp + 0x70]
a_10374c:
    movbe r9d, dword ptr [rsp + 0x74]
a_103753:
    mov r10d, r10d
a_103756:
    mov r8d, r9d
a_103759:
    inc r11
a_10375c:
    .byte 0xeb
    .byte (a_1036e3 - . - 1) & 0xff
a_10375e:
    test r10, r10
a_103761:
    .byte 0x74
    .byte (a_103768 - . - 1) & 0xff
a_103763:
    test r8, r8
a_103766:
    .byte 0x75
    .byte (a_103772 - . - 1) & 0xff
a_103768:
    cmp qword ptr [rsp + 0x10], 0
a_10376e:
    .byte 0x75
    .byte (a_1037bd - . - 1) & 0xff
a_103770:
    .byte 0xeb
    .byte (a_1037cd - . - 1) & 0xff
a_103772:
    lea rdx, [rsp + 0x38]
a_103777:
    mov rcx, r10
a_10377a:
    mov esi, r12d
a_10377d:
    mov rdi, rbp
a_103780:
    mov qword ptr [rsp + 8], r8
a_103785:
    call a_1033f2
a_10378a:
    mov r8, qword ptr [rsp + 8]
a_10378f:
    test eax, eax
a_103791:
    mov r15d, eax
a_103794:
    .byte 0x75
    .byte (a_1037a9 - . - 1) & 0xff
a_103796:
    mov rdi, qword ptr [rsp + 0x38]
a_10379b:
    mov rdx, rbx
a_10379e:
    mov rsi, r8
a_1037a1:
    call a_103460
a_1037a6:
    mov r15d, eax
a_1037a9:
    mov rdi, qword ptr [rsp + 0x38]
a_1037ae:
    call a_113eb1
a_1037b3:
    test r15d, r15d
a_1037b6:
    .byte 0x74
    .byte (a_103768 - . - 1) & 0xff
a_1037b8:
    .byte 0xe9
    .long a_10387c - . - 4
a_1037bd:
    mov rdi, qword ptr [rsp + 0x10]
a_1037c2:
    call qword ptr [rip + 0x99188]
a_1037c8:
    test rbx, rbx
a_1037cb:
    .byte 0x75
    .byte (a_1037d5 - . - 1) & 0xff
a_1037cd:
    xor r15d, r15d
a_1037d0:
    .byte 0xe9
    .long a_10387c - . - 4
a_1037d5:
    test rax, rax
a_1037d8:
    .byte 0x74
    .byte (a_1037cd - . - 1) & 0xff
a_1037da:
    mov rdi, rbx
a_1037dd:
    call qword ptr [rip + 0x9916d]
a_1037e3:
    test rax, rax
a_1037e6:
    .byte 0x74
    .byte (a_1037cd - . - 1) & 0xff
a_1037e8:
    test r13, r13
a_1037eb:
    .byte 0x74
    .byte (a_1037cd - . - 1) & 0xff
a_1037ed:
    test r14, r14
a_1037f0:
    .byte 0x74
    .byte (a_1037cd - . - 1) & 0xff
a_1037f2:
    lea rax, [rsp + 0x80]
a_1037fa:
    mov rcx, qword ptr [rsp + 0x10]
a_1037ff:
    mov rdi, rax
a_103802:
    mov qword ptr [rsp + 8], rax
a_103807:
    mov r8, rbx
a_10380a:
    lea rdx, [rip + d_19aeb1]
a_103811:
    mov esi, 0x40
a_103816:
    xor eax, eax
a_103818:
    call qword ptr [rip + 0x9906a]
a_10381e:
    mov rdx, qword ptr [rsp + 8]
a_103823:
    mov r8, r14
a_103826:
    mov rcx, r13
a_103829:
    mov esi, r12d
a_10382c:
    mov rdi, rbp
a_10382f:
    call a_10333b
a_103834:
    mov rsi, qword ptr [rsp + 8]
a_103839:
    mov rcx, r14
a_10383c:
    mov r15d, eax
a_10383f:
    mov r8d, eax
a_103842:
    mov rdx, r13
a_103845:
    xor eax, eax
a_103847:
    lea rdi, [rip + d_19aebb]
a_10384e:
    call qword ptr [rip + 0x9913c]
a_103854:
    test r15d, r15d
a_103857:
    .byte 0x75
    .byte (a_10387c - . - 1) & 0xff
a_103859:
    mov rsi, qword ptr [rsp + 8]
a_10385e:
    lea rdi, [rbx + 0xd4]
a_103865:
    mov edx, 0x40
a_10386a:
    call qword ptr [rip + 0x99020]
a_103870:
    .byte 0xeb
    .byte (a_10387c - . - 1) & 0xff
a_103872:
    cmp eax, -1
a_103875:
    .byte 0x74
    .byte (a_10388a - . - 1) & 0xff
a_103877:
    .byte 0xe9
    .long a_1036a9 - . - 4
a_10387c:
    mov edi, r12d
a_10387f:
    mov rsi, rbp
a_103882:
    call a_10597e
a_103887:
    mov r12d, r15d
a_10388a:
    add rsp, 0xc8
a_103891:
    mov eax, r12d
a_103894:
    pop rbx
a_103895:
    pop rbp
a_103896:
    pop r12
a_103898:
    pop r13
a_10389a:
    pop r14
a_10389c:
    pop r15
a_10389e:
    ret
