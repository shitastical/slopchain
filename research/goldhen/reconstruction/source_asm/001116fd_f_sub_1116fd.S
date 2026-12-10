/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1116fd, "ax"
    .globl f_sub_1116fd
f_sub_1116fd:
    .globl a_1116fd
a_1116fd:
    endbr64
a_111701:
    movabs rdx, 0xb79e0000001c0
a_11170b:
    movabs rcx, 0x301a70003017b0
a_111715:
    movabs rsi, 0x27113000301970
a_11171f:
    mov qword ptr [rdi], rdx
a_111722:
    mov qword ptr [rdi + 8], rcx
a_111726:
    movabs rdx, 0x271aa000149670
a_111730:
    mov qword ptr [rdi + 0x10], rsi
a_111734:
    movabs rcx, 0x30f0f00037a070
a_11173e:
    movabs rsi, 0x1ed62000451da0
a_111748:
    mov rax, rdi
a_11174b:
    mov qword ptr [rdi + 0x18], rdx
a_11174f:
    movabs rdx, 0x7bb800029a000
a_111759:
    mov qword ptr [rdi + 0x20], rcx
a_11175d:
    movabs rcx, 0x7bbd00007c1c0
a_111767:
    mov qword ptr [rdi + 0x28], rsi
a_11176b:
    movabs rdi, 0x43c6f00043c530
a_111775:
    movabs rsi, 0x809c00007e680
a_11177f:
    mov qword ptr [rax + 0x30], rdi
a_111783:
    mov qword ptr [rax + 0x38], rdx
a_111787:
    movabs rdi, 0x7cd800007ec40
a_111791:
    mov qword ptr [rax + 0x40], rcx
a_111795:
    movabs rdx, 0x7baa00007ba30
a_11179f:
    mov qword ptr [rax + 0x48], rsi
a_1117a3:
    movabs rcx, 0x2193a00041ca70
a_1117ad:
    movabs rsi, 0xf832000219460
a_1117b7:
    mov qword ptr [rax + 0x50], rdi
a_1117bb:
    mov qword ptr [rax + 0x58], rdx
a_1117bf:
    movabs rdi, 0x2717d0004859b0
a_1117c9:
    mov qword ptr [rax + 0x60], rcx
a_1117cd:
    movabs rdx, 0x12470000271230
a_1117d7:
    mov qword ptr [rax + 0x68], rsi
a_1117db:
    movabs rcx, 0xb7ce00041c2f0
a_1117e5:
    movabs rsi, 0x39fd30000b7c20
a_1117ef:
    mov qword ptr [rax + 0x70], rdi
a_1117f3:
    mov qword ptr [rax + 0x78], rdx
a_1117f7:
    movabs rdi, 0x62329000442f80
a_111801:
    mov qword ptr [rax + 0x80], rcx
a_111808:
    movabs rdx, 0x1ff000004607b0
a_111812:
    mov qword ptr [rax + 0x88], rsi
a_111819:
    movabs rcx, 0x61d650001ff230
a_111823:
    movabs rsi, 0x61d2200061d990
a_11182d:
    mov qword ptr [rax + 0x90], rdi
a_111834:
    mov qword ptr [rax + 0x98], rdx
a_11183b:
    movabs rdi, 0x6229300061ae90
a_111845:
    mov qword ptr [rax + 0xa0], rcx
a_11184c:
    movabs rdx, 0x63fc20006421a0
a_111856:
    mov qword ptr [rax + 0xa8], rsi
a_11185d:
    movabs rcx, 0x63dea000641960
a_111867:
    movabs rsi, 0x8bcd00062ec00
a_111871:
    mov qword ptr [rax + 0xb0], rdi
a_111878:
    mov qword ptr [rax + 0xb8], rdx
a_11187f:
    movabs rdi, 0x97750000969e0
a_111889:
    mov qword ptr [rax + 0xc0], rcx
a_111890:
    movabs rdx, 0x9723000097640
a_11189a:
    mov qword ptr [rax + 0xc8], rsi
a_1118a1:
    movabs rcx, 0x21ed128002d6b30
a_1118ab:
    movabs rsi, 0x6371200016cf40
a_1118b5:
    mov qword ptr [rax + 0xd0], rdi
a_1118bc:
    mov qword ptr [rax + 0xd8], rdx
a_1118c3:
    movabs rdi, 0x155e1e001527f60
a_1118cd:
    mov qword ptr [rax + 0xe0], rcx
a_1118d4:
    movabs rdx, 0x111b84002264d48
a_1118de:
    mov qword ptr [rax + 0xe8], rsi
a_1118e5:
    movabs rcx, 0x1b906e0021ebf20
a_1118ef:
    movabs rsi, 0x26501c0010fc310
a_1118f9:
    mov qword ptr [rax + 0xf0], rdi
a_111900:
    mov qword ptr [rax + 0xf8], rdx
a_111907:
    movabs rdi, 0x1b4cbec01575df8
a_111911:
    mov qword ptr [rax + 0x100], rcx
a_111918:
    movabs rdx, 0x2642ca80005325b
a_111922:
    mov qword ptr [rax + 0x108], rsi
a_111929:
    movabs rcx, 0x264423802649b40
a_111933:
    movabs rsi, 0x264800002644248
a_11193d:
    mov qword ptr [rax + 0x110], rdi
a_111944:
    mov qword ptr [rax + 0x118], rdx
a_11194b:
    mov qword ptr [rax + 0x120], rcx
a_111952:
    mov qword ptr [rax + 0x128], rsi
a_111959:
    mov dword ptr [rax + 0x130], 0x2648808
a_111963:
    ret
