/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1069ab, "ax"
    .globl f_sub_1069ab
f_sub_1069ab:
    .globl a_1069ab
a_1069ab:
    endbr64
a_1069af:
    movabs rdx, 0xc50f0000001c0
a_1069b9:
    movabs rcx, 0x109d2000109a60
a_1069c3:
    movabs rsi, 0x472d2000109c20
a_1069cd:
    mov qword ptr [rdi], rdx
a_1069d0:
    mov qword ptr [rdi + 8], rcx
a_1069d4:
    movabs rdx, 0x1099400003e6f0
a_1069de:
    mov qword ptr [rdi + 0x10], rsi
a_1069e2:
    movabs rcx, 0x2e03400033b040
a_1069ec:
    movabs rsi, 0x182f000286350
a_1069f6:
    mov rax, rdi
a_1069f9:
    mov qword ptr [rdi + 0x18], rdx
a_1069fd:
    movabs rdx, 0x38d07000480ce0
a_106a07:
    mov qword ptr [rdi + 0x20], rcx
a_106a0b:
    movabs rcx, 0x38d0c00038d6b0
a_106a15:
    mov qword ptr [rdi + 0x28], rsi
a_106a19:
    movabs rdi, 0xa9c40000a9a80
a_106a23:
    movabs rsi, 0x391eb00038fb70
a_106a2d:
    mov qword ptr [rax + 0x30], rdi
a_106a31:
    mov qword ptr [rax + 0x38], rdx
a_106a35:
    movabs rdi, 0x38e27000390130
a_106a3f:
    mov qword ptr [rax + 0x40], rcx
a_106a43:
    movabs rdx, 0x38cf900038cf20
a_106a4d:
    mov qword ptr [rax + 0x48], rsi
a_106a51:
    movabs rcx, 0x26c7d00044dc40
a_106a5b:
    movabs rsi, 0x2269a00026c890
a_106a65:
    mov qword ptr [rax + 0x50], rdi
a_106a69:
    mov qword ptr [rax + 0x58], rdx
a_106a6d:
    movabs rdi, 0x4733c0003f7490
a_106a77:
    mov qword ptr [rax + 0x60], rcx
a_106a7b:
    movabs rdx, 0x1219b000472e20
a_106a85:
    mov qword ptr [rax + 0x68], rsi
a_106a89:
    movabs rcx, 0xc53f00045f2a0
a_106a93:
    movabs rsi, 0xf33d0000c5330
a_106a9d:
    mov qword ptr [rax + 0x70], rdi
a_106aa1:
    mov qword ptr [rax + 0x78], rdx
a_106aa5:
    movabs rdi, 0x62cb000013a3d0
a_106aaf:
    mov qword ptr [rax + 0x80], rcx
a_106ab6:
    movabs rdx, 0x3b9e000006ca20
a_106ac0:
    mov qword ptr [rax + 0x88], rsi
a_106ac7:
    movabs rcx, 0x621220003ba030
a_106ad1:
    movabs rsi, 0x620df000621560
a_106adb:
    mov qword ptr [rax + 0x90], rdi
a_106ae2:
    mov qword ptr [rax + 0x98], rdx
a_106ae9:
    movabs rdi, 0x624ca0006194a0
a_106af3:
    mov qword ptr [rax + 0xa0], rcx
a_106afa:
    movabs rdx, 0x63f51000641e30
a_106b04:
    mov qword ptr [rax + 0xa8], rsi
a_106b0b:
    movabs rcx, 0x63d790006415f0
a_106b15:
    movabs rsi, 0xa5d100062dbe0
a_106b1f:
    mov qword ptr [rax + 0xb0], rdi
a_106b26:
    mov qword ptr [rax + 0xb8], rdx
a_106b2d:
    movabs rdi, 0x208b0000207d90
a_106b37:
    mov qword ptr [rax + 0xc0], rcx
a_106b3e:
    movabs rdx, 0x2085e0002089f0
a_106b48:
    mov qword ptr [rax + 0xc8], rsi
a_106b4f:
    movabs rcx, 0x22e2cc00040ba10
a_106b59:
    movabs rsi, 0x63653000373b80
a_106b63:
    mov qword ptr [rax + 0xd0], rdi
a_106b6a:
    mov qword ptr [rax + 0xd8], rdx
a_106b71:
    movabs rdi, 0x1532c0001a78a78
a_106b7b:
    mov qword ptr [rax + 0xe0], rcx
a_106b82:
    movabs rdx, 0x111b8b00227bef8
a_106b8c:
    mov qword ptr [rax + 0xe8], rsi
a_106b93:
    movabs rcx, 0x22d9b4001b25bd0
a_106b9d:
    movabs rsi, 0x266004001102d90
a_106ba7:
    mov qword ptr [rax + 0xf0], rdi
a_106bae:
    mov qword ptr [rax + 0xf8], rdx
a_106bb5:
    movabs rdi, 0x22e4aec0155ec48
a_106bbf:
    mov qword ptr [rax + 0x100], rcx
a_106bc6:
    movabs rdx, 0x2646258000068b1
a_106bd0:
    mov qword ptr [rax + 0x108], rsi
a_106bd7:
    movabs rcx, 0x26583b80267c088
a_106be1:
    movabs rsi, 0x265c000026583c8
a_106beb:
    mov qword ptr [rax + 0x110], rdi
a_106bf2:
    mov qword ptr [rax + 0x118], rdx
a_106bf9:
    mov qword ptr [rax + 0x120], rcx
a_106c00:
    mov qword ptr [rax + 0x128], rsi
a_106c07:
    mov dword ptr [rax + 0x130], 0x265c808
a_106c11:
    ret
