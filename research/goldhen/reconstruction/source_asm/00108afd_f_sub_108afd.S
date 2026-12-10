/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_108afd, "ax"
    .globl f_sub_108afd
f_sub_108afd:
    .globl a_108afd
a_108afd:
    endbr64
a_108b01:
    push r12
a_108b03:
    push rbx
a_108b04:
    sub rsp, 0x1d8
a_108b0b:
    movabs rax, 0x4ef37e004ee2b8
a_108b15:
    mov qword ptr [rsp + 0xe8], rax
a_108b1d:
    movabs rax, 0x64bf7000684e50
a_108b27:
    mov qword ptr [rsp + 0xf0], rax
a_108b2f:
    movabs rax, 0x1e4cc80064bfa0
a_108b39:
    mov qword ptr [rsp + 0xf8], rax
a_108b41:
    mov eax, 0x90c3c031
a_108b46:
    mov qword ptr [rsp + 0x110], rax
a_108b4e:
    movabs rax, 0x1e4c63001e4c53
a_108b58:
    mov qword ptr [rsp + 0x118], rax
a_108b60:
    movabs rax, 0x35c90c001e4c83
a_108b6a:
    mov qword ptr [rsp + 0x120], rax
a_108b72:
    movabs rax, 0x3d0e90003d0e70
a_108b7c:
    mov qword ptr [rsp + 0x128], rax
a_108b84:
    movabs rax, 0x2de05700157fb1
a_108b8e:
    mov qword ptr [rsp + 0x130], rax
a_108b96:
    movabs rax, 0x2ddf62002de063
a_108ba0:
    mov qword ptr [rsp + 0x138], rax
a_108ba8:
    movabs rax, 0x2de503002ddf6e
a_108bb2:
    mov qword ptr [rsp + 0x140], rax
a_108bba:
    movabs rax, 0x63d22e0063d0dc
a_108bc4:
    mov qword ptr [rsp + 0x10], rax
a_108bc9:
    movabs rax, 0x63e6a90063d9c6
a_108bd3:
    mov qword ptr [rsp + 0x18], rax
a_108bd8:
    movabs rax, 0x6419e800640dad
a_108be2:
    mov qword ptr [rsp + 0x20], rax
a_108be7:
    movabs rax, 0x626f4d0062ee05
a_108bf1:
    mov qword ptr [rsp + 0x28], rax
a_108bf6:
    movabs rax, 0x64df9e0064d1d0
a_108c00:
    mov qword ptr [rsp + 0x30], rax
a_108c05:
    movabs rax, 0x69958a00699359
a_108c0f:
    mov qword ptr [rsp + 0x38], rax
a_108c14:
    movabs rax, 0x76d1d0003b11c4
a_108c1e:
    mov qword ptr [rsp + 0x158], rax
a_108c26:
    movabs rax, 0x28ff46003d0e00
a_108c30:
    mov qword ptr [rsp + 0x160], rax
a_108c38:
    movabs rax, 0x3ae12e003ae125
a_108c42:
    mov qword ptr [rsp + 0x168], rax
a_108c4a:
    movabs rax, 0x637fc5003ae137
a_108c54:
    mov r12, rdi
a_108c57:
    mov qword ptr [rsp + 0x170], rax
a_108c5f:
    lea rdi, [rsp + 0x58]
a_108c64:
    movabs rax, 0x6243c000637fdb
a_108c6e:
    mov edx, 5
a_108c73:
    lea rsi, [rip + d_19a9d3]
a_108c7a:
    mov qword ptr [rsp + 0x178], rax
a_108c82:
    lea rbx, [rsp + 8]
a_108c87:
    mov qword ptr [rsp + 0x100], 0x13ae9
a_108c93:
    mov dword ptr [rsp + 0x108], 0x88ce0
a_108c9e:
    mov dword ptr [rsp + 0x148], 0x2de50f
a_108ca9:
    mov qword ptr [rsp + 0x188], 0x42bcc0
a_108cb5:
    mov qword ptr [rsp + 0x150], 0x48dde0
a_108cc1:
    mov dword ptr [rsp + 0x180], 0x6242a0
a_108ccc:
    mov dword ptr [rsp + 0x6c], 0x82a0
a_108cd4:
    mov qword ptr [rsp + 0x48], 0x18b110
a_108cdd:
    mov qword ptr [rsp + 0x50], 0xecab92
a_108ce6:
    mov byte ptr [rsp + 0x68], 5
a_108ceb:
    call a_105fe7
a_108cf0:
    movabs rax, 0xeccd0000eccb5
a_108cfa:
    lea rdi, [rsp + 0xa0]
a_108d02:
    mov qword ptr [rsp + 0x70], rax
a_108d07:
    movabs rax, 0x86bd240016b664
a_108d11:
    mov qword ptr [rsp + 0x78], rax
a_108d16:
    movabs rax, 0xa1d6c4008bc022
a_108d20:
    mov qword ptr [rsp + 0x80], rax
a_108d28:
    movabs rax, 0x249e0c0016b692
a_108d32:
    mov qword ptr [rsp + 0x88], rax
a_108d3a:
    movabs rax, 0xa1d6f20086bd52
a_108d44:
    mov qword ptr [rsp + 0x90], rax
a_108d4c:
    lea rsi, [rip + d_19a9d9]
a_108d53:
    movabs rax, 0x3d7c9f0031f070
a_108d5d:
    mov edx, 8
a_108d62:
    mov qword ptr [rsp + 0x98], rax
a_108d6a:
    mov byte ptr [rsp + 0xb0], 8
a_108d72:
    call a_105fe7
a_108d77:
    movabs rax, 0x60e17d00a06c11
a_108d81:
    mov dword ptr [rsp + 0xb4], 0xfc8439
a_108d8c:
    mov qword ptr [rsp + 0xb8], rax
a_108d94:
    movabs rax, 0xcf876007456e9
a_108d9e:
    mov qword ptr [rsp + 0xc0], rax
a_108da6:
    movabs rax, 0x3c414000da7d00
a_108db0:
    mov qword ptr [rsp + 0xc8], rax
a_108db8:
    movabs rax, 0x81c150003c73f0
a_108dc2:
    mov qword ptr [rsp + 0xd0], rax
a_108dca:
    movabs rax, 0x3c41a700134a50
a_108dd4:
    mov qword ptr [rsp + 0xe0], rax
a_108ddc:
    movabs rax, 0x8e4300008e430
a_108de6:
    mov qword ptr [rsp + 0x190], rax
a_108dee:
    movabs rax, 0x134a00008e830
a_108df8:
    mov qword ptr [rsp + 0x198], rax
a_108e00:
    movabs rax, 0x1401000015990
a_108e0a:
    mov qword ptr [rsp + 0x1a0], rax
a_108e12:
    movabs rax, 0xe800000134c0
a_108e1c:
    mov qword ptr [rsp + 0x1a8], rax
a_108e24:
    movabs rax, 0x138e000014030
a_108e2e:
    mov qword ptr [rsp + 0x1b0], rax
a_108e36:
    movabs rax, 0x1445000020d90
a_108e40:
    mov qword ptr [rsp + 0x1b8], rax
a_108e48:
    movabs rax, 0xa03000013980
a_108e52:
    mov qword ptr [rsp + 0x1c0], rax
a_108e5a:
    mov rdi, r12
a_108e5d:
    mov qword ptr [rsp + 0xd8], 0x6e9360
a_108e69:
    mov rsi, rbx
a_108e6c:
    mov dword ptr [rsp + 0x1c8], 0x144f0
a_108e77:
    mov ecx, 0x72
a_108e7c:
    mov rax, r12
a_108e7f:
    .byte 0xf3, 0xa5
a_108e81:
    add rsp, 0x1d8
a_108e88:
    pop rbx
a_108e89:
    pop r12
a_108e8b:
    ret
