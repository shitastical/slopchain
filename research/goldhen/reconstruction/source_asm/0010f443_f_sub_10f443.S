/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_10f443, "ax"
    .globl f_sub_10f443
f_sub_10f443:
    .globl a_10f443
a_10f443:
    endbr64
a_10f447:
    push r12
a_10f449:
    push rbx
a_10f44a:
    sub rsp, 0x1d8
a_10f451:
    movabs rax, 0x4e584c004e45d8
a_10f45b:
    mov qword ptr [rsp + 0xe8], rax
a_10f463:
    movabs rax, 0x64df0000681dd0
a_10f46d:
    mov qword ptr [rsp + 0xf0], rax
a_10f475:
    movabs rax, 0x31953f0064df30
a_10f47f:
    mov qword ptr [rsp + 0xf8], rax
a_10f487:
    mov eax, 0x90c3c031
a_10f48c:
    mov qword ptr [rsp + 0x110], rax
a_10f494:
    movabs rax, 0x1d5780003ec68b
a_10f49e:
    mov qword ptr [rsp + 0x124], rax
a_10f4a6:
    movabs rax, 0xfed61001d57a0
a_10f4b0:
    mov qword ptr [rsp + 0x12c], rax
a_10f4b8:
    movabs rax, 0x25e4130025e407
a_10f4c2:
    mov qword ptr [rsp + 0x134], rax
a_10f4ca:
    movabs rax, 0x25e31e0025e312
a_10f4d4:
    mov qword ptr [rsp + 0x13c], rax
a_10f4dc:
    movabs rax, 0x25e8bf0025e8b3
a_10f4e6:
    mov qword ptr [rsp + 0x144], rax
a_10f4ee:
    movabs rax, 0x63ba0e0063b8bc
a_10f4f8:
    mov qword ptr [rsp + 0x10], rax
a_10f4fd:
    movabs rax, 0x63ce890063c1a6
a_10f507:
    mov qword ptr [rsp + 0x18], rax
a_10f50c:
    movabs rax, 0x6401d80063f59d
a_10f516:
    mov qword ptr [rsp + 0x20], rax
a_10f51b:
    movabs rax, 0x61f40d00628055
a_10f525:
    mov qword ptr [rsp + 0x28], rax
a_10f52a:
    movabs rax, 0x64d35e0064c590
a_10f534:
    mov qword ptr [rsp + 0x30], rax
a_10f539:
    movabs rax, 0x68d73a0068d509
a_10f543:
    mov qword ptr [rsp + 0x38], rax
a_10f548:
    movabs rax, 0x766df0002856f4
a_10f552:
    mov qword ptr [rsp + 0x158], rax
a_10f55a:
    movabs rax, 0x1b0b6001d5710
a_10f564:
    mov qword ptr [rsp + 0x160], rax
a_10f56c:
    movabs rax, 0x2825fa002825f1
a_10f576:
    mov qword ptr [rsp + 0x168], rax
a_10f57e:
    movabs rax, 0x636c5500282603
a_10f588:
    mov r12, rdi
a_10f58b:
    mov qword ptr [rsp + 0x170], rax
a_10f593:
    lea rdi, [rsp + 0x58]
a_10f598:
    movabs rax, 0x62d71000636c6b
a_10f5a2:
    mov edx, 5
a_10f5a7:
    lea rsi, [rip + d_19aad2]
a_10f5ae:
    mov qword ptr [rsp + 0x178], rax
a_10f5b6:
    lea rbx, [rsp + 8]
a_10f5bb:
    mov qword ptr [rsp + 0x100], 0x4ceb
a_10f5c7:
    mov dword ptr [rsp + 0x108], 0x951c0
a_10f5d2:
    mov qword ptr [rsp + 0x188], 0x1dc290
a_10f5de:
    mov qword ptr [rsp + 0x150], 0x48da70
a_10f5ea:
    mov dword ptr [rsp + 0x180], 0x62d5f0
a_10f5f5:
    mov dword ptr [rsp + 0x6c], 0x82f0
a_10f5fd:
    mov qword ptr [rsp + 0x48], 0x187300
a_10f606:
    mov qword ptr [rsp + 0x50], 0xedb201
a_10f60f:
    mov byte ptr [rsp + 0x68], 5
a_10f614:
    call a_105fe7
a_10f619:
    movabs rax, 0x10c4e60010c4cb
a_10f623:
    lea rdi, [rsp + 0xa0]
a_10f62b:
    mov qword ptr [rsp + 0x70], rax
a_10f630:
    movabs rax, 0x84cfd000168d20
a_10f63a:
    mov qword ptr [rsp + 0x78], rax
a_10f63f:
    movabs rax, 0xa235e00089c132
a_10f649:
    mov qword ptr [rsp + 0x80], rax
a_10f651:
    movabs rax, 0x24297800168d4a
a_10f65b:
    mov qword ptr [rsp + 0x88], rax
a_10f663:
    movabs rax, 0xa2360a0084cffa
a_10f66d:
    mov qword ptr [rsp + 0x90], rax
a_10f675:
    lea rsi, [rip + d_19aad8]
a_10f67c:
    movabs rax, 0x3d1a2f0031c503
a_10f686:
    mov edx, 8
a_10f68b:
    mov qword ptr [rsp + 0x98], rax
a_10f693:
    mov byte ptr [rsp + 0xb0], 8
a_10f69b:
    call a_105fe7
a_10f6a0:
    movabs rax, 0x60756d00a0c5c1
a_10f6aa:
    mov dword ptr [rsp + 0xb4], 0xfc61f1
a_10f6b5:
    mov qword ptr [rsp + 0xb8], rax
a_10f6bd:
    movabs rax, 0xcf3f60072d5b9
a_10f6c7:
    mov qword ptr [rsp + 0xc0], rax
a_10f6cf:
    movabs rax, 0x3c028000da7480
a_10f6d9:
    mov qword ptr [rsp + 0xc8], rax
a_10f6e1:
    movabs rax, 0x7fa6f0003c2970
a_10f6eb:
    mov qword ptr [rsp + 0xd0], rax
a_10f6f3:
    movabs rax, 0x133480006d9f80
a_10f6fd:
    mov qword ptr [rsp + 0xd8], rax
a_10f705:
    movabs rax, 0x3c02e700133570
a_10f70f:
    mov qword ptr [rsp + 0xe0], rax
a_10f717:
    movabs rax, 0x8d4200008d420
a_10f721:
    mov qword ptr [rsp + 0x190], rax
a_10f729:
    movabs rax, 0x135d00008d830
a_10f733:
    mov qword ptr [rsp + 0x198], rax
a_10f73b:
    movabs rax, 0x141000001f920
a_10f745:
    mov qword ptr [rsp + 0x1a0], rax
a_10f74d:
    movabs rax, 0x10270000135f0
a_10f757:
    mov qword ptr [rsp + 0x1a8], rax
a_10f75f:
    movabs rax, 0x13a1000014120
a_10f769:
    mov qword ptr [rsp + 0x1b0], rax
a_10f771:
    movabs rax, 0x1454000009f60
a_10f77b:
    mov qword ptr [rsp + 0x1b8], rax
a_10f783:
    movabs rax, 0xe85000013ab0
a_10f78d:
    mov qword ptr [rsp + 0x1c0], rax
a_10f795:
    mov rdi, r12
a_10f798:
    mov dword ptr [rsp + 0x1c8], 0x145e0
a_10f7a3:
    mov rsi, rbx
a_10f7a6:
    mov ecx, 0x72
a_10f7ab:
    mov rax, r12
a_10f7ae:
    .byte 0xf3, 0xa5
a_10f7b0:
    add rsp, 0x1d8
a_10f7b7:
    pop rbx
a_10f7b8:
    pop r12
a_10f7ba:
    ret
