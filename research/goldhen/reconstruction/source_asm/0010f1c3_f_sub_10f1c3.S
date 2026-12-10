/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_10f1c3, "ax"
    .globl f_sub_10f1c3
f_sub_10f1c3:
    .globl a_10f1c3
a_10f1c3:
    endbr64
a_10f1c7:
    movabs rdx, 0x430ae0000001c0
a_10f1d1:
    movabs rcx, 0x46fab00046f7f0
a_10f1db:
    movabs rsi, 0x25e1c00046f9b0
a_10f1e5:
    mov qword ptr [rdi], rdx
a_10f1e8:
    mov qword ptr [rdi + 8], rcx
a_10f1ec:
    movabs rdx, 0x195a90000f6c60
a_10f1f6:
    mov qword ptr [rdi + 0x10], rsi
a_10f1fa:
    movabs rcx, 0x2f60900001b3f0
a_10f204:
    movabs rsi, 0x26fa50003381d0
a_10f20e:
    mov rax, rdi
a_10f211:
    mov qword ptr [rdi + 0x18], rdx
a_10f215:
    movabs rdx, 0x3e768000155560
a_10f21f:
    mov qword ptr [rdi + 0x20], rcx
a_10f223:
    movabs rcx, 0x3e76d0003e7cc0
a_10f22d:
    mov qword ptr [rdi + 0x28], rsi
a_10f231:
    movabs rdi, 0x43a5000043a340
a_10f23b:
    movabs rsi, 0x3ec4c0003ea180
a_10f245:
    mov qword ptr [rax + 0x30], rdi
a_10f249:
    mov qword ptr [rax + 0x38], rdx
a_10f24d:
    movabs rdi, 0x3e8880003ea740
a_10f257:
    mov qword ptr [rax + 0x40], rcx
a_10f25b:
    movabs rdx, 0x3e75a0003e7530
a_10f265:
    mov qword ptr [rax + 0x48], rsi
a_10f269:
    movabs rcx, 0x1714b000173770
a_10f273:
    movabs rsi, 0x26e27000171570
a_10f27d:
    mov qword ptr [rax + 0x50], rdi
a_10f281:
    mov qword ptr [rax + 0x58], rdx
a_10f285:
    movabs rdi, 0x25e86000439c10
a_10f28f:
    mov qword ptr [rax + 0x60], rcx
a_10f293:
    movabs rdx, 0x1846d00025e2c0
a_10f29d:
    mov qword ptr [rax + 0x68], rsi
a_10f2a1:
    movabs rcx, 0x430de00014f8a0
a_10f2ab:
    movabs rsi, 0x1778c000430d20
a_10f2b5:
    mov qword ptr [rax + 0x70], rdi
a_10f2b9:
    mov qword ptr [rax + 0x78], rdx
a_10f2bd:
    movabs rdi, 0x61cba000126b90
a_10f2c7:
    mov qword ptr [rax + 0x80], rcx
a_10f2ce:
    movabs rdx, 0x1665b00038f5a0
a_10f2d8:
    mov qword ptr [rax + 0x88], rsi
a_10f2df:
    movabs rcx, 0x61e250001667e0
a_10f2e9:
    movabs rsi, 0x61de200061e590
a_10f2f3:
    mov qword ptr [rax + 0x90], rdi
a_10f2fa:
    mov qword ptr [rax + 0x98], rdx
a_10f301:
    movabs rdi, 0x627fb000619be0
a_10f30b:
    mov qword ptr [rax + 0xa0], rcx
a_10f312:
    movabs rdx, 0x63eed000642780
a_10f31c:
    mov qword ptr [rax + 0xa8], rsi
a_10f323:
    movabs rcx, 0x63d14000641f40
a_10f32d:
    movabs rsi, 0x1d57c00062f6e0
a_10f337:
    mov qword ptr [rax + 0xb0], rdi
a_10f33e:
    mov qword ptr [rax + 0xb8], rdx
a_10f345:
    movabs rdi, 0x46ed400046dfd0
a_10f34f:
    mov qword ptr [rax + 0xc0], rcx
a_10f356:
    movabs rdx, 0x46e8200046ec30
a_10f360:
    mov qword ptr [rax + 0xc8], rsi
a_10f367:
    movabs rcx, 0x2221fd8001c7740
a_10f371:
    movabs rsi, 0x636c2000459880
a_10f37b:
    mov qword ptr [rax + 0xd0], rdi
a_10f382:
    mov qword ptr [rax + 0xd8], rdx
a_10f389:
    movabs rdi, 0x1a77e100155d190
a_10f393:
    mov qword ptr [rax + 0xe0], rcx
a_10f39a:
    movabs rdx, 0x111a7d001b243e0
a_10f3a4:
    mov qword ptr [rax + 0xe8], rsi
a_10f3ab:
    movabs rcx, 0x1b244e001b8c730
a_10f3b5:
    movabs rsi, 0x266c500010fc4d0
a_10f3bf:
    mov qword ptr [rax + 0xf0], rdi
a_10f3c6:
    mov qword ptr [rax + 0xf8], rdx
a_10f3cd:
    movabs rdi, 0x2229cac01577f28
a_10f3d7:
    mov qword ptr [rax + 0x100], rcx
a_10f3de:
    movabs rdx, 0x263fae8000e629c
a_10f3e8:
    mov qword ptr [rax + 0x108], rsi
a_10f3ef:
    movabs rcx, 0x264884802644008
a_10f3f9:
    movabs rsi, 0x264c00002648858
a_10f403:
    mov qword ptr [rax + 0x110], rdi
a_10f40a:
    mov qword ptr [rax + 0x118], rdx
a_10f411:
    mov qword ptr [rax + 0x120], rcx
a_10f418:
    mov qword ptr [rax + 0x128], rsi
a_10f41f:
    mov dword ptr [rax + 0x130], 0x264c808
a_10f429:
    ret
