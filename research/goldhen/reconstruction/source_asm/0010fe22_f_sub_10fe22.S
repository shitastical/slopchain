/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_10fe22, "ax"
    .globl f_sub_10fe22
f_sub_10fe22:
    .globl a_10fe22
a_10fe22:
    endbr64
a_10fe26:
    movabs rdx, 0x430ae0000001c0
a_10fe30:
    movabs rcx, 0x46fab00046f7f0
a_10fe3a:
    movabs rsi, 0x25e1c00046f9b0
a_10fe44:
    mov qword ptr [rdi], rdx
a_10fe47:
    mov qword ptr [rdi + 8], rcx
a_10fe4b:
    movabs rdx, 0x195a90000f6c60
a_10fe55:
    mov qword ptr [rdi + 0x10], rsi
a_10fe59:
    movabs rcx, 0x2f60900001b3f0
a_10fe63:
    movabs rsi, 0x26fa50003381d0
a_10fe6d:
    mov rax, rdi
a_10fe70:
    mov qword ptr [rdi + 0x18], rdx
a_10fe74:
    movabs rdx, 0x3e768000155560
a_10fe7e:
    mov qword ptr [rdi + 0x20], rcx
a_10fe82:
    movabs rcx, 0x3e76d0003e7cc0
a_10fe8c:
    mov qword ptr [rdi + 0x28], rsi
a_10fe90:
    movabs rdi, 0x43a5000043a340
a_10fe9a:
    movabs rsi, 0x3ec4c0003ea180
a_10fea4:
    mov qword ptr [rax + 0x30], rdi
a_10fea8:
    mov qword ptr [rax + 0x38], rdx
a_10feac:
    movabs rdi, 0x3e8880003ea740
a_10feb6:
    mov qword ptr [rax + 0x40], rcx
a_10feba:
    movabs rdx, 0x3e75a0003e7530
a_10fec4:
    mov qword ptr [rax + 0x48], rsi
a_10fec8:
    movabs rcx, 0x1714b000173770
a_10fed2:
    movabs rsi, 0x26e27000171570
a_10fedc:
    mov qword ptr [rax + 0x50], rdi
a_10fee0:
    mov qword ptr [rax + 0x58], rdx
a_10fee4:
    movabs rdi, 0x25e86000439c10
a_10feee:
    mov qword ptr [rax + 0x60], rcx
a_10fef2:
    movabs rdx, 0x1846d00025e2c0
a_10fefc:
    mov qword ptr [rax + 0x68], rsi
a_10ff00:
    movabs rcx, 0x430de00014f8a0
a_10ff0a:
    movabs rsi, 0x1778c000430d20
a_10ff14:
    mov qword ptr [rax + 0x70], rdi
a_10ff18:
    mov qword ptr [rax + 0x78], rdx
a_10ff1c:
    movabs rdi, 0x61cba000126b90
a_10ff26:
    mov qword ptr [rax + 0x80], rcx
a_10ff2d:
    movabs rdx, 0x1665b00038f5a0
a_10ff37:
    mov qword ptr [rax + 0x88], rsi
a_10ff3e:
    movabs rcx, 0x61e250001667e0
a_10ff48:
    movabs rsi, 0x61de200061e590
a_10ff52:
    mov qword ptr [rax + 0x90], rdi
a_10ff59:
    mov qword ptr [rax + 0x98], rdx
a_10ff60:
    movabs rdi, 0x627fb000619be0
a_10ff6a:
    mov qword ptr [rax + 0xa0], rcx
a_10ff71:
    movabs rdx, 0x63eed000642780
a_10ff7b:
    mov qword ptr [rax + 0xa8], rsi
a_10ff82:
    movabs rcx, 0x63d14000641f40
a_10ff8c:
    movabs rsi, 0x1d57c00062f6e0
a_10ff96:
    mov qword ptr [rax + 0xb0], rdi
a_10ff9d:
    mov qword ptr [rax + 0xb8], rdx
a_10ffa4:
    movabs rdi, 0x46ed400046dfd0
a_10ffae:
    mov qword ptr [rax + 0xc0], rcx
a_10ffb5:
    movabs rdx, 0x46e8200046ec30
a_10ffbf:
    mov qword ptr [rax + 0xc8], rsi
a_10ffc6:
    movabs rcx, 0x2221fd8001c7740
a_10ffd0:
    movabs rsi, 0x636c2000459880
a_10ffda:
    mov qword ptr [rax + 0xd0], rdi
a_10ffe1:
    mov qword ptr [rax + 0xd8], rdx
a_10ffe8:
    movabs rdi, 0x1a77e100155d190
a_10fff2:
    mov qword ptr [rax + 0xe0], rcx
a_10fff9:
    movabs rdx, 0x111a7d001b243e0
a_110003:
    mov qword ptr [rax + 0xe8], rsi
a_11000a:
    movabs rcx, 0x1b244e001b8c730
a_110014:
    movabs rsi, 0x266c500010fc4d0
a_11001e:
    mov qword ptr [rax + 0xf0], rdi
a_110025:
    mov qword ptr [rax + 0xf8], rdx
a_11002c:
    movabs rdi, 0x2229cac01577f28
a_110036:
    mov qword ptr [rax + 0x100], rcx
a_11003d:
    movabs rdx, 0x263fae8000e629c
a_110047:
    mov qword ptr [rax + 0x108], rsi
a_11004e:
    movabs rcx, 0x264884802644008
a_110058:
    movabs rsi, 0x264c00002648858
a_110062:
    mov qword ptr [rax + 0x110], rdi
a_110069:
    mov qword ptr [rax + 0x118], rdx
a_110070:
    mov qword ptr [rax + 0x120], rcx
a_110077:
    mov qword ptr [rax + 0x128], rsi
a_11007e:
    mov dword ptr [rax + 0x130], 0x264c808
a_110088:
    ret
