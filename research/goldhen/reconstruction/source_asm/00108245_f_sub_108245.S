/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_108245, "ax"
    .globl f_sub_108245
f_sub_108245:
    .globl a_108245
a_108245:
    endbr64
a_108249:
    movabs rdx, 0x2fcbd0000001c0
a_108253:
    movabs rcx, 0x1a44e0001a4220
a_10825d:
    movabs rsi, 0x2dddf0001a43e0
a_108267:
    mov qword ptr [rdi], rdx
a_10826a:
    mov qword ptr [rdi + 8], rcx
a_10826e:
    movabs rdx, 0x948b0000482d0
a_108278:
    mov qword ptr [rdi + 0x10], rsi
a_10827c:
    movabs rcx, 0x21dc4000245e10
a_108286:
    movabs rsi, 0x295170003663e0
a_108290:
    mov rax, rdi
a_108293:
    mov qword ptr [rdi + 0x18], rdx
a_108297:
    movabs rdx, 0x3578b000198060
a_1082a1:
    mov qword ptr [rdi + 0x20], rcx
a_1082a5:
    movabs rcx, 0x35790000357ef0
a_1082af:
    mov qword ptr [rdi + 0x28], rsi
a_1082b3:
    movabs rdi, 0xe33c0000e3200
a_1082bd:
    movabs rsi, 0x35c7100035a3b0
a_1082c7:
    mov qword ptr [rax + 0x30], rdi
a_1082cb:
    mov qword ptr [rax + 0x38], rdx
a_1082cf:
    movabs rdi, 0x358ab00035a970
a_1082d9:
    mov qword ptr [rax + 0x40], rcx
a_1082dd:
    movabs rdx, 0x3577d000357760
a_1082e7:
    mov qword ptr [rax + 0x48], rsi
a_1082eb:
    movabs rcx, 0xc0660003838a0
a_1082f5:
    movabs rsi, 0x43e440000c0720
a_1082ff:
    mov qword ptr [rax + 0x50], rdi
a_108303:
    mov qword ptr [rax + 0x58], rdx
a_108307:
    movabs rdi, 0x2de490002c5740
a_108311:
    mov qword ptr [rax + 0x60], rcx
a_108315:
    movabs rdx, 0x313b10002ddef0
a_10831f:
    mov qword ptr [rax + 0x68], rsi
a_108323:
    movabs rcx, 0x2fced0002bbfd0
a_10832d:
    movabs rsi, 0x279960002fce10
a_108337:
    mov qword ptr [rax + 0x70], rdi
a_10833b:
    mov qword ptr [rax + 0x78], rdx
a_10833f:
    movabs rdi, 0x61d900002d1ca0
a_108349:
    mov qword ptr [rax + 0x80], rcx
a_108350:
    movabs rdx, 0x2deaa0003c8060
a_10835a:
    mov qword ptr [rax + 0x88], rsi
a_108361:
    movabs rcx, 0x625df0002decd0
a_10836b:
    movabs rsi, 0x6259c000626130
a_108375:
    mov qword ptr [rax + 0x90], rdi
a_10837c:
    mov qword ptr [rax + 0x98], rdx
a_108383:
    movabs rdi, 0x62edc00061af60
a_10838d:
    mov qword ptr [rax + 0xa0], rcx
a_108394:
    movabs rdx, 0x640740006437d0
a_10839e:
    mov qword ptr [rax + 0xa8], rsi
a_1083a5:
    movabs rcx, 0x63e9c000642f90
a_1083af:
    movabs rsi, 0x3d0e900062f810
a_1083b9:
    mov qword ptr [rax + 0xb0], rdi
a_1083c0:
    mov qword ptr [rax + 0xb8], rdx
a_1083c7:
    movabs rdi, 0xc3eb0000c3140
a_1083d1:
    mov qword ptr [rax + 0xc0], rcx
a_1083d8:
    movabs rdx, 0xc3990000c3da0
a_1083e2:
    mov qword ptr [rax + 0xc8], rsi
a_1083e9:
    movabs rcx, 0x22b6ad000337cb0
a_1083f3:
    movabs rsi, 0x637ff0000790a0
a_1083fd:
    mov qword ptr [rax + 0xd0], rdi
a_108404:
    mov qword ptr [rax + 0xd8], rdx
a_10840b:
    movabs rdi, 0x15415b00152cff8
a_108415:
    mov qword ptr [rax + 0xe0], rcx
a_10841c:
    movabs rdx, 0x111f830021ff130
a_108426:
    mov qword ptr [rax + 0xe8], rsi
a_10842d:
    movabs rcx, 0x22d0a9802116640
a_108437:
    movabs rsi, 0x266018001101760
a_108441:
    mov qword ptr [rax + 0xf0], rdi
a_108448:
    mov qword ptr [rax + 0xf8], rdx
a_10844f:
    movabs rdi, 0x21622dc0155cc48
a_108459:
    mov qword ptr [rax + 0x100], rcx
a_108460:
    movabs rdx, 0x264668800071a21
a_10846a:
    mov qword ptr [rax + 0x108], rsi
a_108471:
    movabs rcx, 0x26606e80264c080
a_10847b:
    movabs rsi, 0x2664000026606f8
a_108485:
    mov qword ptr [rax + 0x110], rdi
a_10848c:
    mov qword ptr [rax + 0x118], rdx
a_108493:
    mov qword ptr [rax + 0x120], rcx
a_10849a:
    mov qword ptr [rax + 0x128], rsi
a_1084a1:
    mov dword ptr [rax + 0x130], 0x2664808
a_1084ab:
    ret
