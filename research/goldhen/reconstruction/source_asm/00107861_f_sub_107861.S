/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_107861, "ax"
    .globl f_sub_107861
f_sub_107861:
    .globl a_107861
a_107861:
    endbr64
a_107865:
    push r12
a_107867:
    push rbx
a_107868:
    sub rsp, 0x1d8
a_10786f:
    movabs rax, 0x4e7e6e004e6da8
a_107879:
    mov qword ptr [rsp + 0xe8], rax
a_107881:
    movabs rax, 0x64e930006c4c00
a_10788b:
    mov qword ptr [rsp + 0xf0], rax
a_107893:
    movabs rax, 0x2130880064e960
a_10789d:
    mov qword ptr [rsp + 0xf8], rax
a_1078a5:
    mov eax, 0x90c3c031
a_1078aa:
    mov qword ptr [rsp + 0x110], rax
a_1078b2:
    movabs rax, 0x21302300213013
a_1078bc:
    mov qword ptr [rsp + 0x118], rax
a_1078c4:
    movabs rax, 0x47b2ec00213043
a_1078ce:
    mov qword ptr [rsp + 0x120], rax
a_1078d6:
    movabs rax, 0x1f4500001f44e0
a_1078e0:
    mov qword ptr [rsp + 0x128], rax
a_1078e8:
    movabs rax, 0xd75b70019e151
a_1078f2:
    mov qword ptr [rsp + 0x130], rax
a_1078fa:
    movabs rax, 0xd74c2000d75c3
a_107904:
    mov qword ptr [rsp + 0x138], rax
a_10790c:
    movabs rax, 0xd7a63000d74ce
a_107916:
    mov qword ptr [rsp + 0x140], rax
a_10791e:
    movabs rax, 0x6412ce0064117c
a_107928:
    mov qword ptr [rsp + 0x10], rax
a_10792d:
    movabs rax, 0x64274900641a66
a_107937:
    mov qword ptr [rsp + 0x18], rax
a_10793c:
    movabs rax, 0x63ef380063e2fd
a_107946:
    mov qword ptr [rsp + 0x20], rax
a_10794b:
    movabs rax, 0x62682d006229b5
a_107955:
    mov qword ptr [rsp + 0x28], rax
a_10795a:
    movabs rax, 0x64c64e0064b880
a_107964:
    mov qword ptr [rsp + 0x30], rax
a_107969:
    movabs rax, 0x6b5c2a006b59f9
a_107973:
    mov qword ptr [rsp + 0x38], rax
a_107978:
    movabs rax, 0x7673d000345e04
a_107982:
    mov qword ptr [rsp + 0x158], rax
a_10798a:
    movabs rax, 0xdaa46001f4470
a_107994:
    mov qword ptr [rsp + 0x160], rax
a_10799c:
    movabs rax, 0x342d0a00342d01
a_1079a6:
    mov qword ptr [rsp + 0x168], rax
a_1079ae:
    movabs rax, 0x63768500342d13
a_1079b8:
    mov r12, rdi
a_1079bb:
    mov qword ptr [rsp + 0x170], rax
a_1079c3:
    lea rdi, [rsp + 0x58]
a_1079c8:
    movabs rax, 0x6282700063769b
a_1079d2:
    mov edx, 5
a_1079d7:
    lea rsi, [rip + d_19a9a6]
a_1079de:
    mov qword ptr [rsp + 0x178], rax
a_1079e6:
    lea rbx, [rsp + 8]
a_1079eb:
    mov qword ptr [rsp + 0x100], 0x13ae9
a_1079f7:
    mov dword ptr [rsp + 0x108], 0x2dab60
a_107a02:
    mov dword ptr [rsp + 0x148], 0xd7a6f
a_107a0d:
    mov qword ptr [rsp + 0x188], 0x230350
a_107a19:
    mov qword ptr [rsp + 0x150], 0x48d2a0
a_107a25:
    mov dword ptr [rsp + 0x180], 0x628150
a_107a30:
    mov dword ptr [rsp + 0x6c], 0x82a0
a_107a38:
    mov qword ptr [rsp + 0x48], 0x188cb0
a_107a41:
    mov qword ptr [rsp + 0x50], 0xec7b12
a_107a4a:
    mov byte ptr [rsp + 0x68], 5
a_107a4f:
    call a_105fe7
a_107a54:
    movabs rax, 0xeca10000ec9f5
a_107a5e:
    lea rdi, [rsp + 0xa0]
a_107a66:
    mov qword ptr [rsp + 0x70], rax
a_107a6b:
    movabs rax, 0x85bab40016b664
a_107a75:
    mov qword ptr [rsp + 0x78], rax
a_107a7a:
    movabs rax, 0xa0ca84008abce2
a_107a84:
    mov qword ptr [rsp + 0x80], rax
a_107a8c:
    movabs rax, 0x249b0c0016b692
a_107a96:
    mov qword ptr [rsp + 0x88], rax
a_107a9e:
    movabs rax, 0xa0cab20085bae2
a_107aa8:
    mov qword ptr [rsp + 0x90], rax
a_107ab0:
    lea rsi, [rip + d_19a9ac]
a_107ab7:
    movabs rax, 0x3d544f0031e890
a_107ac1:
    mov edx, 8
a_107ac6:
    mov qword ptr [rsp + 0x98], rax
a_107ace:
    mov byte ptr [rsp + 0xb0], 8
a_107ad6:
    call a_105fe7
a_107adb:
    movabs rax, 0x606b7d009f5fd1
a_107ae5:
    mov dword ptr [rsp + 0xb4], 0xfb5d59
a_107af0:
    mov qword ptr [rsp + 0xb8], rax
a_107af8:
    movabs rax, 0xcf8760073a629
a_107b02:
    mov qword ptr [rsp + 0xc0], rax
a_107b0a:
    movabs rax, 0x80c5a0003c4ba0
a_107b14:
    mov qword ptr [rsp + 0xd0], rax
a_107b1c:
    movabs rax, 0x3c195700134a50
a_107b26:
    mov qword ptr [rsp + 0xe0], rax
a_107b2e:
    movabs rax, 0x8e4300008e430
a_107b38:
    mov qword ptr [rsp + 0x190], rax
a_107b40:
    movabs rax, 0x134000008e830
a_107b4a:
    mov qword ptr [rsp + 0x198], rax
a_107b52:
    movabs rax, 0x13f7000017d80
a_107b5c:
    mov qword ptr [rsp + 0x1a0], rax
a_107b64:
    movabs rax, 0x1066000013420
a_107b6e:
    mov qword ptr [rsp + 0x1a8], rax
a_107b76:
    movabs rax, 0x1384000013f90
a_107b80:
    mov qword ptr [rsp + 0x1b0], rax
a_107b88:
    movabs rax, 0x143b00001be60
a_107b92:
    mov qword ptr [rsp + 0x1b8], rax
a_107b9a:
    movabs rax, 0x29950000138e0
a_107ba4:
    mov qword ptr [rsp + 0x1c0], rax
a_107bac:
    mov rdi, r12
a_107baf:
    mov qword ptr [rsp + 0xc8], 0xd962d0
a_107bbb:
    mov rsi, rbx
a_107bbe:
    mov qword ptr [rsp + 0xd8], 0x6df170
a_107bca:
    mov ecx, 0x72
a_107bcf:
    mov dword ptr [rsp + 0x1c8], 0x14450
a_107bda:
    mov rax, r12
a_107bdd:
    .byte 0xf3, 0xa5
a_107bdf:
    add rsp, 0x1d8
a_107be6:
    pop rbx
a_107be7:
    pop r12
a_107be9:
    ret
