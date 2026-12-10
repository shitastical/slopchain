/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_106fc6, "ax"
    .globl f_sub_106fc6
f_sub_106fc6:
    .globl a_106fc6
a_106fc6:
    endbr64
a_106fca:
    movabs rdx, 0xc50f0000001c0
a_106fd4:
    movabs rcx, 0x109d2000109a60
a_106fde:
    movabs rsi, 0x472d2000109c20
a_106fe8:
    mov qword ptr [rdi], rdx
a_106feb:
    mov qword ptr [rdi + 8], rcx
a_106fef:
    movabs rdx, 0x1099400003e6f0
a_106ff9:
    mov qword ptr [rdi + 0x10], rsi
a_106ffd:
    movabs rcx, 0x2e03400033b040
a_107007:
    movabs rsi, 0x182f000286350
a_107011:
    mov rax, rdi
a_107014:
    mov qword ptr [rdi + 0x18], rdx
a_107018:
    movabs rdx, 0x38d07000480ce0
a_107022:
    mov qword ptr [rdi + 0x20], rcx
a_107026:
    movabs rcx, 0x38d0c00038d6b0
a_107030:
    mov qword ptr [rdi + 0x28], rsi
a_107034:
    movabs rdi, 0xa9c40000a9a80
a_10703e:
    movabs rsi, 0x391eb00038fb70
a_107048:
    mov qword ptr [rax + 0x30], rdi
a_10704c:
    mov qword ptr [rax + 0x38], rdx
a_107050:
    movabs rdi, 0x38e27000390130
a_10705a:
    mov qword ptr [rax + 0x40], rcx
a_10705e:
    movabs rdx, 0x38cf900038cf20
a_107068:
    mov qword ptr [rax + 0x48], rsi
a_10706c:
    movabs rcx, 0x26c7d00044dc40
a_107076:
    movabs rsi, 0x2269a00026c890
a_107080:
    mov qword ptr [rax + 0x50], rdi
a_107084:
    mov qword ptr [rax + 0x58], rdx
a_107088:
    movabs rdi, 0x4733c0003f7490
a_107092:
    mov qword ptr [rax + 0x60], rcx
a_107096:
    movabs rdx, 0x1219b000472e20
a_1070a0:
    mov qword ptr [rax + 0x68], rsi
a_1070a4:
    movabs rcx, 0xc53f00045f2a0
a_1070ae:
    movabs rsi, 0xf33d0000c5330
a_1070b8:
    mov qword ptr [rax + 0x70], rdi
a_1070bc:
    mov qword ptr [rax + 0x78], rdx
a_1070c0:
    movabs rdi, 0x62cb000013a3d0
a_1070ca:
    mov qword ptr [rax + 0x80], rcx
a_1070d1:
    movabs rdx, 0x3b9e000006ca20
a_1070db:
    mov qword ptr [rax + 0x88], rsi
a_1070e2:
    movabs rcx, 0x621220003ba030
a_1070ec:
    movabs rsi, 0x620df000621560
a_1070f6:
    mov qword ptr [rax + 0x90], rdi
a_1070fd:
    mov qword ptr [rax + 0x98], rdx
a_107104:
    movabs rdi, 0x624ca0006194a0
a_10710e:
    mov qword ptr [rax + 0xa0], rcx
a_107115:
    movabs rdx, 0x63f51000641e30
a_10711f:
    mov qword ptr [rax + 0xa8], rsi
a_107126:
    movabs rcx, 0x63d790006415f0
a_107130:
    movabs rsi, 0xa5d100062dbe0
a_10713a:
    mov qword ptr [rax + 0xb0], rdi
a_107141:
    mov qword ptr [rax + 0xb8], rdx
a_107148:
    movabs rdi, 0x208b0000207d90
a_107152:
    mov qword ptr [rax + 0xc0], rcx
a_107159:
    movabs rdx, 0x2085e0002089f0
a_107163:
    mov qword ptr [rax + 0xc8], rsi
a_10716a:
    movabs rcx, 0x22e2cc00040ba10
a_107174:
    movabs rsi, 0x63653000373b80
a_10717e:
    mov qword ptr [rax + 0xd0], rdi
a_107185:
    mov qword ptr [rax + 0xd8], rdx
a_10718c:
    movabs rdi, 0x1532c0001a78a78
a_107196:
    mov qword ptr [rax + 0xe0], rcx
a_10719d:
    movabs rdx, 0x111b8b00227bef8
a_1071a7:
    mov qword ptr [rax + 0xe8], rsi
a_1071ae:
    movabs rcx, 0x22d9b4001b25bd0
a_1071b8:
    movabs rsi, 0x266004001102d90
a_1071c2:
    mov qword ptr [rax + 0xf0], rdi
a_1071c9:
    mov qword ptr [rax + 0xf8], rdx
a_1071d0:
    movabs rdi, 0x22e4aec0155ec48
a_1071da:
    mov qword ptr [rax + 0x100], rcx
a_1071e1:
    movabs rdx, 0x2646258000068b1
a_1071eb:
    mov qword ptr [rax + 0x108], rsi
a_1071f2:
    movabs rcx, 0x26583b80267c088
a_1071fc:
    movabs rsi, 0x265c000026583c8
a_107206:
    mov qword ptr [rax + 0x110], rdi
a_10720d:
    mov qword ptr [rax + 0x118], rdx
a_107214:
    mov qword ptr [rax + 0x120], rcx
a_10721b:
    mov qword ptr [rax + 0x128], rsi
a_107222:
    mov dword ptr [rax + 0x130], 0x265c808
a_10722c:
    ret
