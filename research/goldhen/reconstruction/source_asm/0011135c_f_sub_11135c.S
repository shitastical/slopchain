/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11135c, "ax"
    .globl f_sub_11135c
f_sub_11135c:
    .globl a_11135c
a_11135c:
    endbr64
a_111360:
    push r12
a_111362:
    push rbx
a_111363:
    sub rsp, 0x1d8
a_11136a:
    movabs rax, 0x4ea12f004e8e48
a_111374:
    mov qword ptr [rsp + 0xe8], rax
a_11137c:
    movabs rax, 0x650430006885c0
a_111386:
    mov qword ptr [rsp + 0xf0], rax
a_11138e:
    movabs rax, 0x23b67f00650460
a_111398:
    mov qword ptr [rsp + 0xf8], rax
a_1113a0:
    mov eax, 0x90c3c031
a_1113a5:
    mov qword ptr [rsp + 0x110], rax
a_1113ad:
    movabs rax, 0x8bc9000080b8b
a_1113b7:
    mov qword ptr [rsp + 0x124], rax
a_1113bf:
    movabs rax, 0x1680510008bcb0
a_1113c9:
    mov qword ptr [rsp + 0x12c], rax
a_1113d1:
    movabs rax, 0x271703002716f7
a_1113db:
    mov qword ptr [rsp + 0x134], rax
a_1113e3:
    movabs rax, 0x27160e00271602
a_1113ed:
    mov qword ptr [rsp + 0x13c], rax
a_1113f5:
    movabs rax, 0x271baf00271ba3
a_1113ff:
    mov qword ptr [rsp + 0x144], rax
a_111407:
    movabs rax, 0x64488e0064473c
a_111411:
    mov qword ptr [rsp + 0x10], rax
a_111416:
    movabs rax, 0x645d0900645026
a_111420:
    mov qword ptr [rsp + 0x18], rax
a_111425:
    movabs rax, 0x642f680064232d
a_11142f:
    mov qword ptr [rsp + 0x20], rax
a_111434:
    movabs rax, 0x62084d00624a15
a_11143e:
    mov qword ptr [rsp + 0x28], rax
a_111443:
    movabs rax, 0x64ee3e0064e070
a_11144d:
    mov qword ptr [rsp + 0x30], rax
a_111452:
    movabs rax, 0x6c412a006c3ef9
a_11145c:
    mov qword ptr [rsp + 0x38], rax
a_111461:
    movabs rax, 0x767e300005f824
a_11146b:
    mov qword ptr [rsp + 0x158], rax
a_111473:
    movabs rax, 0x3ab7060008bc20
a_11147d:
    mov qword ptr [rsp + 0x160], rax
a_111485:
    movabs rax, 0x5c72a0005c721
a_11148f:
    mov qword ptr [rsp + 0x168], rax
a_111497:
    movabs rax, 0x6391950005c733
a_1114a1:
    mov r12, rdi
a_1114a4:
    mov qword ptr [rsp + 0x170], rax
a_1114ac:
    lea rdi, [rsp + 0x58]
a_1114b1:
    movabs rax, 0x626d30006391ab
a_1114bb:
    mov edx, 5
a_1114c0:
    lea rsi, [rip + d_19ab1d]
a_1114c7:
    mov qword ptr [rsp + 0x178], rax
a_1114cf:
    lea rbx, [rsp + 8]
a_1114d4:
    mov qword ptr [rsp + 0x100], 0x4ceb
a_1114e0:
    mov dword ptr [rsp + 0x108], 0x221b40
a_1114eb:
    mov qword ptr [rsp + 0x188], 0x255e10
a_1114f7:
    mov qword ptr [rsp + 0x150], 0x48d900
a_111503:
    mov dword ptr [rsp + 0x180], 0x626c10
a_11150e:
    mov dword ptr [rsp + 0x6c], 0x8380
a_111516:
    mov qword ptr [rsp + 0x48], 0x188c10
a_11151f:
    mov qword ptr [rsp + 0x50], 0xee55c1
a_111528:
    mov byte ptr [rsp + 0x68], 5
a_11152d:
    call a_105fe7
a_111532:
    movabs rax, 0x1003b60010039b
a_11153c:
    lea rdi, [rsp + 0xa0]
a_111544:
    mov qword ptr [rsp + 0x70], rax
a_111549:
    movabs rax, 0x8621d40016eaa4
a_111553:
    mov qword ptr [rsp + 0x78], rax
a_111558:
    movabs rax, 0xa27bd4008afbc2
a_111562:
    mov qword ptr [rsp + 0x80], rax
a_11156a:
    movabs rax, 0x249f7b0016ead2
a_111574:
    mov qword ptr [rsp + 0x88], rax
a_11157c:
    movabs rax, 0xa27c0200862202
a_111586:
    mov qword ptr [rsp + 0x90], rax
a_11158e:
    lea rsi, [rip + d_19ab23]
a_111595:
    movabs rax, 0x3d7aff0032079b
a_11159f:
    mov edx, 8
a_1115a4:
    mov qword ptr [rsp + 0x98], rax
a_1115ac:
    mov byte ptr [rsp + 0xb0], 8
a_1115b4:
    call a_105fe7
a_1115b9:
    movabs rax, 0x6180fd00a10a81
a_1115c3:
    mov dword ptr [rsp + 0xb4], 0xfd3211
a_1115ce:
    mov qword ptr [rsp + 0xb8], rax
a_1115d6:
    movabs rax, 0xd186600743299
a_1115e0:
    mov qword ptr [rsp + 0xc0], rax
a_1115e8:
    movabs rax, 0x3c5e4000db0b60
a_1115f2:
    mov qword ptr [rsp + 0xc8], rax
a_1115fa:
    movabs rax, 0x810fc0003c8540
a_111604:
    mov qword ptr [rsp + 0xd0], rax
a_11160c:
    movabs rax, 0x138da0006efec0
a_111616:
    mov qword ptr [rsp + 0xd8], rax
a_11161e:
    movabs rax, 0x3c5ea700138e90
a_111628:
    mov qword ptr [rsp + 0xe0], rax
a_111630:
    movabs rax, 0x8e4300008e430
a_11163a:
    mov qword ptr [rsp + 0x190], rax
a_111642:
    movabs rax, 0x136600008e830
a_11164c:
    mov qword ptr [rsp + 0x198], rax
a_111654:
    movabs rax, 0x14190000087f0
a_11165e:
    mov qword ptr [rsp + 0x1a0], rax
a_111666:
    movabs rax, 0x1a58000013680
a_111670:
    mov qword ptr [rsp + 0x1a8], rax
a_111678:
    movabs rax, 0x13aa0000141b0
a_111682:
    mov qword ptr [rsp + 0x1b0], rax
a_11168a:
    movabs rax, 0x145d0000204c0
a_111694:
    mov qword ptr [rsp + 0x1b8], rax
a_11169c:
    movabs rax, 0x1be1000013b40
a_1116a6:
    mov qword ptr [rsp + 0x1c0], rax
a_1116ae:
    mov rdi, r12
a_1116b1:
    mov dword ptr [rsp + 0x1c8], 0x14670
a_1116bc:
    mov rsi, rbx
a_1116bf:
    mov ecx, 0x72
a_1116c4:
    mov rax, r12
a_1116c7:
    .byte 0xf3, 0xa5
a_1116c9:
    add rsp, 0x1d8
a_1116d0:
    pop rbx
a_1116d1:
    pop r12
a_1116d3:
    ret
