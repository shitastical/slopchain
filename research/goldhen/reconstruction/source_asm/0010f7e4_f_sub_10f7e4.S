/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_10f7e4, "ax"
    .globl f_sub_10f7e4
f_sub_10f7e4:
    .globl a_10f7e4
a_10f7e4:
    endbr64
a_10f7e8:
    movabs rdx, 0x430ae0000001c0
a_10f7f2:
    movabs rcx, 0x46fab00046f7f0
a_10f7fc:
    movabs rsi, 0x25e1c00046f9b0
a_10f806:
    mov qword ptr [rdi], rdx
a_10f809:
    mov qword ptr [rdi + 8], rcx
a_10f80d:
    movabs rdx, 0x195a90000f6c60
a_10f817:
    mov qword ptr [rdi + 0x10], rsi
a_10f81b:
    movabs rcx, 0x2f60900001b3f0
a_10f825:
    movabs rsi, 0x26fa50003381d0
a_10f82f:
    mov rax, rdi
a_10f832:
    mov qword ptr [rdi + 0x18], rdx
a_10f836:
    movabs rdx, 0x3e768000155560
a_10f840:
    mov qword ptr [rdi + 0x20], rcx
a_10f844:
    movabs rcx, 0x3e76d0003e7cc0
a_10f84e:
    mov qword ptr [rdi + 0x28], rsi
a_10f852:
    movabs rdi, 0x43a5000043a340
a_10f85c:
    movabs rsi, 0x3ec4c0003ea180
a_10f866:
    mov qword ptr [rax + 0x30], rdi
a_10f86a:
    mov qword ptr [rax + 0x38], rdx
a_10f86e:
    movabs rdi, 0x3e8880003ea740
a_10f878:
    mov qword ptr [rax + 0x40], rcx
a_10f87c:
    movabs rdx, 0x3e75a0003e7530
a_10f886:
    mov qword ptr [rax + 0x48], rsi
a_10f88a:
    movabs rcx, 0x1714b000173770
a_10f894:
    movabs rsi, 0x26e27000171570
a_10f89e:
    mov qword ptr [rax + 0x50], rdi
a_10f8a2:
    mov qword ptr [rax + 0x58], rdx
a_10f8a6:
    movabs rdi, 0x25e86000439c10
a_10f8b0:
    mov qword ptr [rax + 0x60], rcx
a_10f8b4:
    movabs rdx, 0x1846d00025e2c0
a_10f8be:
    mov qword ptr [rax + 0x68], rsi
a_10f8c2:
    movabs rcx, 0x430de00014f8a0
a_10f8cc:
    movabs rsi, 0x1778c000430d20
a_10f8d6:
    mov qword ptr [rax + 0x70], rdi
a_10f8da:
    mov qword ptr [rax + 0x78], rdx
a_10f8de:
    movabs rdi, 0x61cba000126b90
a_10f8e8:
    mov qword ptr [rax + 0x80], rcx
a_10f8ef:
    movabs rdx, 0x1665b00038f5a0
a_10f8f9:
    mov qword ptr [rax + 0x88], rsi
a_10f900:
    movabs rcx, 0x61e250001667e0
a_10f90a:
    movabs rsi, 0x61de200061e590
a_10f914:
    mov qword ptr [rax + 0x90], rdi
a_10f91b:
    mov qword ptr [rax + 0x98], rdx
a_10f922:
    movabs rdi, 0x627fb000619be0
a_10f92c:
    mov qword ptr [rax + 0xa0], rcx
a_10f933:
    movabs rdx, 0x63eed000642780
a_10f93d:
    mov qword ptr [rax + 0xa8], rsi
a_10f944:
    movabs rcx, 0x63d14000641f40
a_10f94e:
    movabs rsi, 0x1d57c00062f6e0
a_10f958:
    mov qword ptr [rax + 0xb0], rdi
a_10f95f:
    mov qword ptr [rax + 0xb8], rdx
a_10f966:
    movabs rdi, 0x46ed400046dfd0
a_10f970:
    mov qword ptr [rax + 0xc0], rcx
a_10f977:
    movabs rdx, 0x46e8200046ec30
a_10f981:
    mov qword ptr [rax + 0xc8], rsi
a_10f988:
    movabs rcx, 0x2221fd8001c7740
a_10f992:
    movabs rsi, 0x636c2000459880
a_10f99c:
    mov qword ptr [rax + 0xd0], rdi
a_10f9a3:
    mov qword ptr [rax + 0xd8], rdx
a_10f9aa:
    movabs rdi, 0x1a77e100155d190
a_10f9b4:
    mov qword ptr [rax + 0xe0], rcx
a_10f9bb:
    movabs rdx, 0x111a7d001b243e0
a_10f9c5:
    mov qword ptr [rax + 0xe8], rsi
a_10f9cc:
    movabs rcx, 0x1b244e001b8c730
a_10f9d6:
    movabs rsi, 0x266c500010fc4d0
a_10f9e0:
    mov qword ptr [rax + 0xf0], rdi
a_10f9e7:
    mov qword ptr [rax + 0xf8], rdx
a_10f9ee:
    movabs rdi, 0x2229cac01577f28
a_10f9f8:
    mov qword ptr [rax + 0x100], rcx
a_10f9ff:
    movabs rdx, 0x263fae8000e629c
a_10fa09:
    mov qword ptr [rax + 0x108], rsi
a_10fa10:
    movabs rcx, 0x264884802644008
a_10fa1a:
    movabs rsi, 0x264c00002648858
a_10fa24:
    mov qword ptr [rax + 0x110], rdi
a_10fa2b:
    mov qword ptr [rax + 0x118], rdx
a_10fa32:
    mov qword ptr [rax + 0x120], rcx
a_10fa39:
    mov qword ptr [rax + 0x128], rsi
a_10fa40:
    mov dword ptr [rax + 0x130], 0x264c808
a_10fa4a:
    ret
