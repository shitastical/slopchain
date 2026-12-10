/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_10a3dd, "ax"
    .globl f_sub_10a3dd
f_sub_10a3dd:
    .globl a_10a3dd
a_10a3dd:
    endbr64
a_10a3e1:
    push r12
a_10a3e3:
    push rbx
a_10a3e4:
    sub rsp, 0x1d8
a_10a3eb:
    movabs rax, 0x4e986e004e87a8
a_10a3f5:
    mov qword ptr [rsp + 0xe8], rax
a_10a3fd:
    movabs rax, 0x64ec200069db00
a_10a407:
    mov qword ptr [rsp + 0xf0], rax
a_10a40f:
    movabs rax, 0x1b77580064ec50
a_10a419:
    mov qword ptr [rsp + 0xf8], rax
a_10a421:
    mov eax, 0x90c3c031
a_10a426:
    mov qword ptr [rsp + 0x110], rax
a_10a42e:
    movabs rax, 0x1b76f3001b76e3
a_10a438:
    mov qword ptr [rsp + 0x118], rax
a_10a440:
    movabs rax, 0x2fc14c001b7713
a_10a44a:
    mov qword ptr [rsp + 0x120], rax
a_10a452:
    movabs rax, 0x3b2dc0003b2da0
a_10a45c:
    mov qword ptr [rsp + 0x128], rax
a_10a464:
    movabs rax, 0x2bd727001fc4a1
a_10a46e:
    mov qword ptr [rsp + 0x130], rax
a_10a476:
    movabs rax, 0x2bd632002bd733
a_10a480:
    mov qword ptr [rsp + 0x138], rax
a_10a488:
    movabs rax, 0x2bdbd3002bd63e
a_10a492:
    mov qword ptr [rsp + 0x140], rax
a_10a49a:
    movabs rax, 0x6421ce0064207c
a_10a4a4:
    mov qword ptr [rsp + 0x10], rax
a_10a4a9:
    movabs rax, 0x64364900642966
a_10a4b3:
    mov qword ptr [rsp + 0x18], rax
a_10a4b8:
    movabs rax, 0x640cb80064007d
a_10a4c2:
    mov qword ptr [rsp + 0x20], rax
a_10a4c7:
    movabs rax, 0x62c27d00624875
a_10a4d1:
    mov qword ptr [rsp + 0x28], rax
a_10a4d6:
    movabs rax, 0x64d39e0064c5d0
a_10a4e0:
    mov qword ptr [rsp + 0x30], rax
a_10a4e5:
    movabs rax, 0x6a312a006a2ef9
a_10a4ef:
    mov qword ptr [rsp + 0x38], rax
a_10a4f4:
    movabs rax, 0x76ba3000477cb4
a_10a4fe:
    mov qword ptr [rsp + 0x158], rax
a_10a506:
    movabs rax, 0x30f66003b2d30
a_10a510:
    mov qword ptr [rsp + 0x160], rax
a_10a518:
    movabs rax, 0x474c1e00474c15
a_10a522:
    mov qword ptr [rsp + 0x168], rax
a_10a52a:
    movabs rax, 0x63837500474c27
a_10a534:
    mov r12, rdi
a_10a537:
    mov qword ptr [rsp + 0x170], rax
a_10a53f:
    lea rdi, [rsp + 0x58]
a_10a544:
    movabs rax, 0x6280400063838b
a_10a54e:
    mov edx, 5
a_10a553:
    lea rsi, [rip + d_19aa0f]
a_10a55a:
    mov qword ptr [rsp + 0x178], rax
a_10a562:
    lea rbx, [rsp + 8]
a_10a567:
    mov qword ptr [rsp + 0x100], 0x4ceb
a_10a573:
    mov dword ptr [rsp + 0x108], 0x3bd8c0
a_10a57e:
    mov dword ptr [rsp + 0x148], 0x2bdbdf
a_10a589:
    mov qword ptr [rsp + 0x188], 0xf1b50
a_10a595:
    mov qword ptr [rsp + 0x150], 0x48d060
a_10a5a1:
    mov dword ptr [rsp + 0x180], 0x627f20
a_10a5ac:
    mov dword ptr [rsp + 0x6c], 0x82a0
a_10a5b4:
    mov qword ptr [rsp + 0x48], 0x18b3b0
a_10a5bd:
    mov qword ptr [rsp + 0x50], 0xec8902
a_10a5c6:
    mov byte ptr [rsp + 0x68], 5
a_10a5cb:
    call a_105fe7
a_10a5d0:
    movabs rax, 0xed210000ed1f5
a_10a5da:
    lea rdi, [rsp + 0xa0]
a_10a5e2:
    mov qword ptr [rsp + 0x70], rax
a_10a5e7:
    movabs rax, 0x8746740016f5a4
a_10a5f1:
    mov qword ptr [rsp + 0x78], rax
a_10a5f6:
    movabs rax, 0xa28244008c4992
a_10a600:
    mov qword ptr [rsp + 0x80], rax
a_10a608:
    movabs rax, 0x24e11c0016f5d2
a_10a612:
    mov qword ptr [rsp + 0x88], rax
a_10a61a:
    movabs rax, 0xa28272008746a2
a_10a624:
    mov qword ptr [rsp + 0x90], rax
a_10a62c:
    lea rsi, [rip + d_19aa15]
a_10a633:
    movabs rax, 0x3de07f00323380
a_10a63d:
    mov edx, 8
a_10a642:
    mov qword ptr [rsp + 0x98], rax
a_10a64a:
    mov byte ptr [rsp + 0xb0], 8
a_10a652:
    call a_105fe7
a_10a657:
    movabs rax, 0x61465d00a11791
a_10a661:
    mov dword ptr [rsp + 0xb4], 0xfd0e59
a_10a66c:
    mov qword ptr [rsp + 0xb8], rax
a_10a674:
    movabs rax, 0xd22160074d0c9
a_10a67e:
    mov qword ptr [rsp + 0xc0], rax
a_10a686:
    movabs rax, 0x3ca34000daf5e0
a_10a690:
    mov qword ptr [rsp + 0xc8], rax
a_10a698:
    movabs rax, 0x8243e0003cd5f0
a_10a6a2:
    mov qword ptr [rsp + 0xd0], rax
a_10a6aa:
    movabs rax, 0x3ca3a7001389a0
a_10a6b4:
    mov qword ptr [rsp + 0xe0], rax
a_10a6bc:
    movabs rax, 0x8e4300008e430
a_10a6c6:
    mov qword ptr [rsp + 0x190], rax
a_10a6ce:
    movabs rax, 0x134a00008e830
a_10a6d8:
    mov qword ptr [rsp + 0x198], rax
a_10a6e0:
    movabs rax, 0x140100000fec0
a_10a6ea:
    mov qword ptr [rsp + 0x1a0], rax
a_10a6f2:
    movabs rax, 0x15f40000134c0
a_10a6fc:
    mov qword ptr [rsp + 0x1a8], rax
a_10a704:
    movabs rax, 0x138e000014030
a_10a70e:
    mov qword ptr [rsp + 0x1b0], rax
a_10a716:
    movabs rax, 0x1445000029f30
a_10a720:
    mov qword ptr [rsp + 0x1b8], rax
a_10a728:
    movabs rax, 0x2797000013980
a_10a732:
    mov qword ptr [rsp + 0x1c0], rax
a_10a73a:
    mov rdi, r12
a_10a73d:
    mov qword ptr [rsp + 0xd8], 0x6efd00
a_10a749:
    mov rsi, rbx
a_10a74c:
    mov dword ptr [rsp + 0x1c8], 0x144f0
a_10a757:
    mov ecx, 0x72
a_10a75c:
    mov rax, r12
a_10a75f:
    .byte 0xf3, 0xa5
a_10a761:
    add rsp, 0x1d8
a_10a768:
    pop rbx
a_10a769:
    pop r12
a_10a76b:
    ret
