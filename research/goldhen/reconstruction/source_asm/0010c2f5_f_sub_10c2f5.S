/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_10c2f5, "ax"
    .globl f_sub_10c2f5
f_sub_10c2f5:
    .globl a_10c2f5
a_10c2f5:
    endbr64
a_10c2f9:
    push r12
a_10c2fb:
    push rbx
a_10c2fc:
    sub rsp, 0x1d8
a_10c303:
    movabs rax, 0x4ea75e004e9698
a_10c30d:
    mov qword ptr [rsp + 0xe8], rax
a_10c315:
    movabs rax, 0x64fba00069ea80
a_10c31f:
    mov qword ptr [rsp + 0xf0], rax
a_10c327:
    movabs rax, 0x1b7cd80064fbd0
a_10c331:
    mov qword ptr [rsp + 0xf8], rax
a_10c339:
    mov eax, 0x90c3c031
a_10c33e:
    mov qword ptr [rsp + 0x110], rax
a_10c346:
    movabs rax, 0x1b7c73001b7c63
a_10c350:
    mov qword ptr [rsp + 0x118], rax
a_10c358:
    movabs rax, 0x2fcebc001b7c93
a_10c362:
    mov qword ptr [rsp + 0x120], rax
a_10c36a:
    movabs rax, 0x3b3c30003b3c10
a_10c374:
    mov qword ptr [rsp + 0x128], rax
a_10c37c:
    movabs rax, 0x2bdd97001fcc01
a_10c386:
    mov qword ptr [rsp + 0x130], rax
a_10c38e:
    movabs rax, 0x2bdca2002bdda3
a_10c398:
    mov qword ptr [rsp + 0x138], rax
a_10c3a0:
    movabs rax, 0x2be243002bdcae
a_10c3aa:
    mov qword ptr [rsp + 0x140], rax
a_10c3b2:
    movabs rax, 0x64314e00642ffc
a_10c3bc:
    mov qword ptr [rsp + 0x10], rax
a_10c3c1:
    movabs rax, 0x6445c9006438e6
a_10c3cb:
    mov qword ptr [rsp + 0x18], rax
a_10c3d0:
    movabs rax, 0x641c3800640ffd
a_10c3da:
    mov qword ptr [rsp + 0x20], rax
a_10c3df:
    movabs rax, 0x62d1fd006257f5
a_10c3e9:
    mov qword ptr [rsp + 0x28], rax
a_10c3ee:
    movabs rax, 0x64e31e0064d550
a_10c3f8:
    mov qword ptr [rsp + 0x30], rax
a_10c3fd:
    movabs rax, 0x6a40aa006a3e79
a_10c407:
    mov qword ptr [rsp + 0x38], rax
a_10c40c:
    movabs rax, 0x76c9b000478b94
a_10c416:
    mov qword ptr [rsp + 0x158], rax
a_10c41e:
    movabs rax, 0x30f66003b3ba0
a_10c428:
    mov qword ptr [rsp + 0x160], rax
a_10c430:
    movabs rax, 0x475afe00475af5
a_10c43a:
    mov qword ptr [rsp + 0x168], rax
a_10c442:
    movabs rax, 0x6392f500475b07
a_10c44c:
    mov r12, rdi
a_10c44f:
    mov qword ptr [rsp + 0x170], rax
a_10c457:
    lea rdi, [rsp + 0x58]
a_10c45c:
    movabs rax, 0x628fc00063930b
a_10c466:
    mov edx, 5
a_10c46b:
    lea rsi, [rip + d_19aa5a]
a_10c472:
    mov qword ptr [rsp + 0x178], rax
a_10c47a:
    lea rbx, [rsp + 8]
a_10c47f:
    mov qword ptr [rsp + 0x100], 0x4ceb
a_10c48b:
    mov dword ptr [rsp + 0x108], 0x3be790
a_10c496:
    mov dword ptr [rsp + 0x148], 0x2be24f
a_10c4a1:
    mov qword ptr [rsp + 0x188], 0xf1b60
a_10c4ad:
    mov qword ptr [rsp + 0x150], 0x48df40
a_10c4b9:
    mov dword ptr [rsp + 0x180], 0x628ea0
a_10c4c4:
    mov dword ptr [rsp + 0x6c], 0x82a0
a_10c4cc:
    mov qword ptr [rsp + 0x48], 0x18b3b0
a_10c4d5:
    mov qword ptr [rsp + 0x50], 0xec8be2
a_10c4de:
    mov byte ptr [rsp + 0x68], 5
a_10c4e3:
    call a_105fe7
a_10c4e8:
    movabs rax, 0xed210000ed1f5
a_10c4f2:
    lea rdi, [rsp + 0xa0]
a_10c4fa:
    mov qword ptr [rsp + 0x70], rax
a_10c4ff:
    movabs rax, 0x874c140016f5a4
a_10c509:
    mov qword ptr [rsp + 0x78], rax
a_10c50e:
    movabs rax, 0xa287e4008c4f32
a_10c518:
    mov qword ptr [rsp + 0x80], rax
a_10c520:
    movabs rax, 0x24e11c0016f5d2
a_10c52a:
    mov qword ptr [rsp + 0x88], rax
a_10c532:
    movabs rax, 0xa2881200874c42
a_10c53c:
    mov qword ptr [rsp + 0x90], rax
a_10c544:
    lea rsi, [rip + d_19aa60]
a_10c54b:
    movabs rax, 0x3de07f00323380
a_10c555:
    mov edx, 8
a_10c55a:
    mov qword ptr [rsp + 0x98], rax
a_10c562:
    mov byte ptr [rsp + 0xb0], 8
a_10c56a:
    call a_105fe7
a_10c56f:
    movabs rax, 0x61465d00a11d31
a_10c579:
    mov dword ptr [rsp + 0xb4], 0xfd13f9
a_10c584:
    mov qword ptr [rsp + 0xb8], rax
a_10c58c:
    movabs rax, 0xd22160074d5e9
a_10c596:
    mov qword ptr [rsp + 0xc0], rax
a_10c59e:
    movabs rax, 0x3ca34000dafb80
a_10c5a8:
    mov qword ptr [rsp + 0xc8], rax
a_10c5b0:
    movabs rax, 0x824980003cd5f0
a_10c5ba:
    mov qword ptr [rsp + 0xd0], rax
a_10c5c2:
    movabs rax, 0x3ca3a7001389a0
a_10c5cc:
    mov qword ptr [rsp + 0xe0], rax
a_10c5d4:
    movabs rax, 0x8e4300008e430
a_10c5de:
    mov qword ptr [rsp + 0x190], rax
a_10c5e6:
    movabs rax, 0x134a00008e830
a_10c5f0:
    mov qword ptr [rsp + 0x198], rax
a_10c5f8:
    movabs rax, 0x1401000021530
a_10c602:
    mov qword ptr [rsp + 0x1a0], rax
a_10c60a:
    movabs rax, 0x770000134c0
a_10c614:
    mov qword ptr [rsp + 0x1a8], rax
a_10c61c:
    movabs rax, 0x138e000014030
a_10c626:
    mov qword ptr [rsp + 0x1b0], rax
a_10c62e:
    movabs rax, 0x1445000015270
a_10c638:
    mov qword ptr [rsp + 0x1b8], rax
a_10c640:
    movabs rax, 0x1089000013980
a_10c64a:
    mov qword ptr [rsp + 0x1c0], rax
a_10c652:
    mov rdi, r12
a_10c655:
    mov qword ptr [rsp + 0xd8], 0x6f0100
a_10c661:
    mov rsi, rbx
a_10c664:
    mov dword ptr [rsp + 0x1c8], 0x144f0
a_10c66f:
    mov ecx, 0x72
a_10c674:
    mov rax, r12
a_10c677:
    .byte 0xf3, 0xa5
a_10c679:
    add rsp, 0x1d8
a_10c680:
    pop rbx
a_10c681:
    pop r12
a_10c683:
    ret
