/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_10df14, "ax"
    .globl f_sub_10df14
f_sub_10df14:
    .globl a_10df14
a_10df14:
    endbr64
a_10df18:
    movabs rdx, 0x26f740000001c0
a_10df22:
    movabs rcx, 0x1d69a0001d6680
a_10df2c:
    movabs rsi, 0x28f800001d6870
a_10df36:
    mov qword ptr [rdi], rdx
a_10df39:
    mov qword ptr [rdi + 8], rcx
a_10df3d:
    movabs rdx, 0x31d2500008d6f0
a_10df47:
    mov qword ptr [rdi + 0x10], rsi
a_10df4b:
    movabs rcx, 0x2e8bc0001753e0
a_10df55:
    movabs rsi, 0x47ab6000086e80
a_10df5f:
    mov rax, rdi
a_10df62:
    mov qword ptr [rdi + 0x18], rdx
a_10df66:
    movabs rdx, 0x2fc430000d28e0
a_10df70:
    mov qword ptr [rdi + 0x20], rcx
a_10df74:
    movabs rcx, 0x2fc480002fca70
a_10df7e:
    mov qword ptr [rdi + 0x28], rsi
a_10df82:
    movabs rdi, 0xd17c0000d1600
a_10df8c:
    movabs rsi, 0x3012f0002fefa0
a_10df96:
    mov qword ptr [rax + 0x30], rdi
a_10df9a:
    mov qword ptr [rax + 0x38], rdx
a_10df9e:
    movabs rdi, 0x2fd640002ff560
a_10dfa8:
    mov qword ptr [rax + 0x40], rcx
a_10dfac:
    movabs rdx, 0x2fc350002fc2e0
a_10dfb6:
    mov qword ptr [rax + 0x48], rsi
a_10dfba:
    movabs rcx, 0x4a526000361310
a_10dfc4:
    movabs rsi, 0xd3670004a5350
a_10dfce:
    mov qword ptr [rax + 0x50], rdi
a_10dfd2:
    mov qword ptr [rax + 0x58], rdx
a_10dfd6:
    movabs rdi, 0x28fea0003b0250
a_10dfe0:
    mov qword ptr [rax + 0x60], rcx
a_10dfe4:
    movabs rdx, 0xbf6700028f900
a_10dfee:
    mov qword ptr [rax + 0x68], rsi
a_10dff2:
    movabs rcx, 0x26fa400021b800
a_10dffc:
    movabs rsi, 0x459fb00026f980
a_10e006:
    mov qword ptr [rax + 0x70], rdi
a_10e00a:
    mov qword ptr [rax + 0x78], rdx
a_10e00e:
    movabs rdi, 0x63f10000274740
a_10e018:
    mov qword ptr [rax + 0x80], rcx
a_10e01f:
    movabs rdx, 0x21f810001517f0
a_10e029:
    mov qword ptr [rax + 0x88], rsi
a_10e030:
    movabs rcx, 0x643b200021fa40
a_10e03a:
    movabs rsi, 0x6436f000643e80
a_10e044:
    mov qword ptr [rax + 0x90], rdi
a_10e04b:
    mov qword ptr [rax + 0x98], rdx
a_10e052:
    movabs rdi, 0x63e3e000634a40
a_10e05c:
    mov qword ptr [rax + 0xa0], rcx
a_10e063:
    movabs rdx, 0x657a300065c8e0
a_10e06d:
    mov qword ptr [rax + 0xa8], rsi
a_10e074:
    movabs rcx, 0x655c500065c090
a_10e07e:
    movabs rsi, 0x364d800064a1a0
a_10e088:
    mov qword ptr [rax + 0xb0], rdi
a_10e08f:
    mov qword ptr [rax + 0xb8], rdx
a_10e096:
    movabs rdi, 0xe6700000d8f0
a_10e0a0:
    mov qword ptr [rax + 0xc0], rcx
a_10e0a7:
    movabs rdx, 0xe1400000e550
a_10e0b1:
    mov qword ptr [rax + 0xc8], rsi
a_10e0b8:
    movabs rcx, 0x213c7c00012d8d0
a_10e0c2:
    movabs rsi, 0x651b20002a1530
a_10e0cc:
    mov qword ptr [rax + 0xd0], rdi
a_10e0d3:
    mov qword ptr [rax + 0xd8], rdx
a_10e0da:
    movabs rdi, 0x1556da001564910
a_10e0e4:
    mov qword ptr [rax + 0xe0], rcx
a_10e0eb:
    movabs rdx, 0x113b728021405b8
a_10e0f5:
    mov qword ptr [rax + 0xe8], rsi
a_10e0fc:
    movabs rcx, 0x213c82801b463e0
a_10e106:
    movabs rsi, 0x268090001122340
a_10e110:
    mov qword ptr [rax + 0xf0], rdi
a_10e117:
    mov qword ptr [rax + 0xf8], rdx
a_10e11e:
    movabs rdi, 0x216212c015a8fc8
a_10e128:
    mov qword ptr [rax + 0x100], rcx
a_10e12f:
    movabs rdx, 0x266264800004fd4
a_10e139:
    mov qword ptr [rax + 0x108], rsi
a_10e140:
    movabs rcx, 0x26842380267c040
a_10e14a:
    movabs rsi, 0x268800002684248
a_10e154:
    mov qword ptr [rax + 0x110], rdi
a_10e15b:
    mov qword ptr [rax + 0x118], rdx
a_10e162:
    mov qword ptr [rax + 0x120], rcx
a_10e169:
    mov qword ptr [rax + 0x128], rsi
a_10e170:
    mov dword ptr [rax + 0x130], 0x2688808
a_10e17a:
    ret
