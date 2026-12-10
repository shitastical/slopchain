/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1125f9, "ax"
    .globl f_sub_1125f9
f_sub_1125f9:
    .globl a_1125f9
a_1125f9:
    endbr64
a_1125fd:
    push r12
a_1125ff:
    push rbx
a_112600:
    sub rsp, 0x1d8
a_112607:
    movabs rax, 0x4ea06f004e9038
a_112611:
    mov qword ptr [rsp + 0xe8], rax
a_112619:
    movabs rax, 0x643ea0006aac00
a_112623:
    mov qword ptr [rsp + 0xf0], rax
a_11262b:
    movabs rax, 0x19fedf00643ed0
a_112635:
    mov qword ptr [rsp + 0xf8], rax
a_11263d:
    mov eax, 0x90c3c031
a_112642:
    mov qword ptr [rsp + 0x110], rax
a_11264a:
    movabs rax, 0x19fc730019fc63
a_112654:
    mov qword ptr [rsp + 0x118], rax
a_11265c:
    movabs rax, 0x196d3b0019fc93
a_112666:
    mov qword ptr [rsp + 0x120], rax
a_11266e:
    movabs rax, 0x3262000032600
a_112678:
    mov qword ptr [rsp + 0x128], rax
a_112680:
    movabs rax, 0x201f0700124aa1
a_11268a:
    mov qword ptr [rsp + 0x130], rax
a_112692:
    movabs rax, 0x201e1200201f13
a_11269c:
    mov qword ptr [rsp + 0x138], rax
a_1126a4:
    movabs rax, 0x2023b300201e1e
a_1126ae:
    mov qword ptr [rsp + 0x140], rax
a_1126b6:
    movabs rax, 0x63923e006390ec
a_1126c0:
    mov qword ptr [rsp + 0x10], rax
a_1126c5:
    movabs rax, 0x63a6b9006399d6
a_1126cf:
    mov qword ptr [rsp + 0x18], rax
a_1126d4:
    movabs rax, 0x637028006363ed
a_1126de:
    mov qword ptr [rsp + 0x20], rax
a_1126e3:
    movabs rax, 0x61afad0061f495
a_1126ed:
    mov qword ptr [rsp + 0x28], rax
a_1126f2:
    movabs rax, 0x646b9e00645dd0
a_1126fc:
    mov qword ptr [rsp + 0x30], rax
a_112701:
    movabs rax, 0x6a6c1a006a69e9
a_11270b:
    mov qword ptr [rsp + 0x38], rax
a_112710:
    movabs rax, 0x7603c00029ae74
a_11271a:
    mov qword ptr [rsp + 0x158], rax
a_112722:
    movabs rax, 0x115ee600032590
a_11272c:
    mov qword ptr [rsp + 0x160], rax
a_112734:
    movabs rax, 0x297d7a00297d71
a_11273e:
    mov qword ptr [rsp + 0x168], rax
a_112746:
    movabs rax, 0x62fef500297d83
a_112750:
    mov r12, rdi
a_112753:
    mov qword ptr [rsp + 0x170], rax
a_11275b:
    lea rdi, [rsp + 0x58]
a_112760:
    movabs rax, 0x624fa00062ff0b
a_11276a:
    mov edx, 5
a_11276f:
    lea rsi, [rip + d_19ab4a]
a_112776:
    mov qword ptr [rsp + 0x178], rax
a_11277e:
    lea rbx, [rsp + 8]
a_112783:
    mov qword ptr [rsp + 0x100], 0x4ceb
a_11278f:
    mov dword ptr [rsp + 0x108], 0x11960
a_11279a:
    mov dword ptr [rsp + 0x148], 0x2023bf
a_1127a5:
    mov qword ptr [rsp + 0x188], 0x1b49f0
a_1127b1:
    mov qword ptr [rsp + 0x150], 0x48c820
a_1127bd:
    mov dword ptr [rsp + 0x180], 0x624e80
a_1127c8:
    mov dword ptr [rsp + 0x6c], 0x8260
a_1127d0:
    mov qword ptr [rsp + 0x48], 0x185160
a_1127d9:
    mov qword ptr [rsp + 0x50], 0xeefc61
a_1127e2:
    mov byte ptr [rsp + 0x68], 5
a_1127e7:
    call a_105fe7
a_1127ec:
    movabs rax, 0xea0d0000ea0b5
a_1127f6:
    lea rdi, [rsp + 0xa0]
a_1127fe:
    mov qword ptr [rsp + 0x70], rax
a_112803:
    movabs rax, 0x861be40016c364
a_11280d:
    mov qword ptr [rsp + 0x78], rax
a_112812:
    movabs rax, 0xa10e04008b07e2
a_11281c:
    mov qword ptr [rsp + 0x80], rax
a_112824:
    movabs rax, 0x248fec0016c392
a_11282e:
    mov qword ptr [rsp + 0x88], rax
a_112836:
    movabs rax, 0xa10e3200861c12
a_112840:
    mov qword ptr [rsp + 0x90], rax
a_112848:
    lea rsi, [rip + d_19ab50]
a_11284f:
    movabs rax, 0x3d3b2f0031c2e1
a_112859:
    mov edx, 8
a_11285e:
    mov qword ptr [rsp + 0x98], rax
a_112866:
    mov byte ptr [rsp + 0xb0], 8
a_11286e:
    call a_105fe7
a_112873:
    movabs rax, 0x60f71d009fa351
a_11287d:
    mov dword ptr [rsp + 0xb4], 0xfbb8d9
a_112888:
    mov qword ptr [rsp + 0xb8], rax
a_112890:
    movabs rax, 0xcf68600740949
a_11289a:
    mov qword ptr [rsp + 0xc0], rax
a_1128a2:
    movabs rax, 0x3c0bc000d982d0
a_1128ac:
    mov qword ptr [rsp + 0xc8], rax
a_1128b4:
    movabs rax, 0x812e30003c3e70
a_1128be:
    mov qword ptr [rsp + 0xd0], rax
a_1128c6:
    movabs rax, 0x3c0c2700135760
a_1128d0:
    mov qword ptr [rsp + 0xe0], rax
a_1128d8:
    movabs rax, 0x8a4300008a430
a_1128e2:
    mov qword ptr [rsp + 0x190], rax
a_1128ea:
    movabs rax, 0x132f00008e830
a_1128f4:
    mov qword ptr [rsp + 0x198], rax
a_1128fc:
    movabs rax, 0x13e200000aa60
a_112906:
    mov qword ptr [rsp + 0x1a0], rax
a_11290e:
    movabs rax, 0x241e000013310
a_112918:
    mov qword ptr [rsp + 0x1a8], rax
a_112920:
    movabs rax, 0x1373000013e40
a_11292a:
    mov qword ptr [rsp + 0x1b0], rax
a_112932:
    movabs rax, 0x1426000017160
a_11293c:
    mov qword ptr [rsp + 0x1b8], rax
a_112944:
    movabs rax, 0x7170000137d0
a_11294e:
    mov qword ptr [rsp + 0x1c0], rax
a_112956:
    mov rdi, r12
a_112959:
    mov qword ptr [rsp + 0xd8], 0x6e7a50
a_112965:
    mov rsi, rbx
a_112968:
    mov dword ptr [rsp + 0x1c8], 0x14300
a_112973:
    mov ecx, 0x72
a_112978:
    mov rax, r12
a_11297b:
    .byte 0xf3, 0xa5
a_11297d:
    add rsp, 0x1d8
a_112984:
    pop rbx
a_112985:
    pop r12
a_112987:
    ret
