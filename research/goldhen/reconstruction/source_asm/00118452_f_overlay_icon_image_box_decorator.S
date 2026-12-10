/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_118452, "ax"
    .globl f_overlay_icon_image_box_decorator
f_overlay_icon_image_box_decorator:
    .globl a_118452
a_118452:
    endbr64
a_118456:
    test rdi, rdi
a_118459:
    .byte 0x0f, 0x84
    .long a_1188e8 - . - 4
a_11845f:
    cmp dword ptr [rip + d_18a2a8], 0
a_118466:
    .byte 0x0f, 0x8e
    .long a_1188e8 - . - 4
a_11846c:
    push r15
a_11846e:
    push r14
a_118470:
    push r13
a_118472:
    push r12
a_118474:
    push rbp
a_118475:
    push rbx
a_118476:
    sub rsp, 0x18
a_11847a:
    lea rsi, [rip + d_18532d]
a_118481:
    mov qword ptr [rsp + 8], rdi
a_118486:
    call a_13850a
a_11848b:
    mov rdi, qword ptr [rsp + 8]
a_118490:
    lea rsi, [rip + d_18533c]
a_118497:
    mov qword ptr [rsp], rax
a_11849b:
    call a_13850a
a_1184a0:
    lea rsi, [rip + d_18534d]
a_1184a7:
    mov rdi, rax
a_1184aa:
    call a_13850a
a_1184af:
    lea rsi, [rip + d_187d69]
a_1184b6:
    mov rdi, rax
a_1184b9:
    mov rbp, rax
a_1184bc:
    call a_138095
a_1184c1:
    mov rdi, rbp
a_1184c4:
    lea rsi, [rip + d_18535b]
a_1184cb:
    mov r14, rax
a_1184ce:
    call a_138251
a_1184d3:
    mov rdi, r14
a_1184d6:
    mov ebx, eax
a_1184d8:
    call qword ptr [rip + d_18a3f8]
a_1184de:
    test rax, rax
a_1184e1:
    mov rbp, rax
a_1184e4:
    .byte 0x0f, 0x84
    .long a_1188d9 - . - 4
a_1184ea:
    test bl, bl
a_1184ec:
    .byte 0x0f, 0x85
    .long a_1188d9 - . - 4
a_1184f2:
    mov rdi, qword ptr [rsp]
a_1184f6:
    lea r13, [rip + d_185570]
a_1184fd:
    mov rsi, r13
a_118500:
    call a_1382a9
a_118505:
    mov rsi, qword ptr [rip + d_18a958]
a_11850c:
    lea rdx, [rip + d_18883e]
a_118513:
    mov rdi, qword ptr [rip + d_18a9b0]
a_11851a:
    vmovss dword ptr [rsp + 8], xmm0
a_118520:
    call a_11e562
a_118525:
    mov rdi, rax
a_118528:
    call a_11e56c
a_11852d:
    mov r12, rax
a_118530:
    mov rdi, rax
a_118533:
    call qword ptr [rip + d_18a420]
a_118539:
    mov rdi, r14
a_11853c:
    call qword ptr [rip + d_18a3f8]
a_118542:
    lea rsi, [rip + d_185364]
a_118549:
    lea rdi, [rip + d_184fc0]
a_118550:
    mov rdx, rax
a_118553:
    xor eax, eax
a_118555:
    call a_11e5a2
a_11855a:
    lea r9, [rip + d_185d39]
a_118561:
    mov rdi, r12
a_118564:
    mov rsi, r9
a_118567:
    mov rdx, rax
a_11856a:
    call a_138534
a_11856f:
    vmovss xmm0, dword ptr [rsp + 8]
a_118575:
    mov rsi, r13
a_118578:
    mov rdi, r12
a_11857b:
    call a_1385c9
a_118580:
    vmovss xmm0, dword ptr [rip + d_1854cc]
a_118588:
    lea rsi, [rip + d_18669f]
a_11858f:
    mov rdi, r12
a_118592:
    call a_1385c9
a_118597:
    vxorps xmm2, xmm2, xmm2
a_11859b:
    vmovss xmm3, dword ptr [rip + d_1854d0]
a_1185a3:
    vmovss xmm1, xmm2, xmm2
a_1185a7:
    vmovss xmm0, xmm2, xmm2
a_1185ab:
    call a_1264a2
a_1185b0:
    lea rsi, [rip + d_1853da]
a_1185b7:
    mov rdi, r12
a_1185ba:
    mov rdx, rax
a_1185bd:
    call a_138305
a_1185c2:
    mov rsi, qword ptr [rip + d_18a958]
a_1185c9:
    lea rdx, [rip + d_1853ea]
a_1185d0:
    mov rdi, qword ptr [rip + d_18a9b0]
a_1185d7:
    call a_11e562
a_1185dc:
    mov rdi, rax
a_1185df:
    mov r13, rax
a_1185e2:
    call a_11e56c
a_1185e7:
    mov rdi, qword ptr [rip + d_18a9b0]
a_1185ee:
    mov r8d, 0x32
a_1185f4:
    lea rcx, [rip + d_1853f1]
a_1185fb:
    mov r15, rax
a_1185fe:
    mov rdx, rax
a_118601:
    mov rsi, r13
a_118604:
    call a_13835e
a_118609:
    vxorps xmm0, xmm0, xmm0
a_11860d:
    lea rsi, [rip + d_1853f7]
a_118614:
    mov rdi, r15
a_118617:
    call a_1385c9
a_11861c:
    vxorps xmm0, xmm0, xmm0
a_118620:
    lea rsi, [rip + d_1853fc]
a_118627:
    mov rdi, r15
a_11862a:
    call a_1385c9
a_11862f:
    vxorps xmm0, xmm0, xmm0
a_118633:
    lea rsi, [rip + d_185a30]
a_11863a:
    mov rdi, r15
a_11863d:
    call a_1385c9
a_118642:
    mov rdx, r15
a_118645:
    lea rsi, [rip + d_185402]
a_11864c:
    mov rdi, r12
a_11864f:
    call a_138656
a_118654:
    mov rsi, qword ptr [rip + d_18a958]
a_11865b:
    lea rdx, [rip + d_185414]
a_118662:
    mov rdi, qword ptr [rip + d_18a9b0]
a_118669:
    call a_11e562
a_11866e:
    mov rdi, rax
a_118671:
    call a_11e56c
a_118676:
    mov rbx, rax
a_118679:
    mov rdi, rax
a_11867c:
    call qword ptr [rip + d_18a420]
a_118682:
    lea rdi, [rip + d_18540d]
a_118689:
    xor eax, eax
a_11868b:
    call a_11e5a2
a_118690:
    lea r9, [rip + d_185d39]
a_118697:
    mov rdi, rbx
a_11869a:
    mov rsi, r9
a_11869d:
    mov rdx, rax
a_1186a0:
    call a_138534
a_1186a5:
    vmovss xmm3, dword ptr [rip + d_1854d4]
a_1186ad:
    vmovss xmm2, xmm3, xmm3
a_1186b1:
    vmovss xmm1, xmm3, xmm3
a_1186b5:
    vmovss xmm0, xmm3, xmm3
a_1186b9:
    call a_1264a2
a_1186be:
    lea rsi, [rip + d_18541a]
a_1186c5:
    mov rdi, rbx
a_1186c8:
    mov rdx, rax
a_1186cb:
    call a_138305
a_1186d0:
    xor esi, esi
a_1186d2:
    mov edx, 3
a_1186d7:
    mov edi, 0x16
a_1186dc:
    call a_1263da
a_1186e1:
    lea rsi, [rip + d_188a1d]
a_1186e8:
    mov rdi, rbx
a_1186eb:
    mov rdx, rax
a_1186ee:
    call a_138305
a_1186f3:
    vxorps xmm2, xmm2, xmm2
a_1186f7:
    vmovss xmm1, xmm2, xmm2
a_1186fb:
    vmovss xmm0, xmm2, xmm2
a_1186ff:
    call a_11d2f6
a_118704:
    lea rsi, [rip + d_185424]
a_11870b:
    mov rdi, rbx
a_11870e:
    mov rdx, rax
a_118711:
    call a_138656
a_118716:
    mov edx, 1
a_11871b:
    lea rsi, [rip + d_18542f]
a_118722:
    mov rdi, rbx
a_118725:
    call a_1386e0
a_11872a:
    xor edx, edx
a_11872c:
    lea rsi, [rip + d_18543f]
a_118733:
    mov rdi, rbx
a_118736:
    call a_1386e0
a_11873b:
    xor edx, edx
a_11873d:
    lea rsi, [rip + d_185451]
a_118744:
    mov rdi, rbx
a_118747:
    call a_1386e0
a_11874c:
    mov edx, 1
a_118751:
    lea rsi, [rip + d_185469]
a_118758:
    mov rdi, rbx
a_11875b:
    call a_13876d
a_118760:
    test rbx, rbx
a_118763:
    .byte 0x74
    .byte (a_118789 - . - 1) & 0xff
a_118765:
    mov rax, qword ptr [rbx]
a_118768:
    test rax, rax
a_11876b:
    .byte 0x74
    .byte (a_118789 - . - 1) & 0xff
a_11876d:
    mov rdi, qword ptr [rax]
a_118770:
    test rdi, rdi
a_118773:
    .byte 0x74
    .byte (a_118789 - . - 1) & 0xff
a_118775:
    mov ecx, 1
a_11877a:
    lea rdx, [rip + d_185476]
a_118781:
    mov rsi, rbx
a_118784:
    call a_138797
a_118789:
    cmp dword ptr [rip + d_18a2a8], 1
a_118790:
    mov rdx, r14
a_118793:
    .byte 0x74
    .byte (a_118800 - . - 1) & 0xff
a_118795:
    xor esi, esi
a_118797:
    mov rdi, rbp
a_11879a:
    call a_11af54
a_11879f:
    cmp dword ptr [rip + d_18a2a8], 2
a_1187a6:
    mov r14, rax
a_1187a9:
    .byte 0x75
    .byte (a_1187d7 - . - 1) & 0xff
a_1187ab:
    test rax, rax
a_1187ae:
    .byte 0x0f, 0x84
    .long a_1188c2 - . - 4
a_1187b4:
    mov rsi, rax
a_1187b7:
    lea rdi, [rip + d_18548d]
a_1187be:
    xor eax, eax
a_1187c0:
    call a_11e5a2
a_1187c5:
    lea rsi, [rip + d_188dc3]
a_1187cc:
    mov rdi, rbx
a_1187cf:
    mov rdx, rax
a_1187d2:
    call a_138534
a_1187d7:
    cmp dword ptr [rip + d_18a2a8], 3
a_1187de:
    .byte 0x75
    .byte (a_11880f - . - 1) & 0xff
a_1187e0:
    test r14, r14
a_1187e3:
    .byte 0x0f, 0x84
    .long a_1188c2 - . - 4
a_1187e9:
    mov rdx, r14
a_1187ec:
    mov rsi, rbp
a_1187ef:
    lea rdi, [rip + d_18548a]
a_1187f6:
    xor eax, eax
a_1187f8:
    call a_11e5a2
a_1187fd:
    mov rdx, rax
a_118800:
    lea rsi, [rip + d_188dc3]
a_118807:
    mov rdi, rbx
a_11880a:
    call a_138534
a_11880f:
    mov rdi, r13
a_118812:
    call a_11e56c
a_118817:
    xor edx, edx
a_118819:
    lea rsi, [rip + d_1853f7]
a_118820:
    mov r14, rax
a_118823:
    mov rdi, rax
a_118826:
    call a_13876d
a_11882b:
    mov rdi, r14
a_11882e:
    xor edx, edx
a_118830:
    lea rsi, [rip + d_1853fc]
a_118837:
    call a_13876d
a_11883c:
    mov rdi, qword ptr [rip + d_18a9b0]
a_118843:
    mov r8d, 0x30
a_118849:
    lea rcx, [rip + d_1853f1]
a_118850:
    mov rdx, r14
a_118853:
    mov rsi, r13
a_118856:
    call a_13835e
a_11885b:
    mov rdx, r14
a_11885e:
    lea rsi, [rip + d_185402]
a_118865:
    mov rdi, rbx
a_118868:
    lea r14, [rip + d_185492]
a_11886f:
    call a_138656
a_118874:
    mov rsi, qword ptr [rip + d_18a958]
a_11887b:
    lea rdx, [rip + d_18884a]
a_118882:
    mov rdi, qword ptr [rip + d_18a9b0]
a_118889:
    call a_11e562
a_11888e:
    mov rdx, qword ptr [rsp]
a_118892:
    mov r8, r12
a_118895:
    mov rdi, qword ptr [rip + d_18a9c0]
a_11889c:
    mov rcx, r14
a_11889f:
    mov rsi, rax
a_1188a2:
    mov r13, rax
a_1188a5:
    call a_13839c
a_1188aa:
    mov rdi, qword ptr [rip + d_18a9c0]
a_1188b1:
    mov r8, rbx
a_1188b4:
    mov rcx, r14
a_1188b7:
    mov rdx, r12
a_1188ba:
    mov rsi, r13
a_1188bd:
    call a_13839c
a_1188c2:
    add rsp, 0x18
a_1188c6:
    mov rdi, rbp
a_1188c9:
    pop rbx
a_1188ca:
    pop rbp
a_1188cb:
    pop r12
a_1188cd:
    pop r13
a_1188cf:
    pop r14
a_1188d1:
    pop r15
a_1188d3:
    jmp qword ptr [rip + d_18a3c8]
a_1188d9:
    add rsp, 0x18
a_1188dd:
    pop rbx
a_1188de:
    pop rbp
a_1188df:
    pop r12
a_1188e1:
    pop r13
a_1188e3:
    pop r14
a_1188e5:
    pop r15
a_1188e7:
    ret
a_1188e8:
    ret
