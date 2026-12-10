/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_113269, "ax"
    .globl f_sub_113269
f_sub_113269:
    .globl a_113269
a_113269:
    endbr64
a_11326d:
    push r12
a_11326f:
    push rbx
a_113270:
    sub rsp, 0x1d8
a_113277:
    movabs rax, 0x4ea06f004e9038
a_113281:
    mov qword ptr [rsp + 0xe8], rax
a_113289:
    movabs rax, 0x643ea0006aac00
a_113293:
    mov qword ptr [rsp + 0xf0], rax
a_11329b:
    movabs rax, 0x19fedf00643ed0
a_1132a5:
    mov qword ptr [rsp + 0xf8], rax
a_1132ad:
    mov eax, 0x90c3c031
a_1132b2:
    mov qword ptr [rsp + 0x110], rax
a_1132ba:
    movabs rax, 0x3260000196d3b
a_1132c4:
    mov qword ptr [rsp + 0x124], rax
a_1132cc:
    movabs rax, 0x124aa100032620
a_1132d6:
    mov qword ptr [rsp + 0x12c], rax
a_1132de:
    movabs rax, 0x201f1300201f07
a_1132e8:
    mov qword ptr [rsp + 0x134], rax
a_1132f0:
    movabs rax, 0x201e1e00201e12
a_1132fa:
    mov qword ptr [rsp + 0x13c], rax
a_113302:
    movabs rax, 0x2023bf002023b3
a_11330c:
    mov qword ptr [rsp + 0x144], rax
a_113314:
    movabs rax, 0x63923e006390ec
a_11331e:
    mov qword ptr [rsp + 0x10], rax
a_113323:
    movabs rax, 0x63a6b9006399d6
a_11332d:
    mov qword ptr [rsp + 0x18], rax
a_113332:
    movabs rax, 0x637028006363ed
a_11333c:
    mov qword ptr [rsp + 0x20], rax
a_113341:
    movabs rax, 0x61afad0061f495
a_11334b:
    mov qword ptr [rsp + 0x28], rax
a_113350:
    movabs rax, 0x646b9e00645dd0
a_11335a:
    mov qword ptr [rsp + 0x30], rax
a_11335f:
    movabs rax, 0x6a6c1a006a69e9
a_113369:
    mov qword ptr [rsp + 0x38], rax
a_11336e:
    movabs rax, 0x7603c00029ae74
a_113378:
    mov qword ptr [rsp + 0x158], rax
a_113380:
    movabs rax, 0x115ee600032590
a_11338a:
    mov qword ptr [rsp + 0x160], rax
a_113392:
    movabs rax, 0x297d7a00297d71
a_11339c:
    mov qword ptr [rsp + 0x168], rax
a_1133a4:
    movabs rax, 0x62fef500297d83
a_1133ae:
    mov r12, rdi
a_1133b1:
    mov qword ptr [rsp + 0x170], rax
a_1133b9:
    lea rdi, [rsp + 0x58]
a_1133be:
    movabs rax, 0x624fa00062ff0b
a_1133c8:
    mov edx, 5
a_1133cd:
    lea rsi, [rip + d_19ab68]
a_1133d4:
    mov qword ptr [rsp + 0x178], rax
a_1133dc:
    lea rbx, [rsp + 8]
a_1133e1:
    mov qword ptr [rsp + 0x100], 0x4ceb
a_1133ed:
    mov dword ptr [rsp + 0x108], 0x11960
a_1133f8:
    mov qword ptr [rsp + 0x188], 0x1b49f0
a_113404:
    mov qword ptr [rsp + 0x150], 0x48c820
a_113410:
    mov dword ptr [rsp + 0x180], 0x624e80
a_11341b:
    mov dword ptr [rsp + 0x6c], 0x8260
a_113423:
    mov qword ptr [rsp + 0x48], 0x185160
a_11342c:
    mov qword ptr [rsp + 0x50], 0xeeff41
a_113435:
    mov byte ptr [rsp + 0x68], 5
a_11343a:
    call a_105fe7
a_11343f:
    movabs rax, 0xea0d0000ea0b5
a_113449:
    lea rdi, [rsp + 0xa0]
a_113451:
    mov qword ptr [rsp + 0x70], rax
a_113456:
    movabs rax, 0x8630a40016cd64
a_113460:
    mov qword ptr [rsp + 0x78], rax
a_113465:
    movabs rax, 0xa122c4008b1ca2
a_11346f:
    mov qword ptr [rsp + 0x80], rax
a_113477:
    movabs rax, 0x24a35c0016cd92
a_113481:
    mov qword ptr [rsp + 0x88], rax
a_113489:
    movabs rax, 0xa122f2008630d2
a_113493:
    mov qword ptr [rsp + 0x90], rax
a_11349b:
    lea rsi, [rip + d_19ab6e]
a_1134a2:
    movabs rax, 0x3d4e9f0031d651
a_1134ac:
    mov edx, 8
a_1134b1:
    mov qword ptr [rsp + 0x98], rax
a_1134b9:
    mov byte ptr [rsp + 0xb0], 8
a_1134c1:
    call a_105fe7
a_1134c6:
    movabs rax, 0x610aed009fb811
a_1134d0:
    mov dword ptr [rsp + 0xb4], 0xfbd319
a_1134db:
    mov qword ptr [rsp + 0xb8], rax
a_1134e3:
    movabs rax, 0xcf77600741e09
a_1134ed:
    mov qword ptr [rsp + 0xc0], rax
a_1134f5:
    movabs rax, 0x3c1f3000d99b00
a_1134ff:
    mov qword ptr [rsp + 0xc8], rax
a_113507:
    movabs rax, 0x8142f0003c51e0
a_113511:
    mov qword ptr [rsp + 0xd0], rax
a_113519:
    movabs rax, 0x3c1f9700136160
a_113523:
    mov qword ptr [rsp + 0xe0], rax
a_11352b:
    movabs rax, 0x8a4300008a430
a_113535:
    mov qword ptr [rsp + 0x190], rax
a_11353d:
    movabs rax, 0x132f00008e830
a_113547:
    mov qword ptr [rsp + 0x198], rax
a_11354f:
    movabs rax, 0x13e200000aa60
a_113559:
    mov qword ptr [rsp + 0x1a0], rax
a_113561:
    movabs rax, 0x241e000013310
a_11356b:
    mov qword ptr [rsp + 0x1a8], rax
a_113573:
    movabs rax, 0x1373000013e40
a_11357d:
    mov qword ptr [rsp + 0x1b0], rax
a_113585:
    movabs rax, 0x1426000017160
a_11358f:
    mov qword ptr [rsp + 0x1b8], rax
a_113597:
    movabs rax, 0x7170000137d0
a_1135a1:
    mov qword ptr [rsp + 0x1c0], rax
a_1135a9:
    mov rdi, r12
a_1135ac:
    mov qword ptr [rsp + 0xd8], 0x6e8e20
a_1135b8:
    mov rsi, rbx
a_1135bb:
    mov dword ptr [rsp + 0x1c8], 0x14300
a_1135c6:
    mov ecx, 0x72
a_1135cb:
    mov rax, r12
a_1135ce:
    .byte 0xf3, 0xa5
a_1135d0:
    add rsp, 0x1d8
a_1135d7:
    pop rbx
a_1135d8:
    pop r12
a_1135da:
    ret
