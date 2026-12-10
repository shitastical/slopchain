/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_10c92d, "ax"
    .globl f_sub_10c92d
f_sub_10c92d:
    .globl a_10c92d
a_10c92d:
    endbr64
a_10c931:
    push r12
a_10c933:
    push rbx
a_10c934:
    sub rsp, 0x1d8
a_10c93b:
    movabs rax, 0x4fa15c004f9048
a_10c945:
    mov qword ptr [rsp + 0xe8], rax
a_10c94d:
    movabs rax, 0x64b2b0006a2700
a_10c957:
    mov qword ptr [rsp + 0xf0], rax
a_10c95f:
    movabs rax, 0x237f3a0064b2d0
a_10c969:
    mov qword ptr [rsp + 0xf8], rax
a_10c971:
    movabs rax, 0x8b4890000001c1e9
a_10c97b:
    mov qword ptr [rsp + 0x100], rax
a_10c983:
    mov eax, 0x90c3c031
a_10c988:
    mov qword ptr [rsp + 0x110], rax
a_10c990:
    movabs rax, 0x117c0000117b0
a_10c99a:
    mov qword ptr [rsp + 0x128], rax
a_10c9a2:
    movabs rax, 0x1ea7670013f03f
a_10c9ac:
    mov qword ptr [rsp + 0x130], rax
a_10c9b4:
    movabs rax, 0x63e3a10063e25d
a_10c9be:
    mov qword ptr [rsp + 0x10], rax
a_10c9c3:
    movabs rax, 0x63f7180063eafc
a_10c9cd:
    mov qword ptr [rsp + 0x18], rax
a_10c9d2:
    movabs rax, 0x643da20064318b
a_10c9dc:
    mov qword ptr [rsp + 0x20], rax
a_10c9e1:
    movabs rax, 0x62e96d00624065
a_10c9eb:
    mov qword ptr [rsp + 0x28], rax
a_10c9f0:
    movabs rax, 0x64d4ff0064c720
a_10c9fa:
    mov qword ptr [rsp + 0x30], rax
a_10c9ff:
    movabs rax, 0x6aad04006aaad5
a_10ca09:
    mov qword ptr [rsp + 0x38], rax
a_10ca0e:
    movabs rax, 0x7673e000194875
a_10ca18:
    mov qword ptr [rsp + 0x158], rax
a_10ca20:
    movabs rax, 0x5081200011730
a_10ca2a:
    mov qword ptr [rsp + 0x160], rax
a_10ca32:
    movabs rax, 0x1921530019214a
a_10ca3c:
    mov qword ptr [rsp + 0x168], rax
a_10ca44:
    movabs rax, 0x6386270019215c
a_10ca4e:
    mov r12, rdi
a_10ca51:
    mov qword ptr [rsp + 0x170], rax
a_10ca59:
    lea rdi, [rsp + 0x58]
a_10ca5e:
    movabs rax, 0x629b3000638639
a_10ca68:
    mov edx, 5
a_10ca6d:
    lea rsi, [rip + d_19aa69]
a_10ca74:
    mov qword ptr [rsp + 0x178], rax
a_10ca7c:
    lea rbx, [rsp + 8]
a_10ca81:
    mov dword ptr [rsp + 0x108], 0x2b2620
a_10ca8c:
    mov dword ptr [rsp + 0x13c], 0x1ea682
a_10ca97:
    mov dword ptr [rsp + 0x144], 0x1eab93
a_10caa2:
    mov qword ptr [rsp + 0x188], 0x4f8c0
a_10caae:
    mov qword ptr [rsp + 0x150], 0x49da10
a_10caba:
    mov dword ptr [rsp + 0x180], 0x629a80
a_10cac5:
    mov dword ptr [rsp + 0x6c], 0x7b00
a_10cacd:
    mov qword ptr [rsp + 0x48], 0x1a8fa0
a_10cad6:
    mov qword ptr [rsp + 0x50], 0xee638e
a_10cadf:
    mov byte ptr [rsp + 0x68], 5
a_10cae4:
    call a_105fe7
a_10cae9:
    movabs rax, 0x3c35a0003c33f
a_10caf3:
    lea rdi, [rsp + 0xa0]
a_10cafb:
    mov qword ptr [rsp + 0x70], rax
a_10cb00:
    movabs rax, 0x79980b0016d05b
a_10cb0a:
    mov qword ptr [rsp + 0x78], rax
a_10cb0f:
    movabs rax, 0x94715b007e5a13
a_10cb19:
    mov qword ptr [rsp + 0x80], rax
a_10cb21:
    movabs rax, 0x23747b0016d087
a_10cb2b:
    mov qword ptr [rsp + 0x88], rax
a_10cb33:
    movabs rax, 0x94718700799837
a_10cb3d:
    mov qword ptr [rsp + 0x90], rax
a_10cb45:
    lea rsi, [rip + d_19aa6f]
a_10cb4c:
    movabs rax, 0x3e060200319a53
a_10cb56:
    mov edx, 8
a_10cb5b:
    mov qword ptr [rsp + 0x98], rax
a_10cb63:
    mov byte ptr [rsp + 0xb0], 8
a_10cb6b:
    call a_105fe7
a_10cb70:
    movabs rax, 0x593c7d009312a1
a_10cb7a:
    mov dword ptr [rsp + 0xb4], 0xea96a7
a_10cb85:
    mov qword ptr [rsp + 0xb8], rax
a_10cb8d:
    movabs rax, 0xcb8c6006abe39
a_10cb97:
    mov qword ptr [rsp + 0xc0], rax
a_10cb9f:
    movabs rax, 0x3ccb1000c791a0
a_10cba9:
    mov qword ptr [rsp + 0xc8], rax
a_10cbb1:
    movabs rax, 0x75aef0003cf8d0
a_10cbbb:
    mov qword ptr [rsp + 0xd0], rax
a_10cbc3:
    movabs rax, 0x3ccb7900130a71
a_10cbcd:
    mov qword ptr [rsp + 0xe0], rax
a_10cbd5:
    movabs rax, 0x84c2000084c20
a_10cbdf:
    mov qword ptr [rsp + 0x190], rax
a_10cbe7:
    movabs rax, 0x1266000089030
a_10cbf1:
    mov qword ptr [rsp + 0x198], rax
a_10cbf9:
    movabs rax, 0x131900001e730
a_10cc03:
    mov qword ptr [rsp + 0x1a0], rax
a_10cc0b:
    movabs rax, 0xfa8000012680
a_10cc15:
    mov qword ptr [rsp + 0x1a8], rax
a_10cc1d:
    movabs rax, 0x12aa0000131b0
a_10cc27:
    mov qword ptr [rsp + 0x1b0], rax
a_10cc2f:
    movabs rax, 0x135d0000098c0
a_10cc39:
    mov qword ptr [rsp + 0x1b8], rax
a_10cc41:
    movabs rax, 0xe0c000012b40
a_10cc4b:
    mov qword ptr [rsp + 0x1c0], rax
a_10cc53:
    mov rdi, r12
a_10cc56:
    mov dword ptr [rsp + 0xdc], 0x13097f
a_10cc61:
    mov rsi, rbx
a_10cc64:
    mov dword ptr [rsp + 0x1c8], 0x13670
a_10cc6f:
    mov ecx, 0x72
a_10cc74:
    mov rax, r12
a_10cc77:
    .byte 0xf3, 0xa5
a_10cc79:
    add rsp, 0x1d8
a_10cc80:
    pop rbx
a_10cc81:
    pop r12
a_10cc83:
    ret
