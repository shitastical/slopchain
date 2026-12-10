/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1084c5, "ax"
    .globl f_sub_1084c5
f_sub_1084c5:
    .globl a_1084c5
a_1084c5:
    endbr64
a_1084c9:
    push r12
a_1084cb:
    push rbx
a_1084cc:
    sub rsp, 0x1d8
a_1084d3:
    movabs rax, 0x4ef3ee004ee328
a_1084dd:
    mov qword ptr [rsp + 0xe8], rax
a_1084e5:
    movabs rax, 0x64bfd000684eb0
a_1084ef:
    mov qword ptr [rsp + 0xf0], rax
a_1084f7:
    movabs rax, 0x1e4ca80064c000
a_108501:
    mov qword ptr [rsp + 0xf8], rax
a_108509:
    mov eax, 0x90c3c031
a_10850e:
    mov qword ptr [rsp + 0x110], rax
a_108516:
    movabs rax, 0x1e4c43001e4c33
a_108520:
    mov qword ptr [rsp + 0x118], rax
a_108528:
    movabs rax, 0x35c8ec001e4c63
a_108532:
    mov qword ptr [rsp + 0x120], rax
a_10853a:
    movabs rax, 0x3d0e70003d0e50
a_108544:
    mov qword ptr [rsp + 0x128], rax
a_10854c:
    movabs rax, 0x2de03700157f91
a_108556:
    mov qword ptr [rsp + 0x130], rax
a_10855e:
    movabs rax, 0x2ddf42002de043
a_108568:
    mov qword ptr [rsp + 0x138], rax
a_108570:
    movabs rax, 0x2de4e3002ddf4e
a_10857a:
    mov qword ptr [rsp + 0x140], rax
a_108582:
    movabs rax, 0x63d28e0063d13c
a_10858c:
    mov qword ptr [rsp + 0x10], rax
a_108591:
    movabs rax, 0x63e7090063da26
a_10859b:
    mov qword ptr [rsp + 0x18], rax
a_1085a0:
    movabs rax, 0x641a4800640e0d
a_1085aa:
    mov qword ptr [rsp + 0x20], rax
a_1085af:
    movabs rax, 0x626fad0062ee65
a_1085b9:
    mov qword ptr [rsp + 0x28], rax
a_1085be:
    movabs rax, 0x64dffe0064d230
a_1085c8:
    mov qword ptr [rsp + 0x30], rax
a_1085cd:
    movabs rax, 0x6995ea006993b9
a_1085d7:
    mov qword ptr [rsp + 0x38], rax
a_1085dc:
    movabs rax, 0x76d210003b11a4
a_1085e6:
    mov qword ptr [rsp + 0x158], rax
a_1085ee:
    movabs rax, 0x28ff26003d0de0
a_1085f8:
    mov qword ptr [rsp + 0x160], rax
a_108600:
    movabs rax, 0x3ae10e003ae105
a_10860a:
    mov qword ptr [rsp + 0x168], rax
a_108612:
    movabs rax, 0x638025003ae117
a_10861c:
    mov r12, rdi
a_10861f:
    mov qword ptr [rsp + 0x170], rax
a_108627:
    lea rdi, [rsp + 0x58]
a_10862c:
    movabs rax, 0x6244200063803b
a_108636:
    mov edx, 5
a_10863b:
    lea rsi, [rip + d_19a9c4]
a_108642:
    mov qword ptr [rsp + 0x178], rax
a_10864a:
    lea rbx, [rsp + 8]
a_10864f:
    mov qword ptr [rsp + 0x100], 0x13ae9
a_10865b:
    mov dword ptr [rsp + 0x108], 0x88ce0
a_108666:
    mov dword ptr [rsp + 0x148], 0x2de4ef
a_108671:
    mov qword ptr [rsp + 0x188], 0x42bce0
a_10867d:
    mov qword ptr [rsp + 0x150], 0x48de50
a_108689:
    mov dword ptr [rsp + 0x180], 0x624300
a_108694:
    mov dword ptr [rsp + 0x6c], 0x82a0
a_10869c:
    mov qword ptr [rsp + 0x48], 0x18b110
a_1086a5:
    mov qword ptr [rsp + 0x50], 0xecab92
a_1086ae:
    mov byte ptr [rsp + 0x68], 5
a_1086b3:
    call a_105fe7
a_1086b8:
    movabs rax, 0xeccd0000eccb5
a_1086c2:
    lea rdi, [rsp + 0xa0]
a_1086ca:
    mov qword ptr [rsp + 0x70], rax
a_1086cf:
    movabs rax, 0x86bd240016b664
a_1086d9:
    mov qword ptr [rsp + 0x78], rax
a_1086de:
    movabs rax, 0xa1d6c4008bc022
a_1086e8:
    mov qword ptr [rsp + 0x80], rax
a_1086f0:
    movabs rax, 0x249e0c0016b692
a_1086fa:
    mov qword ptr [rsp + 0x88], rax
a_108702:
    movabs rax, 0xa1d6f20086bd52
a_10870c:
    mov qword ptr [rsp + 0x90], rax
a_108714:
    lea rsi, [rip + d_19a9ca]
a_10871b:
    movabs rax, 0x3d7c9f0031f070
a_108725:
    mov edx, 8
a_10872a:
    mov qword ptr [rsp + 0x98], rax
a_108732:
    mov byte ptr [rsp + 0xb0], 8
a_10873a:
    call a_105fe7
a_10873f:
    movabs rax, 0x60e17d00a06c11
a_108749:
    mov dword ptr [rsp + 0xb4], 0xfc8439
a_108754:
    mov qword ptr [rsp + 0xb8], rax
a_10875c:
    movabs rax, 0xcf876007456e9
a_108766:
    mov qword ptr [rsp + 0xc0], rax
a_10876e:
    movabs rax, 0x3c414000da7d00
a_108778:
    mov qword ptr [rsp + 0xc8], rax
a_108780:
    movabs rax, 0x81c150003c73f0
a_10878a:
    mov qword ptr [rsp + 0xd0], rax
a_108792:
    movabs rax, 0x3c41a700134a50
a_10879c:
    mov qword ptr [rsp + 0xe0], rax
a_1087a4:
    movabs rax, 0x8e4300008e430
a_1087ae:
    mov qword ptr [rsp + 0x190], rax
a_1087b6:
    movabs rax, 0x134a00008e830
a_1087c0:
    mov qword ptr [rsp + 0x198], rax
a_1087c8:
    movabs rax, 0x1401000015990
a_1087d2:
    mov qword ptr [rsp + 0x1a0], rax
a_1087da:
    movabs rax, 0xe800000134c0
a_1087e4:
    mov qword ptr [rsp + 0x1a8], rax
a_1087ec:
    movabs rax, 0x138e000014030
a_1087f6:
    mov qword ptr [rsp + 0x1b0], rax
a_1087fe:
    movabs rax, 0x1445000020d90
a_108808:
    mov qword ptr [rsp + 0x1b8], rax
a_108810:
    movabs rax, 0xa03000013980
a_10881a:
    mov qword ptr [rsp + 0x1c0], rax
a_108822:
    mov rdi, r12
a_108825:
    mov qword ptr [rsp + 0xd8], 0x6e9360
a_108831:
    mov rsi, rbx
a_108834:
    mov dword ptr [rsp + 0x1c8], 0x144f0
a_10883f:
    mov ecx, 0x72
a_108844:
    mov rax, r12
a_108847:
    .byte 0xf3, 0xa5
a_108849:
    add rsp, 0x1d8
a_108850:
    pop rbx
a_108851:
    pop r12
a_108853:
    ret
