/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_10d8ed, "ax"
    .globl f_sub_10d8ed
f_sub_10d8ed:
    .globl a_10d8ed
a_10d8ed:
    endbr64
a_10d8f1:
    movabs rdx, 0xbc730000001c0
a_10d8fb:
    movabs rcx, 0x301b7000301840
a_10d905:
    movabs rsi, 0x2f04000301a40
a_10d90f:
    mov qword ptr [rdi], rdx
a_10d912:
    mov qword ptr [rdi + 8], rcx
a_10d916:
    movabs rdx, 0x207500002dfc20
a_10d920:
    mov qword ptr [rdi + 0x10], rsi
a_10d924:
    movabs rcx, 0x93ff0001170f0
a_10d92e:
    movabs rsi, 0x842e00016eee0
a_10d938:
    mov rax, rdi
a_10d93b:
    mov qword ptr [rdi + 0x18], rdx
a_10d93f:
    movabs rdx, 0x25fb90002cd780
a_10d949:
    mov qword ptr [rdi + 0x20], rcx
a_10d94d:
    movabs rcx, 0x25fbe000260190
a_10d957:
    mov qword ptr [rdi + 0x28], rsi
a_10d95b:
    movabs rdi, 0x1ae1f0001ae030
a_10d965:
    movabs rsi, 0x264a5000262700
a_10d96f:
    mov qword ptr [rax + 0x30], rdi
a_10d973:
    mov qword ptr [rax + 0x38], rdx
a_10d977:
    movabs rdi, 0x260d6000262cc0
a_10d981:
    mov qword ptr [rax + 0x40], rcx
a_10d985:
    movabs rdx, 0x25fab00025fa50
a_10d98f:
    mov qword ptr [rax + 0x48], rsi
a_10d993:
    movabs rcx, 0x2cebf000043e80
a_10d99d:
    movabs rsi, 0x483810002cece0
a_10d9a7:
    mov qword ptr [rax + 0x50], rdi
a_10d9ab:
    mov qword ptr [rax + 0x58], rdx
a_10d9af:
    movabs rdi, 0x2f6e000005740
a_10d9b9:
    mov qword ptr [rax + 0x60], rcx
a_10d9bd:
    movabs rdx, 0x3dabe00002f140
a_10d9c7:
    mov qword ptr [rax + 0x68], rsi
a_10d9cb:
    movabs rcx, 0xbca30000f9e40
a_10d9d5:
    movabs rsi, 0x10c900000bc970
a_10d9df:
    mov qword ptr [rax + 0x70], rdi
a_10d9e3:
    mov qword ptr [rax + 0x78], rdx
a_10d9e7:
    movabs rdi, 0x64700000205f50
a_10d9f1:
    mov qword ptr [rax + 0x80], rcx
a_10d9f8:
    movabs rdx, 0x1da410001dd540
a_10da02:
    mov qword ptr [rax + 0x88], rsi
a_10da09:
    movabs rcx, 0x648650001da640
a_10da13:
    movabs rsi, 0x648220006489d0
a_10da1d:
    mov qword ptr [rax + 0x90], rdi
a_10da24:
    mov qword ptr [rax + 0x98], rdx
a_10da2b:
    movabs rdi, 0x63e230006376a0
a_10da35:
    mov qword ptr [rax + 0xa0], rcx
a_10da3c:
    movabs rdx, 0x65c34000660a90
a_10da46:
    mov qword ptr [rax + 0xa8], rsi
a_10da4d:
    movabs rcx, 0x65a56000660210
a_10da57:
    movabs rsi, 0x1cb9300064c110
a_10da61:
    mov qword ptr [rax + 0xb0], rdi
a_10da68:
    mov qword ptr [rax + 0xb8], rdx
a_10da6f:
    movabs rdi, 0xc4ee0000c4170
a_10da79:
    mov qword ptr [rax + 0xc0], rcx
a_10da80:
    movabs rdx, 0xc49c0000c4dd0
a_10da8a:
    mov qword ptr [rax + 0xc8], rsi
a_10da91:
    movabs rcx, 0x21f07780021d3e0
a_10da9b:
    movabs rsi, 0x653ac000118660
a_10daa5:
    mov qword ptr [rax + 0xd0], rdi
a_10daac:
    mov qword ptr [rax + 0xd8], rdx
a_10dab3:
    movabs rdi, 0x1a7ae5001a6eaa0
a_10dabd:
    mov qword ptr [rax + 0xe0], rcx
a_10dac4:
    movabs rdx, 0x113e398021c8ee0
a_10dace:
    mov qword ptr [rax + 0xe8], rsi
a_10dad5:
    movabs rcx, 0x1b48318022c5750
a_10dadf:
    movabs rsi, 0x268840001125660
a_10dae9:
    mov qword ptr [rax + 0xf0], rdi
a_10daf0:
    mov qword ptr [rax + 0xf8], rdx
a_10daf7:
    movabs rdi, 0x21f42ac01555bd8
a_10db01:
    mov qword ptr [rax + 0x100], rcx
a_10db08:
    movabs rdx, 0x2669e480006b192
a_10db12:
    mov qword ptr [rax + 0x108], rsi
a_10db19:
    movabs rcx, 0x2698848026945c0
a_10db23:
    movabs rsi, 0x269c00002698858
a_10db2d:
    mov qword ptr [rax + 0x110], rdi
a_10db34:
    mov qword ptr [rax + 0x118], rdx
a_10db3b:
    mov qword ptr [rax + 0x120], rcx
a_10db42:
    mov qword ptr [rax + 0x128], rsi
a_10db49:
    mov dword ptr [rax + 0x130], 0x269c808
a_10db53:
    ret
