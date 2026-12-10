/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_10eb9c, "ax"
    .globl f_sub_10eb9c
f_sub_10eb9c:
    .globl a_10eb9c
a_10eb9c:
    endbr64
a_10eba0:
    movabs rdx, 0x26f740000001c0
a_10ebaa:
    movabs rcx, 0x1d69a0001d6680
a_10ebb4:
    movabs rsi, 0x28f800001d6870
a_10ebbe:
    mov qword ptr [rdi], rdx
a_10ebc1:
    mov qword ptr [rdi + 8], rcx
a_10ebc5:
    movabs rdx, 0x31d2500008d6f0
a_10ebcf:
    mov qword ptr [rdi + 0x10], rsi
a_10ebd3:
    movabs rcx, 0x2e8bc0001753e0
a_10ebdd:
    movabs rsi, 0x47ab6000086e80
a_10ebe7:
    mov rax, rdi
a_10ebea:
    mov qword ptr [rdi + 0x18], rdx
a_10ebee:
    movabs rdx, 0x2fc430000d28e0
a_10ebf8:
    mov qword ptr [rdi + 0x20], rcx
a_10ebfc:
    movabs rcx, 0x2fc480002fca70
a_10ec06:
    mov qword ptr [rdi + 0x28], rsi
a_10ec0a:
    movabs rdi, 0xd17c0000d1600
a_10ec14:
    movabs rsi, 0x3012f0002fefa0
a_10ec1e:
    mov qword ptr [rax + 0x30], rdi
a_10ec22:
    mov qword ptr [rax + 0x38], rdx
a_10ec26:
    movabs rdi, 0x2fd640002ff560
a_10ec30:
    mov qword ptr [rax + 0x40], rcx
a_10ec34:
    movabs rdx, 0x2fc350002fc2e0
a_10ec3e:
    mov qword ptr [rax + 0x48], rsi
a_10ec42:
    movabs rcx, 0x4a526000361310
a_10ec4c:
    movabs rsi, 0xd3670004a5350
a_10ec56:
    mov qword ptr [rax + 0x50], rdi
a_10ec5a:
    mov qword ptr [rax + 0x58], rdx
a_10ec5e:
    movabs rdi, 0x28fea0003b0250
a_10ec68:
    mov qword ptr [rax + 0x60], rcx
a_10ec6c:
    movabs rdx, 0xbf6700028f900
a_10ec76:
    mov qword ptr [rax + 0x68], rsi
a_10ec7a:
    movabs rcx, 0x26fa400021b800
a_10ec84:
    movabs rsi, 0x459fb00026f980
a_10ec8e:
    mov qword ptr [rax + 0x70], rdi
a_10ec92:
    mov qword ptr [rax + 0x78], rdx
a_10ec96:
    movabs rdi, 0x63f10000274740
a_10eca0:
    mov qword ptr [rax + 0x80], rcx
a_10eca7:
    movabs rdx, 0x21f810001517f0
a_10ecb1:
    mov qword ptr [rax + 0x88], rsi
a_10ecb8:
    movabs rcx, 0x643b200021fa40
a_10ecc2:
    movabs rsi, 0x6436f000643e80
a_10eccc:
    mov qword ptr [rax + 0x90], rdi
a_10ecd3:
    mov qword ptr [rax + 0x98], rdx
a_10ecda:
    movabs rdi, 0x63e3e000634a40
a_10ece4:
    mov qword ptr [rax + 0xa0], rcx
a_10eceb:
    movabs rdx, 0x657a300065c8e0
a_10ecf5:
    mov qword ptr [rax + 0xa8], rsi
a_10ecfc:
    movabs rcx, 0x655c500065c090
a_10ed06:
    movabs rsi, 0x364d800064a1a0
a_10ed10:
    mov qword ptr [rax + 0xb0], rdi
a_10ed17:
    mov qword ptr [rax + 0xb8], rdx
a_10ed1e:
    movabs rdi, 0xe6700000d8f0
a_10ed28:
    mov qword ptr [rax + 0xc0], rcx
a_10ed2f:
    movabs rdx, 0xe1400000e550
a_10ed39:
    mov qword ptr [rax + 0xc8], rsi
a_10ed40:
    movabs rcx, 0x213c7c00012d8d0
a_10ed4a:
    movabs rsi, 0x651b20002a1530
a_10ed54:
    mov qword ptr [rax + 0xd0], rdi
a_10ed5b:
    mov qword ptr [rax + 0xd8], rdx
a_10ed62:
    movabs rdi, 0x1556da001564910
a_10ed6c:
    mov qword ptr [rax + 0xe0], rcx
a_10ed73:
    movabs rdx, 0x113b728021405b8
a_10ed7d:
    mov qword ptr [rax + 0xe8], rsi
a_10ed84:
    movabs rcx, 0x213c82801b463e0
a_10ed8e:
    movabs rsi, 0x268090001122340
a_10ed98:
    mov qword ptr [rax + 0xf0], rdi
a_10ed9f:
    mov qword ptr [rax + 0xf8], rdx
a_10eda6:
    movabs rdi, 0x216212c015a8fc8
a_10edb0:
    mov qword ptr [rax + 0x100], rcx
a_10edb7:
    movabs rdx, 0x26626480001f842
a_10edc1:
    mov qword ptr [rax + 0x108], rsi
a_10edc8:
    movabs rcx, 0x26842380267c040
a_10edd2:
    movabs rsi, 0x268800002684248
a_10eddc:
    mov qword ptr [rax + 0x110], rdi
a_10ede3:
    mov qword ptr [rax + 0x118], rdx
a_10edea:
    mov qword ptr [rax + 0x120], rcx
a_10edf1:
    mov qword ptr [rax + 0x128], rsi
a_10edf8:
    mov dword ptr [rax + 0x130], 0x2688808
a_10ee02:
    ret
