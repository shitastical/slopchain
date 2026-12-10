/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1094ed, "ax"
    .globl f_sub_1094ed
f_sub_1094ed:
    .globl a_1094ed
a_1094ed:
    endbr64
a_1094f1:
    movabs rdx, 0x2e03e0000001c0
a_1094fb:
    movabs rcx, 0x97e000009520
a_109505:
    movabs rsi, 0x2bd480000096e0
a_10950f:
    mov qword ptr [rdi], rdx
a_109512:
    mov qword ptr [rdi + 8], rcx
a_109516:
    movabs rdx, 0x3942a0001fa140
a_109520:
    mov qword ptr [rdi + 0x10], rsi
a_109524:
    movabs rcx, 0x36ab30004659e0
a_10952e:
    movabs rsi, 0x4c6c000140250
a_109538:
    mov rax, rdi
a_10953b:
    mov qword ptr [rdi + 0x18], rdx
a_10953f:
    movabs rdx, 0x2f70b0003a1d70
a_109549:
    mov qword ptr [rdi + 0x20], rcx
a_10954d:
    movabs rcx, 0x2f7100002f76f0
a_109557:
    mov qword ptr [rdi + 0x28], rsi
a_10955b:
    movabs rdi, 0xa3a00000a3840
a_109565:
    movabs rsi, 0x2fbf10002f9bb0
a_10956f:
    mov qword ptr [rax + 0x30], rdi
a_109573:
    mov qword ptr [rax + 0x38], rdx
a_109577:
    movabs rdi, 0x2f82b0002fa170
a_109581:
    mov qword ptr [rax + 0x40], rcx
a_109585:
    movabs rdx, 0x2f6fd0002f6f60
a_10958f:
    mov qword ptr [rax + 0x48], rsi
a_109593:
    movabs rcx, 0x1dffe000365fa0
a_10959d:
    movabs rsi, 0x224110001e00a0
a_1095a7:
    mov qword ptr [rax + 0x50], rdi
a_1095ab:
    mov qword ptr [rax + 0x58], rdx
a_1095af:
    movabs rdi, 0x2bdb200021cc50
a_1095b9:
    mov qword ptr [rax + 0x60], rcx
a_1095bd:
    movabs rdx, 0x3c6310002bd580
a_1095c7:
    mov qword ptr [rax + 0x68], rsi
a_1095cb:
    movabs rcx, 0x2e06e0003a8250
a_1095d5:
    movabs rsi, 0xf0060002e0620
a_1095df:
    mov qword ptr [rax + 0x70], rdi
a_1095e3:
    mov qword ptr [rax + 0x78], rdx
a_1095e7:
    movabs rdi, 0x6266e0001f8d40
a_1095f1:
    mov qword ptr [rax + 0x80], rcx
a_1095f8:
    movabs rdx, 0x340e300021bc00
a_109602:
    mov qword ptr [rax + 0x88], rsi
a_109609:
    movabs rcx, 0x62b03000341060
a_109613:
    movabs rsi, 0x62ac000062b370
a_10961d:
    mov qword ptr [rax + 0x90], rdi
a_109624:
    mov qword ptr [rax + 0x98], rdx
a_10962b:
    movabs rdi, 0x6247400061bfa0
a_109635:
    mov qword ptr [rax + 0xa0], rcx
a_10963c:
    movabs rdx, 0x63f8c00063cfb0
a_109646:
    mov qword ptr [rax + 0xa8], rsi
a_10964d:
    movabs rcx, 0x63db400063c770
a_109657:
    movabs rsi, 0x3b2d800062f960
a_109661:
    mov qword ptr [rax + 0xb0], rdi
a_109668:
    mov qword ptr [rax + 0xb8], rdx
a_10966f:
    movabs rdi, 0x1d45e0001d3870
a_109679:
    mov qword ptr [rax + 0xc0], rcx
a_109680:
    movabs rdx, 0x1d40c0001d44d0
a_10968a:
    mov qword ptr [rax + 0xc8], rsi
a_109691:
    movabs rcx, 0x22d1f300046f990
a_10969b:
    movabs rsi, 0x6382b0001d9fe0
a_1096a5:
    mov qword ptr [rax + 0xd0], rdi
a_1096ac:
    mov qword ptr [rax + 0xd8], rdx
a_1096b3:
    movabs rdi, 0x1520d0001a47f40
a_1096bd:
    mov qword ptr [rax + 0xe0], rcx
a_1096c4:
    movabs rdx, 0x111fa18022d1d50
a_1096ce:
    mov qword ptr [rax + 0xe8], rsi
a_1096d5:
    movabs rcx, 0x1b2853802136e90
a_1096df:
    movabs rsi, 0x26542c001102b70
a_1096e9:
    mov qword ptr [rax + 0xf0], rdi
a_1096f0:
    mov qword ptr [rax + 0xf8], rdx
a_1096f7:
    movabs rdi, 0x21d278c0153d6c8
a_109701:
    mov qword ptr [rax + 0x100], rcx
a_109708:
    movabs rdx, 0x264735000047b31
a_109712:
    mov qword ptr [rax + 0x108], rsi
a_109719:
    movabs rcx, 0x26680400265c080
a_109723:
    movabs rsi, 0x266c00002668050
a_10972d:
    mov qword ptr [rax + 0x110], rdi
a_109734:
    mov qword ptr [rax + 0x118], rdx
a_10973b:
    mov qword ptr [rax + 0x120], rcx
a_109742:
    mov qword ptr [rax + 0x128], rsi
a_109749:
    mov dword ptr [rax + 0x130], 0x266c808
a_109753:
    ret
