/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_10c6ad, "ax"
    .globl f_sub_10c6ad
f_sub_10c6ad:
    .globl a_10c6ad
a_10c6ad:
    endbr64
a_10c6b1:
    movabs rdx, 0x436040000001c0
a_10c6bb:
    movabs rcx, 0x10e5900010e250
a_10c6c5:
    movabs rsi, 0x1ea5300010e460
a_10c6cf:
    mov qword ptr [rdi], rdx
a_10c6d2:
    mov qword ptr [rdi + 8], rcx
a_10c6d6:
    movabs rdx, 0x50ac0003205c0
a_10c6e0:
    mov qword ptr [rdi + 0x10], rsi
a_10c6e4:
    movabs rcx, 0x3b71a0000fcc80
a_10c6ee:
    movabs rsi, 0x1be1f0003fb920
a_10c6f8:
    mov rax, rdi
a_10c6fb:
    mov qword ptr [rdi + 0x18], rdx
a_10c6ff:
    movabs rdx, 0x19f1400010d390
a_10c709:
    mov qword ptr [rdi + 0x20], rcx
a_10c70d:
    movabs rcx, 0x19f1900019f760
a_10c717:
    mov qword ptr [rdi + 0x28], rsi
a_10c71b:
    movabs rdi, 0xf5fd0000f5e10
a_10c725:
    movabs rsi, 0x1a3a50001a19d0
a_10c72f:
    mov qword ptr [rax + 0x30], rdi
a_10c733:
    mov qword ptr [rax + 0x38], rdx
a_10c737:
    movabs rdi, 0x1a0280001a1f60
a_10c741:
    mov qword ptr [rax + 0x40], rcx
a_10c745:
    movabs rdx, 0x19f0600019eff0
a_10c74f:
    mov qword ptr [rax + 0x48], rsi
a_10c753:
    movabs rcx, 0x1bff900030d150
a_10c75d:
    movabs rsi, 0x1ec400001c0090
a_10c767:
    mov qword ptr [rax + 0x50], rdi
a_10c76b:
    mov qword ptr [rax + 0x58], rdx
a_10c76f:
    movabs rdi, 0x1eab400017dfb0
a_10c779:
    mov qword ptr [rax + 0x60], rcx
a_10c77d:
    movabs rdx, 0x1b8fe0001ea630
a_10c787:
    mov qword ptr [rax + 0x68], rsi
a_10c78b:
    movabs rcx, 0x4363500003c0b0
a_10c795:
    movabs rsi, 0x34187000436280
a_10c79f:
    mov qword ptr [rax + 0x70], rdi
a_10c7a3:
    mov qword ptr [rax + 0x78], rdx
a_10c7a7:
    movabs rdi, 0x61efa0002d55b0
a_10c7b1:
    mov qword ptr [rax + 0x80], rcx
a_10c7b8:
    movabs rdx, 0x3a2bd0001fd7d0
a_10c7c2:
    mov qword ptr [rax + 0x88], rsi
a_10c7c9:
    movabs rcx, 0x62d780003a2e00
a_10c7d3:
    movabs rsi, 0x62e2a00062db10
a_10c7dd:
    mov qword ptr [rax + 0x90], rdi
a_10c7e4:
    mov qword ptr [rax + 0x98], rdx
a_10c7eb:
    movabs rdi, 0x623fc00061d7f0
a_10c7f5:
    mov qword ptr [rax + 0xa0], rcx
a_10c7fc:
    movabs rdx, 0x642b400063cd40
a_10c806:
    mov qword ptr [rax + 0xa8], rsi
a_10c80d:
    movabs rcx, 0x6418e00063c4f0
a_10c817:
    movabs rsi, 0x117e000632540
a_10c821:
    mov qword ptr [rax + 0xb0], rdi
a_10c828:
    mov qword ptr [rax + 0xb8], rdx
a_10c82f:
    movabs rdi, 0x138b7000137df0
a_10c839:
    mov qword ptr [rax + 0xc0], rcx
a_10c840:
    movabs rdx, 0x13864000138a60
a_10c84a:
    mov qword ptr [rax + 0xc8], rsi
a_10c851:
    movabs rcx, 0x1ac5158000ecac0
a_10c85b:
    movabs rsi, 0x6385f000428e50
a_10c865:
    mov qword ptr [rax + 0xd0], rdi
a_10c86c:
    mov qword ptr [rax + 0xd8], rdx
a_10c873:
    movabs rdi, 0x14b4110019eceb0
a_10c87d:
    mov qword ptr [rax + 0xe0], rcx
a_10c884:
    movabs rdx, 0x10986a001ac60e0
a_10c88e:
    mov qword ptr [rax + 0xe8], rsi
a_10c895:
    movabs rcx, 0x2382ff8022c1a70
a_10c89f:
    movabs rsi, 0x274c0400107c610
a_10c8a9:
    mov qword ptr [rax + 0xf0], rdi
a_10c8b0:
    mov qword ptr [rax + 0xf8], rdx
a_10c8b7:
    movabs rdi, 0x2381b8c014c9d48
a_10c8c1:
    mov qword ptr [rax + 0x100], rcx
a_10c8c8:
    movabs rdx, 0x271e20800013460
a_10c8d2:
    mov qword ptr [rax + 0x108], rsi
a_10c8d9:
    movabs rcx, 0x27445480271e5d8
a_10c8e3:
    movabs rsi, 0x274800002744558
a_10c8ed:
    mov qword ptr [rax + 0x110], rdi
a_10c8f4:
    mov qword ptr [rax + 0x118], rdx
a_10c8fb:
    mov qword ptr [rax + 0x120], rcx
a_10c902:
    mov qword ptr [rax + 0x128], rsi
a_10c909:
    mov dword ptr [rax + 0x130], 0x2748800
a_10c913:
    ret
