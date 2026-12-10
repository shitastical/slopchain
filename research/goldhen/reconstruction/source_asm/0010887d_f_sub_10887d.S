/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_10887d, "ax"
    .globl f_sub_10887d
f_sub_10887d:
    .globl a_10887d
a_10887d:
    endbr64
a_108881:
    movabs rdx, 0x2fcbf0000001c0
a_10888b:
    movabs rcx, 0x1a4500001a4240
a_108895:
    movabs rsi, 0x2dde10001a4400
a_10889f:
    mov qword ptr [rdi], rdx
a_1088a2:
    mov qword ptr [rdi + 8], rcx
a_1088a6:
    movabs rdx, 0x948b0000482d0
a_1088b0:
    mov qword ptr [rdi + 0x10], rsi
a_1088b4:
    movabs rcx, 0x21dc6000245e30
a_1088be:
    movabs rsi, 0x29519000366400
a_1088c8:
    mov rax, rdi
a_1088cb:
    mov qword ptr [rdi + 0x18], rdx
a_1088cf:
    movabs rdx, 0x3578d000198080
a_1088d9:
    mov qword ptr [rdi + 0x20], rcx
a_1088dd:
    movabs rcx, 0x35792000357f10
a_1088e7:
    mov qword ptr [rdi + 0x28], rsi
a_1088eb:
    movabs rdi, 0xe33c0000e3200
a_1088f5:
    movabs rsi, 0x35c7300035a3d0
a_1088ff:
    mov qword ptr [rax + 0x30], rdi
a_108903:
    mov qword ptr [rax + 0x38], rdx
a_108907:
    movabs rdi, 0x358ad00035a990
a_108911:
    mov qword ptr [rax + 0x40], rcx
a_108915:
    movabs rdx, 0x3577f000357780
a_10891f:
    mov qword ptr [rax + 0x48], rsi
a_108923:
    movabs rcx, 0xc0660003838c0
a_10892d:
    movabs rsi, 0x43e3d0000c0720
a_108937:
    mov qword ptr [rax + 0x50], rdi
a_10893b:
    mov qword ptr [rax + 0x58], rdx
a_10893f:
    movabs rdi, 0x2de4b0002c5760
a_108949:
    mov qword ptr [rax + 0x60], rcx
a_10894d:
    movabs rdx, 0x313b30002ddf10
a_108957:
    mov qword ptr [rax + 0x68], rsi
a_10895b:
    movabs rcx, 0x2fcef0002bbff0
a_108965:
    movabs rsi, 0x279980002fce30
a_10896f:
    mov qword ptr [rax + 0x70], rdi
a_108973:
    mov qword ptr [rax + 0x78], rdx
a_108977:
    movabs rdi, 0x61d8a0002d1cc0
a_108981:
    mov qword ptr [rax + 0x80], rcx
a_108988:
    movabs rdx, 0x2deac0003c8080
a_108992:
    mov qword ptr [rax + 0x88], rsi
a_108999:
    movabs rcx, 0x625d90002decf0
a_1089a3:
    movabs rsi, 0x625960006260d0
a_1089ad:
    mov qword ptr [rax + 0x90], rdi
a_1089b4:
    mov qword ptr [rax + 0x98], rdx
a_1089bb:
    movabs rdi, 0x62ed600061af00
a_1089c5:
    mov qword ptr [rax + 0xa0], rcx
a_1089cc:
    movabs rdx, 0x6406e000643770
a_1089d6:
    mov qword ptr [rax + 0xa8], rsi
a_1089dd:
    movabs rcx, 0x63e96000642f30
a_1089e7:
    movabs rsi, 0x3d0eb00062f7b0
a_1089f1:
    mov qword ptr [rax + 0xb0], rdi
a_1089f8:
    mov qword ptr [rax + 0xb8], rdx
a_1089ff:
    movabs rdi, 0xc3eb0000c3140
a_108a09:
    mov qword ptr [rax + 0xc0], rcx
a_108a10:
    movabs rdx, 0xc3990000c3da0
a_108a1a:
    mov qword ptr [rax + 0xc8], rsi
a_108a21:
    movabs rcx, 0x22b6ad000337cd0
a_108a2b:
    movabs rsi, 0x637f90000790a0
a_108a35:
    mov qword ptr [rax + 0xd0], rdi
a_108a3c:
    mov qword ptr [rax + 0xd8], rdx
a_108a43:
    movabs rdi, 0x15415b00152cff8
a_108a4d:
    mov qword ptr [rax + 0xe0], rcx
a_108a54:
    movabs rdx, 0x111f830021ff130
a_108a5e:
    mov qword ptr [rax + 0xe8], rsi
a_108a65:
    movabs rcx, 0x22d0a9802116640
a_108a6f:
    movabs rsi, 0x266018001101760
a_108a79:
    mov qword ptr [rax + 0xf0], rdi
a_108a80:
    mov qword ptr [rax + 0xf8], rdx
a_108a87:
    movabs rdi, 0x21622dc0155cc48
a_108a91:
    mov qword ptr [rax + 0x100], rcx
a_108a98:
    movabs rdx, 0x264668800071a21
a_108aa2:
    mov qword ptr [rax + 0x108], rsi
a_108aa9:
    movabs rcx, 0x26606e80264c080
a_108ab3:
    movabs rsi, 0x2664000026606f8
a_108abd:
    mov qword ptr [rax + 0x110], rdi
a_108ac4:
    mov qword ptr [rax + 0x118], rdx
a_108acb:
    mov qword ptr [rax + 0x120], rcx
a_108ad2:
    mov qword ptr [rax + 0x128], rsi
a_108ad9:
    mov dword ptr [rax + 0x130], 0x2664808
a_108ae3:
    ret
