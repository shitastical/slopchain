/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_110460, "ax"
    .globl f_sub_110460
f_sub_110460:
    .globl a_110460
a_110460:
    endbr64
a_110464:
    movabs rdx, 0x15d570000001c0
a_11046e:
    movabs rcx, 0xb5d00000b5a40
a_110478:
    movabs rsi, 0x3a40f0000b5c00
a_110482:
    mov qword ptr [rdi], rdx
a_110485:
    mov qword ptr [rdi + 8], rcx
a_110489:
    movabs rdx, 0x20f280003d6710
a_110493:
    mov qword ptr [rdi + 0x10], rsi
a_110497:
    movabs rcx, 0x270c40002199a0
a_1104a1:
    movabs rsi, 0x3924400027c590
a_1104ab:
    mov rax, rdi
a_1104ae:
    mov qword ptr [rdi + 0x18], rdx
a_1104b2:
    movabs rdx, 0x1486d00040b420
a_1104bc:
    mov qword ptr [rdi + 0x20], rcx
a_1104c0:
    movabs rcx, 0x14872000148d10
a_1104ca:
    mov qword ptr [rdi + 0x28], rsi
a_1104ce:
    movabs rdi, 0x2bb0d0002baf10
a_1104d8:
    movabs rsi, 0x14d5100014b1d0
a_1104e2:
    mov qword ptr [rax + 0x30], rdi
a_1104e6:
    mov qword ptr [rax + 0x38], rdx
a_1104ea:
    movabs rdi, 0x1498d00014b790
a_1104f4:
    mov qword ptr [rax + 0x40], rcx
a_1104f8:
    movabs rdx, 0x1485f000148580
a_110502:
    mov qword ptr [rax + 0x48], rsi
a_110506:
    movabs rcx, 0x81d2000131b50
a_110510:
    movabs rsi, 0x1ed3d000081de0
a_11051a:
    mov qword ptr [rax + 0x50], rdi
a_11051e:
    mov qword ptr [rax + 0x58], rdx
a_110522:
    movabs rdi, 0x3a479000456420
a_11052c:
    mov qword ptr [rax + 0x60], rcx
a_110530:
    movabs rdx, 0x3cf6d0003a41f0
a_11053a:
    mov qword ptr [rax + 0x68], rsi
a_11053e:
    movabs rcx, 0x15d87000156e00
a_110548:
    movabs rsi, 0x1bf100015d7b0
a_110552:
    mov qword ptr [rax + 0x70], rdi
a_110556:
    mov qword ptr [rax + 0x78], rdx
a_11055a:
    movabs rdi, 0x6295b000073d90
a_110564:
    mov qword ptr [rax + 0x80], rcx
a_11056b:
    movabs rdx, 0x2639a000487240
a_110575:
    mov qword ptr [rax + 0x88], rsi
a_11057c:
    movabs rcx, 0x620d0000263bd0
a_110586:
    movabs rsi, 0x6208d000621040
a_110590:
    mov qword ptr [rax + 0x90], rdi
a_110597:
    mov qword ptr [rax + 0x98], rdx
a_11059e:
    movabs rdi, 0x62ee900061b030
a_1105a8:
    mov qword ptr [rax + 0xa0], rcx
a_1105af:
    movabs rdx, 0x640030006421d0
a_1105b9:
    mov qword ptr [rax + 0xa8], rsi
a_1105c0:
    movabs rcx, 0x63e2b000641990
a_1105ca:
    movabs rsi, 0x2936900062f8e0
a_1105d4:
    mov qword ptr [rax + 0xb0], rdi
a_1105db:
    mov qword ptr [rax + 0xb8], rdx
a_1105e2:
    movabs rdi, 0x1138000010610
a_1105ec:
    mov qword ptr [rax + 0xc0], rcx
a_1105f3:
    movabs rdx, 0x10e6000011270
a_1105fd:
    mov qword ptr [rax + 0xc8], rsi
a_110604:
    movabs rcx, 0x1bd77b8000db870
a_11060e:
    movabs rsi, 0x6380c0001cea20
a_110618:
    mov qword ptr [rax + 0xd0], rdi
a_11061f:
    mov qword ptr [rax + 0xd8], rdx
a_110626:
    movabs rdi, 0x1528ff00153ae88
a_110630:
    mov qword ptr [rax + 0xe0], rcx
a_110637:
    movabs rdx, 0x111a8f001c64228
a_110641:
    mov qword ptr [rax + 0xe8], rsi
a_110648:
    movabs rcx, 0x1bd72d801c66150
a_110652:
    movabs rsi, 0x264c040010fc5c0
a_11065c:
    mov qword ptr [rax + 0xf0], rdi
a_110663:
    mov qword ptr [rax + 0xf8], rdx
a_11066a:
    movabs rdi, 0x1c3d48c01583618
a_110674:
    mov qword ptr [rax + 0x100], rcx
a_11067b:
    movabs rdx, 0x2646238000c810d
a_110685:
    mov qword ptr [rax + 0x108], rsi
a_11068c:
    movabs rcx, 0x26500780266ca40
a_110696:
    movabs rsi, 0x265400002650088
a_1106a0:
    mov qword ptr [rax + 0x110], rdi
a_1106a7:
    mov qword ptr [rax + 0x118], rdx
a_1106ae:
    mov qword ptr [rax + 0x120], rcx
a_1106b5:
    mov qword ptr [rax + 0x128], rsi
a_1106bc:
    mov dword ptr [rax + 0x130], 0x2654808
a_1106c6:
    ret
