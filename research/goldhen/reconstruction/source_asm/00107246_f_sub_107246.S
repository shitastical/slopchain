/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_107246, "ax"
    .globl f_sub_107246
f_sub_107246:
    .globl a_107246
a_107246:
    endbr64
a_10724a:
    push r12
a_10724c:
    push rbx
a_10724d:
    sub rsp, 0x1d8
a_107254:
    movabs rax, 0x4ed9ce004ec908
a_10725e:
    mov qword ptr [rsp + 0xe8], rax
a_107266:
    movabs rax, 0x64a510006926e0
a_107270:
    mov qword ptr [rsp + 0xf0], rax
a_107278:
    movabs rax, 0x19025f0064a540
a_107282:
    mov qword ptr [rsp + 0xf8], rax
a_10728a:
    mov eax, 0x90c3c031
a_10728f:
    mov qword ptr [rsp + 0x110], rax
a_107297:
    movabs rax, 0xa5cd00039207b
a_1072a1:
    mov qword ptr [rsp + 0x124], rax
a_1072a9:
    movabs rax, 0xef2c1000a5cf0
a_1072b3:
    mov qword ptr [rsp + 0x12c], rax
a_1072bb:
    movabs rax, 0x472f7300472f67
a_1072c5:
    mov qword ptr [rsp + 0x134], rax
a_1072cd:
    movabs rax, 0x472e7e00472e72
a_1072d7:
    mov qword ptr [rsp + 0x13c], rax
a_1072df:
    movabs rax, 0x47341f00473413
a_1072e9:
    mov qword ptr [rsp + 0x144], rax
a_1072f1:
    movabs rax, 0x63a94e0063a7fc
a_1072fb:
    mov qword ptr [rsp + 0x10], rax
a_107300:
    movabs rax, 0x63bdc90063b0e6
a_10730a:
    mov qword ptr [rsp + 0x18], rax
a_10730f:
    movabs rax, 0x6408180063fbdd
a_107319:
    mov qword ptr [rsp + 0x20], rax
a_10731e:
    movabs rax, 0x6223dd00624d45
a_107328:
    mov qword ptr [rsp + 0x28], rax
a_10732d:
    movabs rax, 0x64bade0064ad10
a_107337:
    mov qword ptr [rsp + 0x30], rax
a_10733c:
    movabs rax, 0x68e6fa0068e4c9
a_107346:
    mov qword ptr [rsp + 0x38], rax
a_10734b:
    movabs rax, 0x765620003bf3a4
a_107355:
    mov qword ptr [rsp + 0x158], rax
a_10735d:
    movabs rax, 0x450e56000a5c60
a_107367:
    mov qword ptr [rsp + 0x160], rax
a_10736f:
    movabs rax, 0x3bc2aa003bc2a1
a_107379:
    mov qword ptr [rsp + 0x168], rax
a_107381:
    movabs rax, 0x636565003bc2b3
a_10738b:
    mov r12, rdi
a_10738e:
    mov qword ptr [rsp + 0x170], rax
a_107396:
    lea rdi, [rsp + 0x58]
a_10739b:
    movabs rax, 0x61ed200063657b
a_1073a5:
    mov edx, 5
a_1073aa:
    lea rsi, [rip + d_19a997]
a_1073b1:
    mov qword ptr [rsp + 0x178], rax
a_1073b9:
    lea rbx, [rsp + 8]
a_1073be:
    mov qword ptr [rsp + 0x100], 0x4ceb
a_1073ca:
    mov dword ptr [rsp + 0x108], 0x1bea40
a_1073d5:
    mov qword ptr [rsp + 0x188], 0x2af8d0
a_1073e1:
    mov qword ptr [rsp + 0x150], 0x48bf20
a_1073ed:
    mov dword ptr [rsp + 0x180], 0x61ec00
a_1073f8:
    mov dword ptr [rsp + 0x6c], 0x8260
a_107400:
    mov qword ptr [rsp + 0x48], 0x185e90
a_107409:
    mov qword ptr [rsp + 0x50], 0xec2282
a_107412:
    mov byte ptr [rsp + 0x68], 5
a_107417:
    call a_105fe7
a_10741c:
    movabs rax, 0xecb70000ecb55
a_107426:
    lea rdi, [rsp + 0xa0]
a_10742e:
    mov qword ptr [rsp + 0x70], rax
a_107433:
    movabs rax, 0x8594c40016b6a4
a_10743d:
    mov qword ptr [rsp + 0x78], rax
a_107442:
    movabs rax, 0xa080b4008a8602
a_10744c:
    mov qword ptr [rsp + 0x80], rax
a_107454:
    movabs rax, 0x247e5c0016b6d2
a_10745e:
    mov qword ptr [rsp + 0x88], rax
a_107466:
    movabs rax, 0xa080e2008594f2
a_107470:
    mov qword ptr [rsp + 0x90], rax
a_107478:
    lea rsi, [rip + d_19a99d]
a_10747f:
    movabs rax, 0x3d26bf0031b320
a_107489:
    mov edx, 8
a_10748e:
    mov qword ptr [rsp + 0x98], rax
a_107496:
    mov byte ptr [rsp + 0xb0], 8
a_10749e:
    call a_105fe7
a_1074a3:
    movabs rax, 0x60500d009f1601
a_1074ad:
    mov dword ptr [rsp + 0xb4], 0xfb08d9
a_1074b8:
    mov qword ptr [rsp + 0xb8], rax
a_1074c0:
    movabs rax, 0xcf8b600738329
a_1074ca:
    mov qword ptr [rsp + 0xc0], rax
a_1074d2:
    movabs rax, 0x3bf75000d91a00
a_1074dc:
    mov qword ptr [rsp + 0xc8], rax
a_1074e4:
    movabs rax, 0x80a700003c2a00
a_1074ee:
    mov qword ptr [rsp + 0xd0], rax
a_1074f6:
    movabs rax, 0x3bf7b700134a90
a_107500:
    mov qword ptr [rsp + 0xe0], rax
a_107508:
    movabs rax, 0x8a4300008a430
a_107512:
    mov qword ptr [rsp + 0x190], rax
a_10751a:
    movabs rax, 0x132f00008e830
a_107524:
    mov qword ptr [rsp + 0x198], rax
a_10752c:
    movabs rax, 0x13e2000014c20
a_107536:
    mov qword ptr [rsp + 0x1a0], rax
a_10753e:
    movabs rax, 0x106d000013310
a_107548:
    mov qword ptr [rsp + 0x1a8], rax
a_107550:
    movabs rax, 0x1373000013e40
a_10755a:
    mov qword ptr [rsp + 0x1b0], rax
a_107562:
    movabs rax, 0x1426000005800
a_10756c:
    mov qword ptr [rsp + 0x1b8], rax
a_107574:
    movabs rax, 0x22350000137d0
a_10757e:
    mov qword ptr [rsp + 0x1c0], rax
a_107586:
    mov rdi, r12
a_107589:
    mov qword ptr [rsp + 0xd8], 0x6dd520
a_107595:
    mov rsi, rbx
a_107598:
    mov dword ptr [rsp + 0x1c8], 0x14300
a_1075a3:
    mov ecx, 0x72
a_1075a8:
    mov rax, r12
a_1075ab:
    .byte 0xf3, 0xa5
a_1075ad:
    add rsp, 0x1d8
a_1075b4:
    pop rbx
a_1075b5:
    pop r12
a_1075b7:
    ret
