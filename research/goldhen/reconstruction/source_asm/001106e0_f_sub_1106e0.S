/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1106e0, "ax"
    .globl f_sub_1106e0
f_sub_1106e0:
    .globl a_1106e0
a_1106e0:
    endbr64
a_1106e4:
    push r12
a_1106e6:
    push rbx
a_1106e7:
    sub rsp, 0x1d8
a_1106ee:
    movabs rax, 0x4eb36c004ea0f8
a_1106f8:
    mov qword ptr [rsp + 0xe8], rax
a_110700:
    movabs rax, 0x64dc6000683f40
a_11070a:
    mov qword ptr [rsp + 0xf0], rax
a_110712:
    movabs rax, 0x17c2f0064dc90
a_11071c:
    mov qword ptr [rsp + 0xf8], rax
a_110724:
    mov eax, 0x90c3c031
a_110729:
    mov qword ptr [rsp + 0x110], rax
a_110731:
    movabs rax, 0x179c3000179b3
a_11073b:
    mov qword ptr [rsp + 0x118], rax
a_110743:
    movabs rax, 0x14d6db000179e3
a_11074d:
    mov qword ptr [rsp + 0x120], rax
a_110755:
    movabs rax, 0x29367000293650
a_11075f:
    mov qword ptr [rsp + 0x128], rax
a_110767:
    movabs rax, 0x3a433700084411
a_110771:
    mov qword ptr [rsp + 0x130], rax
a_110779:
    movabs rax, 0x3a4242003a4343
a_110783:
    mov qword ptr [rsp + 0x138], rax
a_11078b:
    movabs rax, 0x3a47e3003a424e
a_110795:
    mov qword ptr [rsp + 0x140], rax
a_11079d:
    movabs rax, 0x64258e0064243c
a_1107a7:
    mov qword ptr [rsp + 0x10], rax
a_1107ac:
    movabs rax, 0x643a0900642d26
a_1107b6:
    mov qword ptr [rsp + 0x18], rax
a_1107bb:
    movabs rax, 0x641338006406fd
a_1107c5:
    mov qword ptr [rsp + 0x20], rax
a_1107ca:
    movabs rax, 0x621ebd0062ef35
a_1107d4:
    mov qword ptr [rsp + 0x28], rax
a_1107d9:
    movabs rax, 0x64d0be0064c2f0
a_1107e3:
    mov qword ptr [rsp + 0x30], rax
a_1107e8:
    movabs rax, 0x6a095a006a0729
a_1107f2:
    mov qword ptr [rsp + 0x38], rax
a_1107f7:
    movabs rax, 0x76ceb000215154
a_110801:
    mov qword ptr [rsp + 0x158], rax
a_110809:
    movabs rax, 0x164e36002935e0
a_110813:
    mov qword ptr [rsp + 0x160], rax
a_11081b:
    movabs rax, 0x21205a00212051
a_110825:
    mov qword ptr [rsp + 0x168], rax
a_11082d:
    movabs rax, 0x6380f500212063
a_110837:
    mov r12, rdi
a_11083a:
    mov qword ptr [rsp + 0x170], rax
a_110842:
    lea rdi, [rsp + 0x58]
a_110847:
    movabs rax, 0x624b300063810b
a_110851:
    mov edx, 5
a_110856:
    lea rsi, [rip + d_19aaff]
a_11085d:
    mov qword ptr [rsp + 0x178], rax
a_110865:
    lea rbx, [rsp + 8]
a_11086a:
    mov qword ptr [rsp + 0x100], 0x4ceb
a_110876:
    mov dword ptr [rsp + 0x108], 0x3ad040
a_110881:
    mov dword ptr [rsp + 0x148], 0x3a47ef
a_11088c:
    mov qword ptr [rsp + 0x188], 0xb3970
a_110898:
    mov qword ptr [rsp + 0x150], 0x48d550
a_1108a4:
    mov dword ptr [rsp + 0x180], 0x624a10
a_1108af:
    mov dword ptr [rsp + 0x6c], 0x8380
a_1108b7:
    mov qword ptr [rsp + 0x48], 0x1888c0
a_1108c0:
    mov qword ptr [rsp + 0x50], 0xeda401
a_1108c9:
    mov byte ptr [rsp + 0x68], 5
a_1108ce:
    call a_105fe7
a_1108d3:
    movabs rax, 0xfc5e6000fc5cb
a_1108dd:
    lea rdi, [rsp + 0xa0]
a_1108e5:
    mov qword ptr [rsp + 0x70], rax
a_1108ea:
    movabs rax, 0x84f5a00016c3d0
a_1108f4:
    mov qword ptr [rsp + 0x78], rax
a_1108f9:
    movabs rax, 0xa15c800089e962
a_110903:
    mov qword ptr [rsp + 0x80], rax
a_11090b:
    movabs rax, 0x2471080016c3fa
a_110915:
    mov qword ptr [rsp + 0x88], rax
a_11091d:
    movabs rax, 0xa15caa0084f5ca
a_110927:
    mov qword ptr [rsp + 0x90], rax
a_11092f:
    lea rsi, [rip + d_19ab05]
a_110936:
    movabs rax, 0x3d3adf00320713
a_110940:
    mov edx, 8
a_110945:
    mov qword ptr [rsp + 0x98], rax
a_11094d:
    mov byte ptr [rsp + 0xb0], 8
a_110955:
    call a_105fe7
a_11095a:
    movabs rax, 0x607c8d009feb91
a_110964:
    mov dword ptr [rsp + 0xb4], 0xfbc331
a_11096f:
    mov qword ptr [rsp + 0xb8], rax
a_110977:
    movabs rax, 0xcfca60072fa29
a_110981:
    mov qword ptr [rsp + 0xc0], rax
a_110989:
    movabs rax, 0x3c1df000d9b890
a_110993:
    mov qword ptr [rsp + 0xc8], rax
a_11099b:
    movabs rax, 0x7fdd60003c44c0
a_1109a5:
    mov qword ptr [rsp + 0xd0], rax
a_1109ad:
    movabs rax, 0x136e60006dc090
a_1109b7:
    mov qword ptr [rsp + 0xd8], rax
a_1109bf:
    movabs rax, 0x3c1e5700136f50
a_1109c9:
    mov qword ptr [rsp + 0xe0], rax
a_1109d1:
    movabs rax, 0x8943000089430
a_1109db:
    mov qword ptr [rsp + 0x190], rax
a_1109e3:
    movabs rax, 0x136600008d830
a_1109ed:
    mov qword ptr [rsp + 0x198], rax
a_1109f5:
    movabs rax, 0x1419000018d50
a_1109ff:
    mov qword ptr [rsp + 0x1a0], rax
a_110a07:
    movabs rax, 0x86c000013680
a_110a11:
    mov qword ptr [rsp + 0x1a8], rax
a_110a19:
    movabs rax, 0x13aa0000141b0
a_110a23:
    mov qword ptr [rsp + 0x1b0], rax
a_110a2b:
    movabs rax, 0x145d0000286a0
a_110a35:
    mov qword ptr [rsp + 0x1b8], rax
a_110a3d:
    movabs rax, 0x26a0000013b40
a_110a47:
    mov qword ptr [rsp + 0x1c0], rax
a_110a4f:
    mov rdi, r12
a_110a52:
    mov dword ptr [rsp + 0x1c8], 0x14670
a_110a5d:
    mov rsi, rbx
a_110a60:
    mov ecx, 0x72
a_110a65:
    mov rax, r12
a_110a68:
    .byte 0xf3, 0xa5
a_110a6a:
    add rsp, 0x1d8
a_110a71:
    pop rbx
a_110a72:
    pop r12
a_110a74:
    ret
