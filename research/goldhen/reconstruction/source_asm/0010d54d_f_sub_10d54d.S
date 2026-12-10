/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_10d54d, "ax"
    .globl f_sub_10d54d
f_sub_10d54d:
    .globl a_10d54d
a_10d54d:
    endbr64
a_10d551:
    push r12
a_10d553:
    push rbx
a_10d554:
    sub rsp, 0x1d8
a_10d55b:
    movabs rax, 0x508d5c00507b09
a_10d565:
    mov qword ptr [rsp + 0xe8], rax
a_10d56d:
    movabs rax, 0x66aeb0006a8eb0
a_10d577:
    mov qword ptr [rsp + 0xf0], rax
a_10d57f:
    movabs rax, 0x1d895a0066aee0
a_10d589:
    mov qword ptr [rsp + 0xf8], rax
a_10d591:
    movabs rax, 0x8b4890000001c7e9
a_10d59b:
    mov qword ptr [rsp + 0x100], rax
a_10d5a3:
    mov eax, 0x90c3c031
a_10d5a8:
    mov qword ptr [rsp + 0x110], rax
a_10d5b0:
    movabs rax, 0x233c5000233c40
a_10d5ba:
    mov qword ptr [rsp + 0x128], rax
a_10d5c2:
    movabs rax, 0x3c17f7000ad2e4
a_10d5cc:
    mov qword ptr [rsp + 0x130], rax
a_10d5d4:
    movabs rax, 0x3c1702003c1803
a_10d5de:
    mov qword ptr [rsp + 0x138], rax
a_10d5e6:
    movabs rax, 0x3c1ca3003c170e
a_10d5f0:
    mov qword ptr [rsp + 0x140], rax
a_10d5f8:
    movabs rax, 0x65930f006591bc
a_10d602:
    mov qword ptr [rsp + 0x10], rax
a_10d607:
    movabs rax, 0x65a75800659ac6
a_10d611:
    mov qword ptr [rsp + 0x18], rax
a_10d616:
    movabs rax, 0x6615710066092a
a_10d620:
    mov qword ptr [rsp + 0x20], rax
a_10d625:
    movabs rax, 0x64aa3d00646ea5
a_10d62f:
    mov qword ptr [rsp + 0x28], rax
a_10d634:
    movabs rax, 0x66a31300669500
a_10d63e:
    mov qword ptr [rsp + 0x30], rax
a_10d643:
    movabs rax, 0x6ce141006cdf15
a_10d64d:
    mov qword ptr [rsp + 0x38], rax
a_10d652:
    movabs rax, 0x784120003cece1
a_10d65c:
    mov qword ptr [rsp + 0x158], rax
a_10d664:
    movabs rax, 0x2d265600233bd0
a_10d66e:
    mov qword ptr [rsp + 0x160], rax
a_10d676:
    movabs rax, 0x3cbbe9003cbbe0
a_10d680:
    mov qword ptr [rsp + 0x168], rax
a_10d688:
    movabs rax, 0x654c75003cbbf2
a_10d692:
    mov r12, rdi
a_10d695:
    mov qword ptr [rsp + 0x170], rax
a_10d69d:
    lea rdi, [rsp + 0x58]
a_10d6a2:
    movabs rax, 0x63cdb000654c8b
a_10d6ac:
    mov edx, 5
a_10d6b1:
    lea rsi, [rip + d_19aa87]
a_10d6b8:
    mov qword ptr [rsp + 0x178], rax
a_10d6c0:
    lea rbx, [rsp + 8]
a_10d6c5:
    mov dword ptr [rsp + 0x108], 0x41a2d0
a_10d6d0:
    mov dword ptr [rsp + 0x148], 0x3c1caf
a_10d6db:
    mov qword ptr [rsp + 0x188], 0x394690
a_10d6e7:
    mov qword ptr [rsp + 0x150], 0x4aa310
a_10d6f3:
    mov dword ptr [rsp + 0x180], 0x63cc90
a_10d6fe:
    mov dword ptr [rsp + 0x6c], 0x84e0
a_10d706:
    mov qword ptr [rsp + 0x48], 0x1a0900
a_10d70f:
    mov qword ptr [rsp + 0x50], 0xec8291
a_10d718:
    mov byte ptr [rsp + 0x68], 5
a_10d71d:
    call a_105fe7
a_10d722:
    movabs rax, 0x10c6ef0010c6d4
a_10d72c:
    lea rdi, [rsp + 0xa0]
a_10d734:
    mov qword ptr [rsp + 0x70], rax
a_10d739:
    movabs rax, 0x83564200189602
a_10d743:
    mov qword ptr [rsp + 0x78], rax
a_10d748:
    movabs rax, 0xa12b9200880492
a_10d752:
    mov qword ptr [rsp + 0x80], rax
a_10d75a:
    movabs rax, 0x25410700189630
a_10d764:
    mov qword ptr [rsp + 0x88], rax
a_10d76c:
    movabs rax, 0xa12bc000835670
a_10d776:
    mov qword ptr [rsp + 0x90], rax
a_10d77e:
    lea rsi, [rip + d_19aa8d]
a_10d785:
    movabs rax, 0x3efcf00033943e
a_10d78f:
    mov edx, 8
a_10d794:
    mov qword ptr [rsp + 0x98], rax
a_10d79c:
    mov byte ptr [rsp + 0xb0], 8
a_10d7a4:
    call a_105fe7
a_10d7a9:
    movabs rax, 0x606a0d009fb311
a_10d7b3:
    mov dword ptr [rsp + 0xb4], 0xfd2bf1
a_10d7be:
    mov qword ptr [rsp + 0xb8], rax
a_10d7c6:
    movabs rax, 0xdd2a6007268c9
a_10d7d0:
    mov qword ptr [rsp + 0xc0], rax
a_10d7d8:
    movabs rax, 0x3db69000dddd50
a_10d7e2:
    mov qword ptr [rsp + 0xc8], rax
a_10d7ea:
    movabs rax, 0x7ea1a0003decc0
a_10d7f4:
    mov qword ptr [rsp + 0xd0], rax
a_10d7fc:
    movabs rax, 0x149afd006d3d20
a_10d806:
    mov qword ptr [rsp + 0xd8], rax
a_10d80e:
    movabs rax, 0x3db6f800149bf0
a_10d818:
    mov qword ptr [rsp + 0xe0], rax
a_10d820:
    movabs rax, 0x43542000435420
a_10d82a:
    mov qword ptr [rsp + 0x190], rax
a_10d832:
    movabs rax, 0x13a4000435830
a_10d83c:
    mov qword ptr [rsp + 0x198], rax
a_10d844:
    movabs rax, 0x145700001fd20
a_10d84e:
    mov qword ptr [rsp + 0x1a0], rax
a_10d856:
    movabs rax, 0x1054000013a60
a_10d860:
    mov qword ptr [rsp + 0x1a8], rax
a_10d868:
    movabs rax, 0x13e8000014590
a_10d872:
    mov qword ptr [rsp + 0x1b0], rax
a_10d87a:
    movabs rax, 0x149b00000a0f0
a_10d884:
    mov qword ptr [rsp + 0x1b8], rax
a_10d88c:
    movabs rax, 0xeac000013f20
a_10d896:
    mov qword ptr [rsp + 0x1c0], rax
a_10d89e:
    mov rdi, r12
a_10d8a1:
    mov dword ptr [rsp + 0x1c8], 0x14a50
a_10d8ac:
    mov rsi, rbx
a_10d8af:
    mov ecx, 0x72
a_10d8b4:
    mov rax, r12
a_10d8b7:
    .byte 0xf3, 0xa5
a_10d8b9:
    add rsp, 0x1d8
a_10d8c0:
    pop rbx
a_10d8c1:
    pop r12
a_10d8c3:
    ret
