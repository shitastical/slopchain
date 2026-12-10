/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1075e1, "ax"
    .globl f_sub_1075e1
f_sub_1075e1:
    .globl a_1075e1
a_1075e1:
    endbr64
a_1075e5:
    movabs rdx, 0x450e80000001c0
a_1075ef:
    movabs rcx, 0x36e3e00036e120
a_1075f9:
    movabs rsi, 0xd73700036e2e0
a_107603:
    mov qword ptr [rdi], rdx
a_107606:
    mov qword ptr [rdi + 8], rcx
a_10760a:
    movabs rdx, 0x2a0200000d090
a_107614:
    mov qword ptr [rdi + 0x10], rsi
a_107618:
    movabs rcx, 0x160da000428960
a_107622:
    movabs rsi, 0x3384e0003fd7c0
a_10762c:
    mov rax, rdi
a_10762f:
    mov qword ptr [rdi + 0x18], rdx
a_107633:
    movabs rdx, 0x4762d00045d6d0
a_10763d:
    mov qword ptr [rdi + 0x20], rcx
a_107641:
    movabs rcx, 0x47632000476910
a_10764b:
    mov qword ptr [rdi + 0x28], rsi
a_10764f:
    movabs rdi, 0x97960000977a0
a_107659:
    movabs rsi, 0x47b11000478dd0
a_107663:
    mov qword ptr [rax + 0x30], rdi
a_107667:
    mov qword ptr [rax + 0x38], rdx
a_10766b:
    movabs rdi, 0x4774d000479390
a_107675:
    mov qword ptr [rax + 0x40], rcx
a_107679:
    movabs rdx, 0x4761f000476180
a_107683:
    mov qword ptr [rax + 0x48], rsi
a_107687:
    movabs rcx, 0x300a80004244a0
a_107691:
    movabs rsi, 0xed02000300b40
a_10769b:
    mov qword ptr [rax + 0x50], rdi
a_10769f:
    mov qword ptr [rax + 0x58], rdx
a_1076a3:
    movabs rdi, 0xd7a10002fdb20
a_1076ad:
    mov qword ptr [rax + 0x60], rcx
a_1076b1:
    movabs rdx, 0x1ddda0000d7470
a_1076bb:
    mov qword ptr [rax + 0x68], rsi
a_1076bf:
    movabs rcx, 0x45118000465e10
a_1076c9:
    movabs rsi, 0x1d4950004510c0
a_1076d3:
    mov qword ptr [rax + 0x70], rdi
a_1076d7:
    mov qword ptr [rax + 0x78], rdx
a_1076db:
    movabs rdi, 0x622f5000441bb0
a_1076e5:
    mov qword ptr [rax + 0x80], rcx
a_1076ec:
    movabs rdx, 0x33ee6000350360
a_1076f6:
    mov qword ptr [rax + 0x88], rsi
a_1076fd:
    movabs rcx, 0x6256700033f090
a_107707:
    movabs rsi, 0x625240006259b0
a_107711:
    mov qword ptr [rax + 0x90], rdi
a_107718:
    mov qword ptr [rax + 0x98], rdx
a_10771f:
    movabs rdi, 0x6229100061b3c0
a_107729:
    mov qword ptr [rax + 0xa0], rcx
a_107730:
    movabs rdx, 0x63dc3000644430
a_10773a:
    mov qword ptr [rax + 0xa8], rsi
a_107741:
    movabs rcx, 0x63beb000643bf0
a_10774b:
    movabs rsi, 0x1f452000630550
a_107755:
    mov qword ptr [rax + 0xb0], rdi
a_10775c:
    mov qword ptr [rax + 0xb8], rdx
a_107763:
    movabs rdi, 0x3ac200003ab490
a_10776d:
    mov qword ptr [rax + 0xc0], rcx
a_107774:
    movabs rdx, 0x3abce0003ac0f0
a_10777e:
    mov qword ptr [rax + 0xc8], rsi
a_107785:
    movabs rcx, 0x1b240580000aaf0
a_10778f:
    movabs rsi, 0x63765000489a30
a_107799:
    mov qword ptr [rax + 0xd0], rdi
a_1077a0:
    mov qword ptr [rax + 0xd8], rdx
a_1077a7:
    movabs rdi, 0x1a5fe3001a3bca0
a_1077b1:
    mov qword ptr [rax + 0xe0], rcx
a_1077b8:
    movabs rdx, 0x111b910022a9250
a_1077c2:
    mov qword ptr [rax + 0xe8], rsi
a_1077c9:
    movabs rcx, 0x2269f3001bf81f0
a_1077d3:
    movabs rsi, 0x26796c0011029c0
a_1077dd:
    mov qword ptr [rax + 0xf0], rdi
a_1077e4:
    mov qword ptr [rax + 0xf8], rdx
a_1077eb:
    movabs rdi, 0x1c6c85c01541e78
a_1077f5:
    mov qword ptr [rax + 0x100], rcx
a_1077fc:
    movabs rdx, 0x2646ca800050ded
a_107806:
    mov qword ptr [rax + 0x108], rsi
a_10780d:
    movabs rcx, 0x26608580265c310
a_107817:
    movabs rsi, 0x266400002660868
a_107821:
    mov qword ptr [rax + 0x110], rdi
a_107828:
    mov qword ptr [rax + 0x118], rdx
a_10782f:
    mov qword ptr [rax + 0x120], rcx
a_107836:
    mov qword ptr [rax + 0x128], rsi
a_10783d:
    mov dword ptr [rax + 0x130], 0x2664808
a_107847:
    ret
