/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_10bcbd, "ax"
    .globl f_sub_10bcbd
f_sub_10bcbd:
    .globl a_10bcbd
a_10bcbd:
    endbr64
a_10bcc1:
    push r12
a_10bcc3:
    push rbx
a_10bcc4:
    sub rsp, 0x1d8
a_10bccb:
    movabs rax, 0x4ea36e004e92a8
a_10bcd5:
    mov qword ptr [rsp + 0xe8], rax
a_10bcdd:
    movabs rax, 0x64f7200069e600
a_10bce7:
    mov qword ptr [rsp + 0xf0], rax
a_10bcef:
    movabs rax, 0x1b7ab80064f750
a_10bcf9:
    mov qword ptr [rsp + 0xf8], rax
a_10bd01:
    mov eax, 0x90c3c031
a_10bd06:
    mov qword ptr [rsp + 0x110], rax
a_10bd0e:
    movabs rax, 0x1b7a53001b7a43
a_10bd18:
    mov qword ptr [rsp + 0x118], rax
a_10bd20:
    movabs rax, 0x2fcb5c001b7a73
a_10bd2a:
    mov qword ptr [rsp + 0x120], rax
a_10bd32:
    movabs rax, 0x3b38c0003b38a0
a_10bd3c:
    mov qword ptr [rsp + 0x128], rax
a_10bd44:
    movabs rax, 0x2bda97001fc801
a_10bd4e:
    mov qword ptr [rsp + 0x130], rax
a_10bd56:
    movabs rax, 0x2bd9a2002bdaa3
a_10bd60:
    mov qword ptr [rsp + 0x138], rax
a_10bd68:
    movabs rax, 0x2bdf43002bd9ae
a_10bd72:
    mov qword ptr [rsp + 0x140], rax
a_10bd7a:
    movabs rax, 0x642cce00642b7c
a_10bd84:
    mov qword ptr [rsp + 0x10], rax
a_10bd89:
    movabs rax, 0x64414900643466
a_10bd93:
    mov qword ptr [rsp + 0x18], rax
a_10bd98:
    movabs rax, 0x6417b800640b7d
a_10bda2:
    mov qword ptr [rsp + 0x20], rax
a_10bda7:
    movabs rax, 0x62cd7d00625375
a_10bdb1:
    mov qword ptr [rsp + 0x28], rax
a_10bdb6:
    movabs rax, 0x64de9e0064d0d0
a_10bdc0:
    mov qword ptr [rsp + 0x30], rax
a_10bdc5:
    movabs rax, 0x6a3c2a006a39f9
a_10bdcf:
    mov qword ptr [rsp + 0x38], rax
a_10bdd4:
    movabs rax, 0x76c530004787b4
a_10bdde:
    mov qword ptr [rsp + 0x158], rax
a_10bde6:
    movabs rax, 0x30f66003b3830
a_10bdf0:
    mov qword ptr [rsp + 0x160], rax
a_10bdf8:
    movabs rax, 0x47571e00475715
a_10be02:
    mov qword ptr [rsp + 0x168], rax
a_10be0a:
    movabs rax, 0x638e7500475727
a_10be14:
    mov r12, rdi
a_10be17:
    mov qword ptr [rsp + 0x170], rax
a_10be1f:
    lea rdi, [rsp + 0x58]
a_10be24:
    movabs rax, 0x628b4000638e8b
a_10be2e:
    mov edx, 5
a_10be33:
    lea rsi, [rip + d_19aa4b]
a_10be3a:
    mov qword ptr [rsp + 0x178], rax
a_10be42:
    lea rbx, [rsp + 8]
a_10be47:
    mov qword ptr [rsp + 0x100], 0x4ceb
a_10be53:
    mov dword ptr [rsp + 0x108], 0x3be3c0
a_10be5e:
    mov dword ptr [rsp + 0x148], 0x2bdf4f
a_10be69:
    mov qword ptr [rsp + 0x188], 0xf1b90
a_10be75:
    mov qword ptr [rsp + 0x150], 0x48db60
a_10be81:
    mov dword ptr [rsp + 0x180], 0x628a20
a_10be8c:
    mov dword ptr [rsp + 0x6c], 0x82a0
a_10be94:
    mov qword ptr [rsp + 0x48], 0x18b3b0
a_10be9d:
    mov qword ptr [rsp + 0x50], 0xec8be2
a_10bea6:
    mov byte ptr [rsp + 0x68], 5
a_10beab:
    call a_105fe7
a_10beb0:
    movabs rax, 0xed210000ed1f5
a_10beba:
    lea rdi, [rsp + 0xa0]
a_10bec2:
    mov qword ptr [rsp + 0x70], rax
a_10bec7:
    movabs rax, 0x874c140016f5a4
a_10bed1:
    mov qword ptr [rsp + 0x78], rax
a_10bed6:
    movabs rax, 0xa287e4008c4f32
a_10bee0:
    mov qword ptr [rsp + 0x80], rax
a_10bee8:
    movabs rax, 0x24e11c0016f5d2
a_10bef2:
    mov qword ptr [rsp + 0x88], rax
a_10befa:
    movabs rax, 0xa2881200874c42
a_10bf04:
    mov qword ptr [rsp + 0x90], rax
a_10bf0c:
    lea rsi, [rip + d_19aa51]
a_10bf13:
    movabs rax, 0x3de07f00323380
a_10bf1d:
    mov edx, 8
a_10bf22:
    mov qword ptr [rsp + 0x98], rax
a_10bf2a:
    mov byte ptr [rsp + 0xb0], 8
a_10bf32:
    call a_105fe7
a_10bf37:
    movabs rax, 0x61465d00a11d31
a_10bf41:
    mov dword ptr [rsp + 0xb4], 0xfd13f9
a_10bf4c:
    mov qword ptr [rsp + 0xb8], rax
a_10bf54:
    movabs rax, 0xd22160074d5e9
a_10bf5e:
    mov qword ptr [rsp + 0xc0], rax
a_10bf66:
    movabs rax, 0x3ca34000dafb80
a_10bf70:
    mov qword ptr [rsp + 0xc8], rax
a_10bf78:
    movabs rax, 0x824980003cd5f0
a_10bf82:
    mov qword ptr [rsp + 0xd0], rax
a_10bf8a:
    movabs rax, 0x3ca3a7001389a0
a_10bf94:
    mov qword ptr [rsp + 0xe0], rax
a_10bf9c:
    movabs rax, 0x8e4300008e430
a_10bfa6:
    mov qword ptr [rsp + 0x190], rax
a_10bfae:
    movabs rax, 0x134a00008e830
a_10bfb8:
    mov qword ptr [rsp + 0x198], rax
a_10bfc0:
    movabs rax, 0x1401000021530
a_10bfca:
    mov qword ptr [rsp + 0x1a0], rax
a_10bfd2:
    movabs rax, 0x770000134c0
a_10bfdc:
    mov qword ptr [rsp + 0x1a8], rax
a_10bfe4:
    movabs rax, 0x138e000014030
a_10bfee:
    mov qword ptr [rsp + 0x1b0], rax
a_10bff6:
    movabs rax, 0x1445000015270
a_10c000:
    mov qword ptr [rsp + 0x1b8], rax
a_10c008:
    movabs rax, 0x1089000013980
a_10c012:
    mov qword ptr [rsp + 0x1c0], rax
a_10c01a:
    mov rdi, r12
a_10c01d:
    mov qword ptr [rsp + 0xd8], 0x6f0100
a_10c029:
    mov rsi, rbx
a_10c02c:
    mov dword ptr [rsp + 0x1c8], 0x144f0
a_10c037:
    mov ecx, 0x72
a_10c03c:
    mov rax, r12
a_10c03f:
    .byte 0xf3, 0xa5
a_10c041:
    add rsp, 0x1d8
a_10c048:
    pop rbx
a_10c049:
    pop r12
a_10c04b:
    ret
