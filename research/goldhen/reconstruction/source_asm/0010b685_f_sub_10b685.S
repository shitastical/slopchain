/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_10b685, "ax"
    .globl f_sub_10b685
f_sub_10b685:
    .globl a_10b685
a_10b685:
    endbr64
a_10b689:
    push r12
a_10b68b:
    push rbx
a_10b68c:
    sub rsp, 0x1d8
a_10b693:
    movabs rax, 0x4ea0be004e8ff8
a_10b69d:
    mov qword ptr [rsp + 0xe8], rax
a_10b6a5:
    movabs rax, 0x64f4600069e340
a_10b6af:
    mov qword ptr [rsp + 0xf0], rax
a_10b6b7:
    movabs rax, 0x1b78180064f490
a_10b6c1:
    mov qword ptr [rsp + 0xf8], rax
a_10b6c9:
    mov eax, 0x90c3c031
a_10b6ce:
    mov qword ptr [rsp + 0x110], rax
a_10b6d6:
    movabs rax, 0x1b77b3001b77a3
a_10b6e0:
    mov qword ptr [rsp + 0x118], rax
a_10b6e8:
    movabs rax, 0x2fc8ac001b77d3
a_10b6f2:
    mov qword ptr [rsp + 0x120], rax
a_10b6fa:
    movabs rax, 0x3b3610003b35f0
a_10b704:
    mov qword ptr [rsp + 0x128], rax
a_10b70c:
    movabs rax, 0x2bd7e7001fc561
a_10b716:
    mov qword ptr [rsp + 0x130], rax
a_10b71e:
    movabs rax, 0x2bd6f2002bd7f3
a_10b728:
    mov qword ptr [rsp + 0x138], rax
a_10b730:
    movabs rax, 0x2bdc93002bd6fe
a_10b73a:
    mov qword ptr [rsp + 0x140], rax
a_10b742:
    movabs rax, 0x642a0e006428bc
a_10b74c:
    mov qword ptr [rsp + 0x10], rax
a_10b751:
    movabs rax, 0x643e89006431a6
a_10b75b:
    mov qword ptr [rsp + 0x18], rax
a_10b760:
    movabs rax, 0x6414f8006408bd
a_10b76a:
    mov qword ptr [rsp + 0x20], rax
a_10b76f:
    movabs rax, 0x62cabd006250b5
a_10b779:
    mov qword ptr [rsp + 0x28], rax
a_10b77e:
    movabs rax, 0x64dbde0064ce10
a_10b788:
    mov qword ptr [rsp + 0x30], rax
a_10b78d:
    movabs rax, 0x6a396a006a3739
a_10b797:
    mov qword ptr [rsp + 0x38], rax
a_10b79c:
    movabs rax, 0x76c27000478504
a_10b7a6:
    mov qword ptr [rsp + 0x158], rax
a_10b7ae:
    movabs rax, 0x30f66003b3580
a_10b7b8:
    mov qword ptr [rsp + 0x160], rax
a_10b7c0:
    movabs rax, 0x47546e00475465
a_10b7ca:
    mov qword ptr [rsp + 0x168], rax
a_10b7d2:
    movabs rax, 0x638bb500475477
a_10b7dc:
    mov r12, rdi
a_10b7df:
    mov qword ptr [rsp + 0x170], rax
a_10b7e7:
    lea rdi, [rsp + 0x58]
a_10b7ec:
    movabs rax, 0x62888000638bcb
a_10b7f6:
    mov edx, 5
a_10b7fb:
    lea rsi, [rip + d_19aa3c]
a_10b802:
    mov qword ptr [rsp + 0x178], rax
a_10b80a:
    lea rbx, [rsp + 8]
a_10b80f:
    mov qword ptr [rsp + 0x100], 0x4ceb
a_10b81b:
    mov dword ptr [rsp + 0x108], 0x3be110
a_10b826:
    mov dword ptr [rsp + 0x148], 0x2bdc9f
a_10b831:
    mov qword ptr [rsp + 0x188], 0xf1b90
a_10b83d:
    mov qword ptr [rsp + 0x150], 0x48d8b0
a_10b849:
    mov dword ptr [rsp + 0x180], 0x628760
a_10b854:
    mov dword ptr [rsp + 0x6c], 0x82a0
a_10b85c:
    mov qword ptr [rsp + 0x48], 0x18b3b0
a_10b865:
    mov qword ptr [rsp + 0x50], 0xec8902
a_10b86e:
    mov byte ptr [rsp + 0x68], 5
a_10b873:
    call a_105fe7
a_10b878:
    movabs rax, 0xed210000ed1f5
a_10b882:
    lea rdi, [rsp + 0xa0]
a_10b88a:
    mov qword ptr [rsp + 0x70], rax
a_10b88f:
    movabs rax, 0x874c140016f5a4
a_10b899:
    mov qword ptr [rsp + 0x78], rax
a_10b89e:
    movabs rax, 0xa287e4008c4f32
a_10b8a8:
    mov qword ptr [rsp + 0x80], rax
a_10b8b0:
    movabs rax, 0x24e11c0016f5d2
a_10b8ba:
    mov qword ptr [rsp + 0x88], rax
a_10b8c2:
    movabs rax, 0xa2881200874c42
a_10b8cc:
    mov qword ptr [rsp + 0x90], rax
a_10b8d4:
    lea rsi, [rip + d_19aa42]
a_10b8db:
    movabs rax, 0x3de07f00323380
a_10b8e5:
    mov edx, 8
a_10b8ea:
    mov qword ptr [rsp + 0x98], rax
a_10b8f2:
    mov byte ptr [rsp + 0xb0], 8
a_10b8fa:
    call a_105fe7
a_10b8ff:
    movabs rax, 0x61465d00a11d31
a_10b909:
    mov dword ptr [rsp + 0xb4], 0xfd13f9
a_10b914:
    mov qword ptr [rsp + 0xb8], rax
a_10b91c:
    movabs rax, 0xd22160074d5e9
a_10b926:
    mov qword ptr [rsp + 0xc0], rax
a_10b92e:
    movabs rax, 0x3ca34000dafb80
a_10b938:
    mov qword ptr [rsp + 0xc8], rax
a_10b940:
    movabs rax, 0x824980003cd5f0
a_10b94a:
    mov qword ptr [rsp + 0xd0], rax
a_10b952:
    movabs rax, 0x3ca3a7001389a0
a_10b95c:
    mov qword ptr [rsp + 0xe0], rax
a_10b964:
    movabs rax, 0x8e4300008e430
a_10b96e:
    mov qword ptr [rsp + 0x190], rax
a_10b976:
    movabs rax, 0x134a00008e830
a_10b980:
    mov qword ptr [rsp + 0x198], rax
a_10b988:
    movabs rax, 0x1401000008a80
a_10b992:
    mov qword ptr [rsp + 0x1a0], rax
a_10b99a:
    movabs rax, 0x38b0000134c0
a_10b9a4:
    mov qword ptr [rsp + 0x1a8], rax
a_10b9ac:
    movabs rax, 0x138e000014030
a_10b9b6:
    mov qword ptr [rsp + 0x1b0], rax
a_10b9be:
    movabs rax, 0x1445000016460
a_10b9c8:
    mov qword ptr [rsp + 0x1b8], rax
a_10b9d0:
    movabs rax, 0x24fd000013980
a_10b9da:
    mov qword ptr [rsp + 0x1c0], rax
a_10b9e2:
    mov rdi, r12
a_10b9e5:
    mov qword ptr [rsp + 0xd8], 0x6f0100
a_10b9f1:
    mov rsi, rbx
a_10b9f4:
    mov dword ptr [rsp + 0x1c8], 0x144f0
a_10b9ff:
    mov ecx, 0x72
a_10ba04:
    mov rax, r12
a_10ba07:
    .byte 0xf3, 0xa5
a_10ba09:
    add rsp, 0x1d8
a_10ba10:
    pop rbx
a_10ba11:
    pop r12
a_10ba13:
    ret
