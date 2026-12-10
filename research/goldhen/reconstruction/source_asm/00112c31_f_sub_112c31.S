/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_112c31, "ax"
    .globl f_sub_112c31
f_sub_112c31:
    .globl a_112c31
a_112c31:
    endbr64
a_112c35:
    push r12
a_112c37:
    push rbx
a_112c38:
    sub rsp, 0x1d8
a_112c3f:
    movabs rax, 0x4ea06f004e9038
a_112c49:
    mov qword ptr [rsp + 0xe8], rax
a_112c51:
    movabs rax, 0x643ea0006aac00
a_112c5b:
    mov qword ptr [rsp + 0xf0], rax
a_112c63:
    movabs rax, 0x19fedf00643ed0
a_112c6d:
    mov qword ptr [rsp + 0xf8], rax
a_112c75:
    mov eax, 0x90c3c031
a_112c7a:
    mov qword ptr [rsp + 0x110], rax
a_112c82:
    movabs rax, 0x19fc730019fc63
a_112c8c:
    mov qword ptr [rsp + 0x118], rax
a_112c94:
    movabs rax, 0x196d3b0019fc93
a_112c9e:
    mov qword ptr [rsp + 0x120], rax
a_112ca6:
    movabs rax, 0x3262000032600
a_112cb0:
    mov qword ptr [rsp + 0x128], rax
a_112cb8:
    movabs rax, 0x201f0700124aa1
a_112cc2:
    mov qword ptr [rsp + 0x130], rax
a_112cca:
    movabs rax, 0x201e1200201f13
a_112cd4:
    mov qword ptr [rsp + 0x138], rax
a_112cdc:
    movabs rax, 0x2023b300201e1e
a_112ce6:
    mov qword ptr [rsp + 0x140], rax
a_112cee:
    movabs rax, 0x63923e006390ec
a_112cf8:
    mov qword ptr [rsp + 0x10], rax
a_112cfd:
    movabs rax, 0x63a6b9006399d6
a_112d07:
    mov qword ptr [rsp + 0x18], rax
a_112d0c:
    movabs rax, 0x637028006363ed
a_112d16:
    mov qword ptr [rsp + 0x20], rax
a_112d1b:
    movabs rax, 0x61afad0061f495
a_112d25:
    mov qword ptr [rsp + 0x28], rax
a_112d2a:
    movabs rax, 0x646b9e00645dd0
a_112d34:
    mov qword ptr [rsp + 0x30], rax
a_112d39:
    movabs rax, 0x6a6c1a006a69e9
a_112d43:
    mov qword ptr [rsp + 0x38], rax
a_112d48:
    movabs rax, 0x7603c00029ae74
a_112d52:
    mov qword ptr [rsp + 0x158], rax
a_112d5a:
    movabs rax, 0x115ee600032590
a_112d64:
    mov qword ptr [rsp + 0x160], rax
a_112d6c:
    movabs rax, 0x297d7a00297d71
a_112d76:
    mov qword ptr [rsp + 0x168], rax
a_112d7e:
    movabs rax, 0x62fef500297d83
a_112d88:
    mov r12, rdi
a_112d8b:
    mov qword ptr [rsp + 0x170], rax
a_112d93:
    lea rdi, [rsp + 0x58]
a_112d98:
    movabs rax, 0x624fa00062ff0b
a_112da2:
    mov edx, 5
a_112da7:
    lea rsi, [rip + d_19ab59]
a_112dae:
    mov qword ptr [rsp + 0x178], rax
a_112db6:
    lea rbx, [rsp + 8]
a_112dbb:
    mov qword ptr [rsp + 0x100], 0x4ceb
a_112dc7:
    mov dword ptr [rsp + 0x108], 0x11960
a_112dd2:
    mov dword ptr [rsp + 0x148], 0x2023bf
a_112ddd:
    mov qword ptr [rsp + 0x188], 0x1b49f0
a_112de9:
    mov qword ptr [rsp + 0x150], 0x48c820
a_112df5:
    mov dword ptr [rsp + 0x180], 0x624e80
a_112e00:
    mov dword ptr [rsp + 0x6c], 0x8260
a_112e08:
    mov qword ptr [rsp + 0x48], 0x185160
a_112e11:
    mov qword ptr [rsp + 0x50], 0xeefc61
a_112e1a:
    mov byte ptr [rsp + 0x68], 5
a_112e1f:
    call a_105fe7
a_112e24:
    movabs rax, 0xea0d0000ea0b5
a_112e2e:
    lea rdi, [rsp + 0xa0]
a_112e36:
    mov qword ptr [rsp + 0x70], rax
a_112e3b:
    movabs rax, 0x861c140016c364
a_112e45:
    mov qword ptr [rsp + 0x78], rax
a_112e4a:
    movabs rax, 0xa10e24008b0812
a_112e54:
    mov qword ptr [rsp + 0x80], rax
a_112e5c:
    movabs rax, 0x24901c0016c392
a_112e66:
    mov qword ptr [rsp + 0x88], rax
a_112e6e:
    movabs rax, 0xa10e5200861c42
a_112e78:
    mov qword ptr [rsp + 0x90], rax
a_112e80:
    lea rsi, [rip + d_19ab5f]
a_112e87:
    movabs rax, 0x3d3b5f0031c311
a_112e91:
    mov edx, 8
a_112e96:
    mov qword ptr [rsp + 0x98], rax
a_112e9e:
    mov byte ptr [rsp + 0xb0], 8
a_112ea6:
    call a_105fe7
a_112eab:
    movabs rax, 0x60f74d009fa371
a_112eb5:
    mov dword ptr [rsp + 0xb4], 0xfbb939
a_112ec0:
    mov qword ptr [rsp + 0xb8], rax
a_112ec8:
    movabs rax, 0xcf68600740979
a_112ed2:
    mov qword ptr [rsp + 0xc0], rax
a_112eda:
    movabs rax, 0x3c0bf000d982f0
a_112ee4:
    mov qword ptr [rsp + 0xc8], rax
a_112eec:
    movabs rax, 0x812e60003c3ea0
a_112ef6:
    mov qword ptr [rsp + 0xd0], rax
a_112efe:
    movabs rax, 0x3c0c5700135760
a_112f08:
    mov qword ptr [rsp + 0xe0], rax
a_112f10:
    movabs rax, 0x8a4300008a430
a_112f1a:
    mov qword ptr [rsp + 0x190], rax
a_112f22:
    movabs rax, 0x132f00008e830
a_112f2c:
    mov qword ptr [rsp + 0x198], rax
a_112f34:
    movabs rax, 0x13e200000aa60
a_112f3e:
    mov qword ptr [rsp + 0x1a0], rax
a_112f46:
    movabs rax, 0x241e000013310
a_112f50:
    mov qword ptr [rsp + 0x1a8], rax
a_112f58:
    movabs rax, 0x1373000013e40
a_112f62:
    mov qword ptr [rsp + 0x1b0], rax
a_112f6a:
    movabs rax, 0x1426000017160
a_112f74:
    mov qword ptr [rsp + 0x1b8], rax
a_112f7c:
    movabs rax, 0x7170000137d0
a_112f86:
    mov qword ptr [rsp + 0x1c0], rax
a_112f8e:
    mov rdi, r12
a_112f91:
    mov qword ptr [rsp + 0xd8], 0x6e7a80
a_112f9d:
    mov rsi, rbx
a_112fa0:
    mov dword ptr [rsp + 0x1c8], 0x14300
a_112fab:
    mov ecx, 0x72
a_112fb0:
    mov rax, r12
a_112fb3:
    .byte 0xf3, 0xa5
a_112fb5:
    add rsp, 0x1d8
a_112fbc:
    pop rbx
a_112fbd:
    pop r12
a_112fbf:
    ret
