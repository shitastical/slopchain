/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11197d, "ax"
    .globl f_sub_11197d
f_sub_11197d:
    .globl a_11197d
a_11197d:
    endbr64
a_111981:
    push r12
a_111983:
    push rbx
a_111984:
    sub rsp, 0x1d8
a_11198b:
    movabs rax, 0x4e802f004e6d48
a_111995:
    mov qword ptr [rsp + 0xe8], rax
a_11199d:
    movabs rax, 0x64e3f000686580
a_1119a7:
    mov qword ptr [rsp + 0xf0], rax
a_1119af:
    movabs rax, 0x23b34f0064e420
a_1119b9:
    mov qword ptr [rsp + 0xf8], rax
a_1119c1:
    mov eax, 0x90c3c031
a_1119c6:
    mov qword ptr [rsp + 0x110], rax
a_1119ce:
    movabs rax, 0x23b0e30023b0d3
a_1119d8:
    mov qword ptr [rsp + 0x118], rax
a_1119e0:
    movabs rax, 0x80b8b0023b103
a_1119ea:
    mov qword ptr [rsp + 0x120], rax
a_1119f2:
    movabs rax, 0x8bcb00008bc90
a_1119fc:
    mov qword ptr [rsp + 0x128], rax
a_111a04:
    movabs rax, 0x27137700168001
a_111a0e:
    mov qword ptr [rsp + 0x130], rax
a_111a16:
    movabs rax, 0x27128200271383
a_111a20:
    mov qword ptr [rsp + 0x138], rax
a_111a28:
    movabs rax, 0x2718230027128e
a_111a32:
    mov qword ptr [rsp + 0x140], rax
a_111a3a:
    movabs rax, 0x64284e006426fc
a_111a44:
    mov qword ptr [rsp + 0x10], rax
a_111a49:
    movabs rax, 0x643cc900642fe6
a_111a53:
    mov qword ptr [rsp + 0x18], rax
a_111a58:
    movabs rax, 0x640f28006402ed
a_111a62:
    mov qword ptr [rsp + 0x20], rax
a_111a67:
    movabs rax, 0x61e80d006229d5
a_111a71:
    mov qword ptr [rsp + 0x28], rax
a_111a76:
    movabs rax, 0x64cdfe0064c030
a_111a80:
    mov qword ptr [rsp + 0x30], rax
a_111a85:
    movabs rax, 0x6c20ea006c1eb9
a_111a8f:
    mov qword ptr [rsp + 0x38], rax
a_111a94:
    movabs rax, 0x765df00005f824
a_111a9e:
    mov qword ptr [rsp + 0x158], rax
a_111aa6:
    movabs rax, 0x3a99060008bc20
a_111ab0:
    mov qword ptr [rsp + 0x160], rax
a_111ab8:
    movabs rax, 0x5c72a0005c721
a_111ac2:
    mov qword ptr [rsp + 0x168], rax
a_111aca:
    movabs rax, 0x6371550005c733
a_111ad4:
    mov r12, rdi
a_111ad7:
    mov qword ptr [rsp + 0x170], rax
a_111adf:
    lea rdi, [rsp + 0x58]
a_111ae4:
    movabs rax, 0x624cf00063716b
a_111aee:
    mov edx, 5
a_111af3:
    lea rsi, [rip + d_19ab2c]
a_111afa:
    mov qword ptr [rsp + 0x178], rax
a_111b02:
    lea rbx, [rsp + 8]
a_111b07:
    mov qword ptr [rsp + 0x100], 0x4ceb
a_111b13:
    mov dword ptr [rsp + 0x108], 0x221810
a_111b1e:
    mov dword ptr [rsp + 0x148], 0x27182f
a_111b29:
    mov qword ptr [rsp + 0x188], 0x255ae0
a_111b35:
    mov qword ptr [rsp + 0x150], 0x48b800
a_111b41:
    mov dword ptr [rsp + 0x180], 0x624bd0
a_111b4c:
    mov dword ptr [rsp + 0x6c], 0x8380
a_111b54:
    mov qword ptr [rsp + 0x48], 0x188c10
a_111b5d:
    mov qword ptr [rsp + 0x50], 0xee5651
a_111b66:
    mov byte ptr [rsp + 0x68], 5
a_111b6b:
    call a_105fe7
a_111b70:
    movabs rax, 0x1003b60010039b
a_111b7a:
    lea rdi, [rsp + 0xa0]
a_111b82:
    mov qword ptr [rsp + 0x70], rax
a_111b87:
    movabs rax, 0x8647440016f014
a_111b91:
    mov qword ptr [rsp + 0x78], rax
a_111b96:
    movabs rax, 0xa2a254008b2232
a_111ba0:
    mov qword ptr [rsp + 0x80], rax
a_111ba8:
    movabs rax, 0x24a4eb0016f042
a_111bb2:
    mov qword ptr [rsp + 0x88], rax
a_111bba:
    movabs rax, 0xa2a28200864772
a_111bc4:
    mov qword ptr [rsp + 0x90], rax
a_111bcc:
    lea rsi, [rip + d_19ab32]
a_111bd3:
    movabs rax, 0x3da06f00321f2b
a_111bdd:
    mov edx, 8
a_111be2:
    mov qword ptr [rsp + 0x98], rax
a_111bea:
    mov byte ptr [rsp + 0xb0], 8
a_111bf2:
    call a_105fe7
a_111bf7:
    movabs rax, 0x61a66d00a13101
a_111c01:
    mov dword ptr [rsp + 0xb4], 0xfd5bd1
a_111c0c:
    mov qword ptr [rsp + 0xb8], rax
a_111c14:
    movabs rax, 0xd195600745809
a_111c1e:
    mov qword ptr [rsp + 0xc0], rax
a_111c26:
    movabs rax, 0x3c83b000db31e0
a_111c30:
    mov qword ptr [rsp + 0xc8], rax
a_111c38:
    movabs rax, 0x813530003caab0
a_111c42:
    mov qword ptr [rsp + 0xd0], rax
a_111c4a:
    movabs rax, 0x139310006f2430
a_111c54:
    mov qword ptr [rsp + 0xd8], rax
a_111c5c:
    movabs rax, 0x3c841700139400
a_111c66:
    mov qword ptr [rsp + 0xe0], rax
a_111c6e:
    movabs rax, 0x8e4300008e430
a_111c78:
    mov qword ptr [rsp + 0x190], rax
a_111c80:
    movabs rax, 0x136600008e830
a_111c8a:
    mov qword ptr [rsp + 0x198], rax
a_111c92:
    movabs rax, 0x14190000087f0
a_111c9c:
    mov qword ptr [rsp + 0x1a0], rax
a_111ca4:
    movabs rax, 0x1a58000013680
a_111cae:
    mov qword ptr [rsp + 0x1a8], rax
a_111cb6:
    movabs rax, 0x13aa0000141b0
a_111cc0:
    mov qword ptr [rsp + 0x1b0], rax
a_111cc8:
    movabs rax, 0x145d0000204c0
a_111cd2:
    mov qword ptr [rsp + 0x1b8], rax
a_111cda:
    movabs rax, 0x1be1000013b40
a_111ce4:
    mov qword ptr [rsp + 0x1c0], rax
a_111cec:
    mov rdi, r12
a_111cef:
    mov dword ptr [rsp + 0x1c8], 0x14670
a_111cfa:
    mov rsi, rbx
a_111cfd:
    mov ecx, 0x72
a_111d02:
    mov rax, r12
a_111d05:
    .byte 0xf3, 0xa5
a_111d07:
    add rsp, 0x1d8
a_111d0e:
    pop rbx
a_111d0f:
    pop r12
a_111d11:
    ret
