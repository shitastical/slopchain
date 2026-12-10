/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_10e558, "ax"
    .globl f_sub_10e558
f_sub_10e558:
    .globl a_10e558
a_10e558:
    endbr64
a_10e55c:
    movabs rdx, 0x26f740000001c0
a_10e566:
    movabs rcx, 0x1d69a0001d6680
a_10e570:
    movabs rsi, 0x28f800001d6870
a_10e57a:
    mov qword ptr [rdi], rdx
a_10e57d:
    mov qword ptr [rdi + 8], rcx
a_10e581:
    movabs rdx, 0x31d2500008d6f0
a_10e58b:
    mov qword ptr [rdi + 0x10], rsi
a_10e58f:
    movabs rcx, 0x2e8bc0001753e0
a_10e599:
    movabs rsi, 0x47ab6000086e80
a_10e5a3:
    mov rax, rdi
a_10e5a6:
    mov qword ptr [rdi + 0x18], rdx
a_10e5aa:
    movabs rdx, 0x2fc430000d28e0
a_10e5b4:
    mov qword ptr [rdi + 0x20], rcx
a_10e5b8:
    movabs rcx, 0x2fc480002fca70
a_10e5c2:
    mov qword ptr [rdi + 0x28], rsi
a_10e5c6:
    movabs rdi, 0xd17c0000d1600
a_10e5d0:
    movabs rsi, 0x3012f0002fefa0
a_10e5da:
    mov qword ptr [rax + 0x30], rdi
a_10e5de:
    mov qword ptr [rax + 0x38], rdx
a_10e5e2:
    movabs rdi, 0x2fd640002ff560
a_10e5ec:
    mov qword ptr [rax + 0x40], rcx
a_10e5f0:
    movabs rdx, 0x2fc350002fc2e0
a_10e5fa:
    mov qword ptr [rax + 0x48], rsi
a_10e5fe:
    movabs rcx, 0x4a526000361310
a_10e608:
    movabs rsi, 0xd3670004a5350
a_10e612:
    mov qword ptr [rax + 0x50], rdi
a_10e616:
    mov qword ptr [rax + 0x58], rdx
a_10e61a:
    movabs rdi, 0x28fea0003b0250
a_10e624:
    mov qword ptr [rax + 0x60], rcx
a_10e628:
    movabs rdx, 0xbf6700028f900
a_10e632:
    mov qword ptr [rax + 0x68], rsi
a_10e636:
    movabs rcx, 0x26fa400021b800
a_10e640:
    movabs rsi, 0x459fb00026f980
a_10e64a:
    mov qword ptr [rax + 0x70], rdi
a_10e64e:
    mov qword ptr [rax + 0x78], rdx
a_10e652:
    movabs rdi, 0x63f10000274740
a_10e65c:
    mov qword ptr [rax + 0x80], rcx
a_10e663:
    movabs rdx, 0x21f810001517f0
a_10e66d:
    mov qword ptr [rax + 0x88], rsi
a_10e674:
    movabs rcx, 0x643b200021fa40
a_10e67e:
    movabs rsi, 0x6436f000643e80
a_10e688:
    mov qword ptr [rax + 0x90], rdi
a_10e68f:
    mov qword ptr [rax + 0x98], rdx
a_10e696:
    movabs rdi, 0x63e3e000634a40
a_10e6a0:
    mov qword ptr [rax + 0xa0], rcx
a_10e6a7:
    movabs rdx, 0x657a300065c8e0
a_10e6b1:
    mov qword ptr [rax + 0xa8], rsi
a_10e6b8:
    movabs rcx, 0x655c500065c090
a_10e6c2:
    movabs rsi, 0x364d800064a1a0
a_10e6cc:
    mov qword ptr [rax + 0xb0], rdi
a_10e6d3:
    mov qword ptr [rax + 0xb8], rdx
a_10e6da:
    movabs rdi, 0xe6700000d8f0
a_10e6e4:
    mov qword ptr [rax + 0xc0], rcx
a_10e6eb:
    movabs rdx, 0xe1400000e550
a_10e6f5:
    mov qword ptr [rax + 0xc8], rsi
a_10e6fc:
    movabs rcx, 0x213c7c00012d8d0
a_10e706:
    movabs rsi, 0x651b20002a1530
a_10e710:
    mov qword ptr [rax + 0xd0], rdi
a_10e717:
    mov qword ptr [rax + 0xd8], rdx
a_10e71e:
    movabs rdi, 0x1556da001564910
a_10e728:
    mov qword ptr [rax + 0xe0], rcx
a_10e72f:
    movabs rdx, 0x113b728021405b8
a_10e739:
    mov qword ptr [rax + 0xe8], rsi
a_10e740:
    movabs rcx, 0x213c82801b463e0
a_10e74a:
    movabs rsi, 0x268090001122340
a_10e754:
    mov qword ptr [rax + 0xf0], rdi
a_10e75b:
    mov qword ptr [rax + 0xf8], rdx
a_10e762:
    movabs rdi, 0x216212c015a8fc8
a_10e76c:
    mov qword ptr [rax + 0x100], rcx
a_10e773:
    movabs rdx, 0x26626480001f842
a_10e77d:
    mov qword ptr [rax + 0x108], rsi
a_10e784:
    movabs rcx, 0x26842380267c040
a_10e78e:
    movabs rsi, 0x268800002684248
a_10e798:
    mov qword ptr [rax + 0x110], rdi
a_10e79f:
    mov qword ptr [rax + 0x118], rdx
a_10e7a6:
    mov qword ptr [rax + 0x120], rcx
a_10e7ad:
    mov qword ptr [rax + 0x128], rsi
a_10e7b4:
    mov dword ptr [rax + 0x130], 0x2688808
a_10e7be:
    ret
